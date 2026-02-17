- install gcloud cli https://docs.cloud.google.com/sdk/docs/install-sdk#deb 

  apt install --no-install-recommends google-cloud-cli

- create service account with Owner and Service Account Token Creator roles

- allow service account to manage resources
  
  gcloud iam service-accounts add-iam-policy-binding <SERVICE_ACCOUNT_ID>@<PROJECT_ID>.iam.gserviceaccount.com --member="user:<ROOT_ACCOUNT_EMAIL>" --role="roles/iam.serviceAccountTokenCreator"

- update provider.tf with service account name and project id

- enable Compute Engine API 
  
  gcloud services enable compute.googleapis.com

- authenticate with gcloud auth application-default login
