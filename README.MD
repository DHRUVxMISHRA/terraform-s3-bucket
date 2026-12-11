# AWS S3 Bucket Management Using Terraform

## 1. Project Overview

This project demonstrates how to create, manage, update, and destroy an Amazon S3 bucket using **Terraform (Infrastructure as Code)**.

Instead of manually managing AWS resources through the AWS Management Console, I used Terraform configuration files to define and manage the infrastructure.

The project covers the complete Terraform workflow, including initializing the working directory, creating an S3 bucket, adding and modifying bucket tags, applying configuration changes, and finally destroying the resource.

## 2. Technologies Used

- **Terraform** – Infrastructure as Code (IaC) tool
- **AWS** – Cloud computing platform
- **Amazon S3** – Object storage service
- **HCL** – HashiCorp Configuration Language
- **VS Code** – Code editor

## 3. Project Structure

```text
terraform-s3-bucket/
│
├── main.tf
├── .terraform.lock.hcl
├── .gitignore
├── README.md
│
└── screenshots/
    ├── 01-bucket-configuration.png
    ├── 02-initial-buckets.png
    ├── 03-terraform-init.png
    ├── 04-terraform-plan.png
    ├── 05-bucket-created.png
    ├── 06-terraform-apply.png
    ├── 07-bucket-tags.png
    ├── 08-changed-bucket-tags.png
    ├── 09-terraform-apply-resource-changed.png
    ├── 10-bucket-updated-tags.png
    ├── 11-bucket-destroy.png
    ├── 12-destroy-successful.png
    └── 13-buckets-after-destroy.png
```

## 4. Implementation Workflow

### Step 1: Configure the S3 Bucket

Created a Terraform configuration file named `main.tf`.

The configuration defines the AWS provider and the Amazon S3 bucket resource that Terraform will manage.

### Step 2: Check the Initial AWS S3 Buckets

Before creating the new resource, checked the existing buckets in the AWS S3 Console to understand the initial state of the environment.

### Step 3: Initialize Terraform

Initialized the Terraform working directory using:

```bash
terraform init
```

This downloaded the required AWS provider plugins and prepared the project for Terraform operations.

### Step 4: Review the Execution Plan

Executed:

```bash
terraform plan
```

This command displayed the infrastructure changes Terraform intended to make before creating the S3 bucket.

### Step 5: Create the S3 Bucket

Executed:

```bash
terraform apply
```

Reviewed the execution plan and confirmed the operation.

Terraform successfully created the S3 bucket, which was then verified through the AWS Management Console.

### Step 6: Add Tags to the Bucket

Updated the `main.tf` configuration to include tags for the S3 bucket.

Tags are key-value pairs that help organize and identify AWS resources.

### Step 7: Change the Existing Tags

Modified the previously configured tag values in `main.tf`.

This helped demonstrate how Terraform detects changes in resource configurations and manages existing infrastructure.

### Step 8: Apply the Configuration Changes

Reviewed and applied the updated configuration:

```bash
terraform plan
terraform apply
```

Terraform detected the changes and updated the existing S3 bucket without needing to create a new bucket.

### Step 9: Verify Updated Tags

Checked the S3 bucket in the AWS Management Console to verify that the updated tags had been applied successfully.

### Step 10: Destroy the S3 Bucket

After completing the creation and modification operations, executed:

```bash
terraform destroy
```

Confirmed the operation when prompted.

Terraform successfully destroyed the S3 bucket that it had created.

### Step 11: Verify Resource Destruction

Finally, checked the AWS S3 Console to confirm that the created bucket had been removed.

This completed the complete Terraform resource lifecycle.

## 5. Project Screenshots

All 13 screenshots documenting the project are available in the `screenshots/` directory.

| No. | Screenshot | Description |
|---|---|---|
| 01 | Bucket Configuration | Initial Terraform configuration |
| 02 | Initial Buckets | Existing buckets before the project operation |
| 03 | Terraform Init | Terraform initialization |
| 04 | Terraform Plan | Preview of planned infrastructure changes |
| 05 | Bucket Created | Verification of the created S3 bucket |
| 06 | Terraform Apply | Terraform apply operation |
| 07 | Bucket Tags | Adding tags to the bucket |
| 08 | Changed Bucket Tags | Modifying existing tags |
| 09 | Terraform Apply - Resource Changed | Applying resource configuration changes |
| 10 | Bucket Updated Tags | Verification of updated bucket tags |
| 11 | Bucket Destroy | Terraform destroy operation |
| 12 | Destroy Successful | Successful resource destruction |
| 13 | Buckets After Destroy | Final AWS Console verification |

## 6. Key Learnings

Through this hands-on project, I learned:

- Fundamentals of Infrastructure as Code (IaC).
- Configuring Terraform with the AWS provider.
- Initializing a Terraform working directory.
- Understanding the purpose of `terraform plan` and `terraform apply`.
- Creating AWS resources using Terraform.
- Adding and modifying tags on AWS resources.
- Understanding how Terraform detects configuration changes.
- Managing the lifecycle of cloud resources.
- Destroying infrastructure using `terraform destroy`.
- Verifying infrastructure changes through the AWS Management Console.

## 7. Conclusion

This project provided practical experience in managing AWS infrastructure using Terraform.

I learned how to define an S3 bucket through code, create the resource, add and modify its tags, apply configuration changes, and finally destroy the infrastructure.

Overall, this project helped me understand the fundamental Terraform workflow and how Infrastructure as Code simplifies cloud resource management.

---

**Author:** Dhruv Mishra