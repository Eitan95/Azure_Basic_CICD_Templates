param appName string = 'app-${uniqueString(resourceGroup().id)}'
param location string = resourceGroup().location
param aspId string

resource app 'Microsoft.Web/sites@2022-03-01' = {
  name: appName
  location: location
  kind: 'app,linux'
  properties: {
    serverFarmId: aspId
    siteConfig: {
      linuxFxVersion: 'PYTHON|3.10'
    }
  }
}

output appNameOut string = app.name
output appUrl string = 'https://${app.name}.azurewebsites.net'

