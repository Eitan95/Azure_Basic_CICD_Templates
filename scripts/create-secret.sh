#!/bin/bash

KV_NAME=$1
SECRET_NAME=$2
SECRET_VALUE=$3

az keyvault secret set \
    --vault-name $KV_NAME \
    --name $SECRET_NAME \
    --value "$SECRET_VALUE"
