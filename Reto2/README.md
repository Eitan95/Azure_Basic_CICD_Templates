# Reto 2: aplicación Node.js y Azure Pipelines

Aplicación HTTP mínima en Node.js 18 y dos pipelines de Azure DevOps: uno para instalar dependencias y ejecutar pruebas, y otro para construir y publicar un artefacto ZIP.

## Aplicación

El código está en [`app/`](./app/):

- [`server.js`](./app/server.js) inicia un servidor HTTP en `process.env.PORT` o en el puerto `3000`; responde `Hello World from Node 18!`.
- [`package.json`](./app/package.json) define `start`, `build` y `test`.

Comandos locales:

```bash
cd Reto2/app
npm install
npm start
```

## Pipelines disponibles

| Archivo | Disparador | Pasos principales | Salida |
|---|---|---|---|
| [`azure-pipelines.yml`](./azure-pipelines.yml) | Push a `main`. | Instala Node `18.x`, ejecuta `npm install` y `npm test`. | Validación de dependencias y prueba definida en `package.json`. |
| [`azure-pipelines-package.yml`](./azure-pipelines-package.yml) | Push a `main`. | Instala Node `18.x`, ejecuta `npm install` y `npm run build`, comprime `app` y publica el artefacto. | `app.zip`, publicado como `drop`. |

Al crear los pipelines en Azure DevOps, selecciona los YAML en `Reto2/azure-pipelines.yml` y `Reto2/azure-pipelines-package.yml`, respectivamente.

## Revisión de configuración

- El script `build` ejecuta `webpack --config webpack.config.js`, pero no hay un `webpack.config.js` en la carpeta `app` listada en este reto. Añádelo o ajusta el script antes de depender de la compilación.
- El pipeline de validación solo ejecuta `npm test`; el script actual imprime `Validation step passed`.
- Las notas anteriores mencionaban pipelines de release y variables `azureSubscription`/`webAppName`, pero no existe una definición de release en los archivos disponibles de esta carpeta.
- Para implementar ese release, las notas proponían una Service Connection de Azure Resource Manager, configurar `azureSubscription` y `webAppName`, y consumir el artefacto `drop` publicado por el pipeline de package.
- Se recomendaba `npm ci` para ejecución local; requiere un `package-lock.json`, que no está presente en esta carpeta. Los pipelines actuales usan `npm install`.
