# start of the task

## local run of terraform, along prereq

### Step 0

create an SPN with access to storage account where .tfstate will be placed

### Step 0.1

replace the credentials from the SPN created, along with subscription id and tenant id in the directory 'infrastructure/backends'.

2 files are placed here with placeholders, which holds information about the backend. fill in the placeholders and run the below commands.

### Step 1

export TF_CLI_ARGS_init="-backend-config=client_secret=xxxxxxxxxxxxxxx"

terraform init -backend-config="backends/backend.conf" -backend-config="backends/backend.tfbackend" -backend-config="use_oidc=false" -reconfigure

### Step 2

export TF_CLI_ARGS_plan="--var artifactory_access_token=xxxxxxxxxxxxxxxxxxxxx"

terraform plan -var-file="environments/tst.tfvars" -out main.tfplan

### Step 3

terraform apply main.tfplan

unset TF_CLI_ARGS_init
unset TF_CLI_ARGS_plan
