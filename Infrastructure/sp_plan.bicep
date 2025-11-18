param aspName string = 'asp-linux-${uniqueString(resourceGroup().id)}'
param location string = resourceGroup().location

resource asp 'Microsoft.Web/serverfarms@2022-03-01' = {
  name: aspName
  location: location
  sku: {
    name: 'B1'
    tier: 'Basic'
  }
  kind: 'linux'
}

output aspNameOut string = asp.name
output aspId string = asp.id
