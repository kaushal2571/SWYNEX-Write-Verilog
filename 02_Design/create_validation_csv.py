
import csv
import os

# Create validation folder
os.makedirs("04_Validation", exist_ok=True)

# Output CSV file
filename = "04_Validation/validation_results.csv"

# CSV column headings
headers = [
    "test_id",
    "test_case",
    "expected",
    "observed",
    "pass_fail",
    "evidence"
]

# Validation test results from Vivado simulation
data = [
    [
        "T01",
        "Normal input: R=0 E=1 A=1 B=1",
        "1",
        "1",
        "PASS",
        "stage_2_three_test_cases.png"
    ],
    [
        "T02",
        "Missing input: input_a=X",
        "X",
        "X",
        "PASS",
        "stage_2_three_test_cases.png"
    ],
    [
        "T03",
        "Constraint violation: input_a=Z",
        "X",
        "X",
        "PASS",
        "stage_2_three_test_cases.png"
    ]
]

# Write data into CSV
with open(filename, "w", newline="", encoding="utf-8") as file:

    writer = csv.writer(file)

    writer.writerow(headers)
    writer.writerows(data)

print("CSV file created successfully!")
print("File location:", filename)
print("Total validation cases:", len(data))
