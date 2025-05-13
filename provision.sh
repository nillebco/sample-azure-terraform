# if somebody wanted to express terraform commands as a bash script, this would be an example

create() {
    # FIXME: does the rg exist? if not then create it
    az group create --name example-resources --location eastus
    # FIXME: does the storage account exist? if not then create it
    az storage account create --name examplestorageacc --resource-group example-resources --location eastus --sku Standard_LRS
}

destroy() {
    # FIXME: does the storage account exist?
    az storage account delete --name examplestorageacc --resource-group example-resources
    # FIXME: does the rg exist?
    az group delete --name example-resources
}

# but compared to terraform, we would be missing:
# - syntaxical validation
# - semantics validation
# - the state representation (a way to keep track of the state of the infrastructure, to compute differences)

# the terraform code represents the final state of the infrastructure, and you don't have to manage the logic to achieve that state because terraform handles that for you

# you still have to solve azure problems! :rofl:

case $1 in
    create)
        create
        ;;
    destroy)
        destroy
        ;;
    *)
        echo "Usage: $0 {create|destroy}"
        exit 1
        ;;
esac
