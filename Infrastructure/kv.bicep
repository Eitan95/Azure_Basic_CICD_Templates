param kvName string = 'kv-${uniqueString(resourceGroup().id)}'
param location string = resourceGroup().location

resource kv 'Microsoft.KeyVault/vaults@2023-02-01' = {
  name: kvName
  location: location
  properties: {
    tenantId: subscription().tenantId
    sku: {
      name: 'standard'
      family: 'A'
    }
    accessPolicies: []
    enableSoftDelete: true
  }
}

output keyvaultName string = kv.name
output keyvaultId string = kv.id
