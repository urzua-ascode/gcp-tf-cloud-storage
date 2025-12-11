# GCP Terraform Lab: Cloud Storage

This project manages Cloud Storage buckets with versioning and lifecycle policies.

## Resources Created

1.  **Storage Bucket**: Regional bucket with unique name.
2.  **Versioning**: Enabled for object history.
3.  **Lifecycle Rules**:
    - Delete objects older than 30 days.
    - Delete older versions when 3 newer versions exist.
4.  **Sample Object**: A text file uploaded to the bucket.

## Usage

1.  **Authenticate**:
    ```bash
    gcloud auth application-default login
    ```

2.  **Initialize**:
    ```bash
    terraform init
    ```

3.  **Plan**:
    ```bash
    terraform plan -var="project_id=YOUR_PROJECT_ID"
    ```

4.  **Apply**:
    ```bash
    terraform apply -var="project_id=YOUR_PROJECT_ID"
    ```
