# Reto: despliegue de infraestructura en Azure

Pipeline de Azure DevOps que provisiona recursos en un Resource Group mediante Azure CLI y plantillas Bicep.

## Flujo del pipeline

1. Crea el Resource Group usando `RG_NAME` y `LOCATION`.
2. Despliega la cuenta de Storage con [`Infrastructure/st.bicep`](./Infrastructure/st.bicep) y publica `STORAGE_NAME` como variable del pipeline.
3. Despliega Key Vault con [`Infrastructure/kv.bicep`](./Infrastructure/kv.bicep) y publica `KEYVAULT_NAME`.
4. Despliega el App Service Plan con [`Infrastructure/sp_plan.bicep`](./Infrastructure/sp_plan.bicep) y publica `ASP_ID`.
5. Despliega App Service con [`Infrastructure/app_service.bicep`](./Infrastructure/app_service.bicep).

La definición fuente es [`azure-pipelines.yml`](./azure-pipelines.yml). Usa el grupo de variables `EitanChavez-Variables`, el agente `ubuntu-latest` y tareas `AzureCLI@2`.

## Recursos Bicep

| Archivo | Recurso | Valores y salidas relevantes |
|---|---|---|
| [`st.bicep`](./Infrastructure/st.bicep) | Storage Account `StorageV2`, SKU `Standard_LRS`, HTTPS obligatorio. | `storageAccountId`, `storageAccountName`. |
| [`kv.bicep`](./Infrastructure/kv.bicep) | Key Vault con SKU `standard` y soft delete habilitado. | `keyvaultName`, `keyvaultId`. |
| [`sp_plan.bicep`](./Infrastructure/sp_plan.bicep) | App Service Plan Linux, SKU `B1` / `Basic`. | `aspNameOut`, `aspId`. |
| [`app_service.bicep`](./Infrastructure/app_service.bicep) | Web App Linux con runtime `PYTHON|3.10`. | `appNameOut`, `appUrl`. |

Los nombres predeterminados se derivan de `uniqueString(resourceGroup().id)` y la ubicación predeterminada es la del Resource Group.

## Scripts de Azure CLI

- [`scripts/create-secret.sh`](./scripts/create-secret.sh): recibe Key Vault, nombre del secreto y valor; ejecuta `az keyvault secret set`.
- [`scripts/get-connection.sh`](./scripts/get-connection.sh): recibe Resource Group y Storage Account; consulta e imprime la cadena de conexión con `az storage account show-connection-string`.

## Revisión antes de ejecutar

- El paso de Key Vault asigna el resultado a `KEYVAULT_NAME`, pero el `echo` del pipeline consulta `KV_NAME`.
- El último comando de despliegue de App Service termina con una barra invertida y no muestra el cierre del comando ni argumentos adicionales.
- Verifica que `aspId`, las variables del grupo y la Service Connection estén configuradas antes de usar el pipeline.

Las plantillas fuente de Reto se conservan en sus ubicaciones originales.

## Segundo ejemplo: aplicación Node.js

El proyecto Node.js y sus pipelines de validación/empaquetado están en [`Reto2/README.md`](./Reto2/README.md). Al quedar bajo la raíz del repositorio, sus pipelines usan la ruta `Reto2/app`.
