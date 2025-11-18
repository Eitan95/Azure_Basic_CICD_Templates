#!/bin/bash

RESOURCE_GROUP=$1
STORAGE_NAME=$2

CONN=$(az storage account show-connection-string \
  --name $STORAGE_NAME \
  --resource-group $RESOURCE_GROUP \
  --query connectionString -o tsv)

echo "Connection string:"
echo "$CONN"
