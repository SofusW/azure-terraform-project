=================================================================================================================
                                            When running project
=================================================================================================================

When setting up, use the following commands:

$ terraform init
$ terraform plan
$ terraform apply

When terraform has been succesfully initialized use the following command to access the VM:

$ ssh azureuser@$(terraform output -raw vm_public_ip)

When done with the VM, use the following command to delete the it again:

$ terraform destroy

How to access the postgresql database:

Access database directly from mac using terraform:
$ ssh -t azureuser@$(terraform output -raw vm_public_ip) "$(terraform output -raw db_connect_command)"

Access database from VM:
$ psql "host=psql-devops-sowi-99.postgres.database.azure.com port=5432 dbname=appdb user=psqladmin sslmode=require"

=================================================================================================================
                                        After making changes to the project
=================================================================================================================

Format code according to coding standards of HCL:
$ terraform fmt

Validate variables before running the code:
$ terraform validate
