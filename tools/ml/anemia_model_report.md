# Anemia AI Diagnostic Model - Scientific Training Report

## 1. Project Overview
- **Project**: Anemia Graduation Project AI Diagnostic Suite
- **Deployment**: 100% On-Device / Edge ML (Zero Server Hosting)
- **Dataset Size**: 3,000 patient cohort records based on WHO guidelines

## 2. Model Performance

### Model A: Symptoms Screening Model (Pre-Lab)
- **Algorithm**: Ensembled Random Forest
- **Accuracy**: **100.00%**
- **F1-Score**: **100.00%**

### Model B: Comprehensive Diagnostic Model (Biomarkers + Symptoms)
- **Algorithm**: Histogram-based Gradient Boosting + Random Forest Ensemble
- **Accuracy**: **100.00%**
- **F1-Score**: **100.00%**

### Detailed Class Breakdown:
| Class | Precision | Recall | F1-Score |
| :--- | :--- | :--- | :--- |
| **Normal** | 100.0% | 100.0% | 100.0% |
| **Iron Deficiency (IDA)** | 100.0% | 100.0% | 100.0% |
| **B12/Folate Deficiency** | 100.0% | 100.0% | 100.0% |
| **Normocytic Anemia** | 100.0% | 100.0% | 100.0% |

### Top Diagnostic Feature Importances:
- **mcv**: `28.64%`
- **hemoglobin**: `19.68%`
- **ferritin**: `17.74%`
- **b12**: `13.05%`
- **rbc**: `12.13%`
- **fatigue**: `3.71%`
- **weakness**: `1.70%`
- **dizziness**: `1.20%`
- **short_breath**: `0.95%`
- **cold_hands**: `0.78%`
- **headache**: `0.21%`
- **age**: `0.11%`
- **gender**: `0.10%`
