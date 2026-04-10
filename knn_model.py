# knn_model_fastest.py
import pandas as pd
import time
import json
import joblib
from sklearn.model_selection import train_test_split
from sklearn.preprocessing import StandardScaler, OneHotEncoder
from sklearn.compose import ColumnTransformer
from sklearn.pipeline import Pipeline
from sklearn.neighbors import KNeighborsClassifier
from sklearn.metrics import accuracy_score, classification_report, confusion_matrix

# Step 1: Load Dataset
df = pd.read_excel("TrainingDataset.xlsx")

# Step 2: Separate features & target
X = df.drop(columns=["diabetes_reversed"])
y = df["diabetes_reversed"]

categorical_cols = X.select_dtypes(include=["object", "category"]).columns.tolist()
numeric_cols = X.select_dtypes(include=["int64", "float64"]).columns.tolist()

print("Categorical cols:", categorical_cols)
print("Numeric cols:", numeric_cols)

# Step 3: Preprocessing
preprocessor = ColumnTransformer(
    transformers=[
        ("num", StandardScaler(), numeric_cols),
        ("cat", OneHotEncoder(handle_unknown="ignore", sparse_output=False), categorical_cols)
    ]
)

# Step 4: Optimized KNN (without Grid Search)
knn = KNeighborsClassifier(
    n_neighbors=15,      # ✅ Good balance
    metric="manhattan",  # ✅ Faster + often better for medical data
    weights="distance"   # ✅ Handles near boundaries better
)

pipeline = Pipeline([
    ("preprocessor", preprocessor),
    ("classifier", knn)
])

# Step 5: Train/Test split
X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=0.2, random_state=42, stratify=y
)

# Step 6: Train model
start_time = time.time()
pipeline.fit(X_train, y_train)
train_time = time.time() - start_time

# Step 7: Evaluate
start_time = time.time()
y_pred = pipeline.predict(X_test)
test_time = time.time() - start_time

accuracy = accuracy_score(y_test, y_pred)
conf_matrix = confusion_matrix(y_test, y_pred)
class_report = classification_report(y_test, y_pred, output_dict=True)

print("\n✅ KNN Accuracy:", round(accuracy, 4))
print("⏱ Train Time:", round(train_time, 4), "sec")
print("⏱ Predict Time:", round(test_time, 6), "sec")
print("\nConfusion Matrix:\n", conf_matrix)


# ---- Step 7B: Show all inputs that predicted 1 ----
predicted_1 = X_test[y_pred == 1]
predicted_1["Actual"] = y_test[y_pred == 1]

print("\n🔍 Total Predicted as 1:", len(predicted_1))
print(predicted_1.head(10))  # show first 10
predicted_1.to_excel("knn_predicted_1.xlsx", index=False)
print("✅ Saved all cases predicted as 1 to knn_predicted_1.xlsx")

# Step 8: Save JSON report
results = {
    "accuracy": round(accuracy, 4),
    "confusion_matrix": conf_matrix.tolist(),
    "classification_report": class_report,
    "time_efficiency": {
        "training_time_sec": round(train_time, 4),
        "prediction_time_sec": round(test_time, 6)
    }
}

with open("knn_results.json", "w") as f:
    json.dump(results, f, indent=4)

print("\n📁 Results saved to knn_results.json")

# Step 9: Save model
joblib.dump(pipeline, "knn_pipeline.pkl", compress=("xz", 3))
print("💾 KNN model saved to knn_pipeline.pkl")
