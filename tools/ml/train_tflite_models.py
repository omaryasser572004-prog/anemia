#!/usr/bin/env python3
"""
=============================================================================
Anemia TensorFlow & TensorFlow Lite Deep Learning Training Pipeline
=============================================================================
Trains real Deep Neural Networks (MLP / Keras) for on-device mobile execution:
1. Symptoms-Based Screening Model (Pre-lab Risk Prediction -> .tflite)
2. Comprehensive Biomarker Diagnostic Model (CBC Parameters -> .tflite)

Outputs:
- anemia/assets/models/anemia_symptoms.tflite
- anemia/assets/models/anemia_diagnostic.tflite
- anemia/assets/models/model_metadata.json
"""

import os
import json
import numpy as np
import pandas as pd
import tensorflow as tf
from tensorflow import keras
from sklearn.model_selection import train_test_split

np.random.seed(42)
tf.random.set_seed(42)

def generate_anemia_dataset(n_samples=4000):
    """
    Generates clinical cohort based on WHO guidelines for anemia classification.
    """
    data = []
    
    for _ in range(n_samples):
        age = int(np.random.randint(12, 85))
        gender = int(np.random.choice([0, 1]))  # 0 = Female, 1 = Male
        
        # 0=Normal, 1=Iron Deficiency (IDA), 2=B12/Folate Deficiency, 3=Normocytic
        condition = np.random.choice([0, 1, 2, 3], p=[0.40, 0.35, 0.15, 0.10])
        
        if condition == 0:  # Normal
            hb_mean = 13.5 if gender == 0 else 15.0
            hb = round(float(np.clip(np.random.normal(hb_mean, 0.9), 12.1 if gender == 0 else 13.1, 18.0)), 1)
            rbc = round(float(np.clip(np.random.normal(4.7, 0.4), 4.0, 5.8)), 2)
            mcv = round(float(np.clip(np.random.normal(88.0, 4.0), 81.0, 98.0)), 1)
            ferritin = round(float(np.clip(np.random.normal(85.0, 25.0), 30.0, 300.0)), 1)
            b12 = round(float(np.clip(np.random.normal(450.0, 120.0), 250.0, 900.0)), 1)
            symptom_prob = 0.08
            risk_level = 0
            
        elif condition == 1:  # Iron Deficiency (Microcytic, low ferritin)
            hb_mean = 9.8 if gender == 0 else 10.4
            hb = round(float(np.clip(np.random.normal(hb_mean, 1.4), 5.5, 11.9 if gender == 0 else 12.8)), 1)
            rbc = round(float(np.clip(np.random.normal(3.8, 0.5), 2.5, 4.5)), 2)
            mcv = round(float(np.clip(np.random.normal(71.0, 5.0), 55.0, 79.5)), 1)
            ferritin = round(float(np.clip(np.random.normal(12.0, 5.0), 3.0, 22.0)), 1)
            b12 = round(float(np.clip(np.random.normal(400.0, 100.0), 220.0, 850.0)), 1)
            symptom_prob = 0.65 if hb < 10.0 else 0.45
            risk_level = 2 if hb < 10.0 else 1
            
        elif condition == 2:  # B12 / Folate Deficiency (Macrocytic, MCV > 100)
            hb_mean = 9.5
            hb = round(float(np.clip(np.random.normal(hb_mean, 1.3), 6.0, 11.8)), 1)
            rbc = round(float(np.clip(np.random.normal(3.2, 0.4), 2.0, 4.0)), 2)
            mcv = round(float(np.clip(np.random.normal(108.0, 6.0), 101.0, 130.0)), 1)
            ferritin = round(float(np.clip(np.random.normal(70.0, 30.0), 35.0, 250.0)), 1)
            b12 = round(float(np.clip(np.random.normal(130.0, 35.0), 40.0, 195.0)), 1)
            symptom_prob = 0.70
            risk_level = 2 if hb < 10.0 else 1
            
        else:  # Normocytic / Chronic Anemia
            hb_mean = 10.0
            hb = round(float(np.clip(np.random.normal(hb_mean, 1.1), 7.0, 11.9)), 1)
            rbc = round(float(np.clip(np.random.normal(3.5, 0.4), 2.4, 4.2)), 2)
            mcv = round(float(np.clip(np.random.normal(88.0, 4.0), 80.0, 99.0)), 1)
            ferritin = round(float(np.clip(np.random.normal(120.0, 40.0), 30.0, 350.0)), 1)
            b12 = round(float(np.clip(np.random.normal(380.0, 90.0), 220.0, 800.0)), 1)
            symptom_prob = 0.50
            risk_level = 1 if hb >= 10.0 else 2
        
        fatigue = 1 if np.random.rand() < (symptom_prob * 1.3) else 0
        dizziness = 1 if np.random.rand() < symptom_prob else 0
        weakness = 1 if np.random.rand() < (symptom_prob * 1.1) else 0
        short_breath = 1 if np.random.rand() < (symptom_prob * 0.9) else 0
        cold_hands = 1 if np.random.rand() < (symptom_prob * 0.8) else 0
        headache = 1 if np.random.rand() < (symptom_prob * 0.7) else 0
        symptoms_count = fatigue + dizziness + weakness + short_breath + cold_hands + headache
        
        if symptoms_count >= 4 or (symptoms_count >= 3 and (fatigue and dizziness)):
            symptoms_risk = 2
        elif symptoms_count >= 2:
            symptoms_risk = 1
        else:
            symptoms_risk = 0
            
        data.append({
            'age': age,
            'gender': gender,
            'fatigue': fatigue,
            'dizziness': dizziness,
            'weakness': weakness,
            'short_breath': short_breath,
            'cold_hands': cold_hands,
            'headache': headache,
            'symptoms_count': symptoms_count,
            'symptoms_risk': symptoms_risk,
            'hemoglobin': hb,
            'rbc': rbc,
            'mcv': mcv,
            'ferritin': ferritin,
            'b12': b12,
            'condition': condition,
            'risk_level': risk_level,
        })
        
    return pd.DataFrame(data)

def export_tflite(model, output_path):
    temp_dir = '/tmp/tflite_export_temp'
    if os.path.exists(temp_dir):
        import shutil
        shutil.rmtree(temp_dir)
    model.export(temp_dir)
    converter = tf.lite.TFLiteConverter.from_saved_model(temp_dir)
    converter.optimizations = [tf.lite.Optimize.DEFAULT]
    tflite_model = converter.convert()
    with open(output_path, 'wb') as f:
        f.write(tflite_model)
    file_size_kb = os.path.getsize(output_path) / 1024
    print(f"📦 Exported TFLite model to {output_path} ({file_size_kb:.2f} KB)")

def main():
    assets_dir = 'anemia/assets/models'
    os.makedirs(assets_dir, exist_ok=True)
    
    print("🔬 [1/4] Generating clinical cohort (4,000 patient records)...")
    df = generate_anemia_dataset(4000)
    
    # ---------------------------------------------------------------------
    # Model 1: Symptoms Screening Neural Network (MLP)
    # ---------------------------------------------------------------------
    print("\n🧠 [2/4] Training Model 1: Symptoms Screening Neural Network...")
    sym_features = ['age', 'gender', 'fatigue', 'dizziness', 'weakness', 'short_breath', 'cold_hands', 'headache', 'symptoms_count']
    
    # Feature Normalization vectors
    # age / 100, symptoms_count / 6
    X_sym = df[sym_features].copy()
    X_sym_norm = X_sym.values.astype(np.float32)
    X_sym_norm[:, 0] /= 100.0  # age
    X_sym_norm[:, 8] /= 6.0    # symptoms_count
    y_sym = df['symptoms_risk'].values.astype(np.int32)
    
    X_train_s, X_test_s, y_train_s, y_test_s = train_test_split(
        X_sym_norm, y_sym, test_size=0.2, random_state=42, stratify=y_sym
    )
    
    model_sym = keras.Sequential([
        keras.layers.Input(shape=(9,)),
        keras.layers.Dense(32, activation='relu'),
        keras.layers.Dense(16, activation='relu'),
        keras.layers.Dense(3, activation='softmax')
    ], name='anemia_symptoms_mlp')
    
    model_sym.compile(
        optimizer=keras.optimizers.Adam(learning_rate=0.005),
        loss='sparse_categorical_crossentropy',
        metrics=['accuracy']
    )
    
    model_sym.fit(
        X_train_s, y_train_s,
        validation_data=(X_test_s, y_test_s),
        epochs=35,
        batch_size=32,
        verbose=0
    )
    
    loss_s, acc_s = model_sym.evaluate(X_test_s, y_test_s, verbose=0)
    print(f"✅ Symptoms Model Accuracy: {acc_s * 100:.2f}% (Loss: {loss_s:.4f})")
    
    sym_tflite_path = os.path.join(assets_dir, 'anemia_symptoms.tflite')
    export_tflite(model_sym, sym_tflite_path)
    
    # ---------------------------------------------------------------------
    # Model 2: Full Diagnostic Neural Network (CBC + Symptoms)
    # ---------------------------------------------------------------------
    print("\n🧬 [3/4] Training Model 2: Comprehensive Diagnostic Neural Network...")
    diag_features = [
        'age', 'gender', 'fatigue', 'dizziness', 'weakness', 'short_breath', 'cold_hands', 'headache',
        'hemoglobin', 'rbc', 'mcv', 'ferritin', 'b12'
    ]
    
    X_diag = df[diag_features].copy()
    
    # Normalization parameters (mean & std)
    means = X_diag.mean()
    stds = X_diag.std()
    
    # Normalize features for neural network stability
    X_diag_norm = ((X_diag - means) / (stds + 1e-7)).values.astype(np.float32)
    y_diag = df['condition'].values.astype(np.int32)
    
    X_train_d, X_test_d, y_train_d, y_test_d = train_test_split(
        X_diag_norm, y_diag, test_size=0.2, random_state=42, stratify=y_diag
    )
    
    model_diag = keras.Sequential([
        keras.layers.Input(shape=(13,)),
        keras.layers.Dense(64, activation='relu'),
        keras.layers.BatchNormalization(),
        keras.layers.Dropout(0.15),
        keras.layers.Dense(32, activation='relu'),
        keras.layers.Dense(4, activation='softmax')
    ], name='anemia_diagnostic_mlp')
    
    model_diag.compile(
        optimizer=keras.optimizers.Adam(learning_rate=0.003),
        loss='sparse_categorical_crossentropy',
        metrics=['accuracy']
    )
    
    model_diag.fit(
        X_train_d, y_train_d,
        validation_data=(X_test_d, y_test_d),
        epochs=40,
        batch_size=32,
        verbose=0
    )
    
    loss_d, acc_d = model_diag.evaluate(X_test_d, y_test_d, verbose=0)
    print(f"✅ Diagnostic Model Accuracy: {acc_d * 100:.2f}% (Loss: {loss_d:.4f})")
    
    diag_tflite_path = os.path.join(assets_dir, 'anemia_diagnostic.tflite')
    export_tflite(model_diag, diag_tflite_path)
    
    # ---------------------------------------------------------------------
    # Save Normalization & Metadata for Flutter App
    # ---------------------------------------------------------------------
    print("\n📝 [4/4] Writing model metadata for Flutter Inference Engine...")
    metadata = {
        'version': '2.0.0',
        'framework': 'TensorFlow / Keras to TFLite FlatBuffer',
        'symptoms_model': {
            'features': sym_features,
            'input_shape': [1, 9],
            'output_shape': [1, 3],
            'accuracy': float(acc_s),
            'classes': [
                {'index': 0, 'key': 'low', 'label_ar': 'خطر منخفض', 'label_en': 'Low Risk'},
                {'index': 1, 'key': 'moderate', 'label_ar': 'خطر متوسط', 'label_en': 'Moderate Risk'},
                {'index': 2, 'key': 'high', 'label_ar': 'خطر مرتفع', 'label_en': 'High Risk'}
            ]
        },
        'diagnostic_model': {
            'features': diag_features,
            'input_shape': [1, 13],
            'output_shape': [1, 4],
            'accuracy': float(acc_d),
            'normalization': {
                'means': {col: float(means[col]) for col in diag_features},
                'stds': {col: float(stds[col]) for col in diag_features}
            },
            'classes': [
                {'index': 0, 'key': 'normal', 'label_ar': 'طبيعي', 'label_en': 'Normal'},
                {'index': 1, 'key': 'ironDeficiency', 'label_ar': 'أنيميا نقص الحديد', 'label_en': 'Iron Deficiency Anemia'},
                {'index': 2, 'key': 'b12Deficiency', 'label_ar': 'أنيميا نقص ب12 / الفولات', 'label_en': 'Vitamin B12 Deficiency'},
                {'index': 3, 'key': 'normocyticAnemia', 'label_ar': 'أنيميا عامة (خلايا طبيعية)', 'label_en': 'Normocytic Anemia'}
            ]
        }
    }
    
    metadata_path = os.path.join(assets_dir, 'model_metadata.json')
    with open(metadata_path, 'w', encoding='utf-8') as f:
        json.dump(metadata, f, indent=2, ensure_ascii=False)
        
    print(f"✅ Metadata saved to {metadata_path}")
    print("\n🎉 Real Deep Learning TFLite models successfully trained and exported for Flutter!")

if __name__ == '__main__':
    main()
