# TODO Lab 7:
#   1. az group create -n rg-import-demo -l westeurope
#   2. az acr create -n acrlegacy<random> -g rg-import-demo --sku Standard
#   3. Write import { } + matching resource { } block in main.tf
#   4. terraform plan (expect 0 changes) → apply
#   5. Rename resource address. Add moved { } block. Plan (expect 0 changes).
