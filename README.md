\# DevOps Automation Project



\## Descripción del Proyecto



Este proyecto implementa una solución de automatización en AWS aplicando buenas prácticas de DevOps.



El sistema permite:



\- Gestionar instancias EC2 mediante un script en Python usando la librería boto3

\- Crear respaldos de archivos locales y almacenarlos en S3 mediante un script Bash

\- Controlar versiones del proyecto usando Git y GitHub

\- Simular un flujo CI/CD mediante un script de orquestación (deploy.sh)



La solución permite automatizar tareas de infraestructura y respaldo de datos dentro de AWS.



\---



\## Estructura del Proyecto



project-devops/



ec2/  

└── gestionar\_ec2.py → Script para administrar instancias EC2  



s3/  

└── backup\_s3.sh → Script para generar respaldo y subirlo a S3  



logs/  

→ Carpeta donde se almacenan los registros de ejecución  



config/  

└── config.env → Archivo de configuración del proyecto  



deploy.sh → Script de orquestación DevOps  



README.md → Documentación del proyecto



\---



\## Requisitos



Para ejecutar este proyecto se necesita:



\- Instancia Linux en AWS EC2

\- AWS CLI configurado

\- Python 3 instalado

\- Librería boto3 instalada

\- Git y GitHub CLI instalados

\- Permisos para acceder a EC2 y S3



\---



\## Uso del Script EC2



El script permite administrar instancias EC2 desde la terminal.



\### Listar instancias



python3 ec2/gestionar\_ec2.py listar



\### Iniciar instancia



python3 ec2/gestionar\_ec2.py iniciar <instance\_id>



\### Detener instancia



python3 ec2/gestionar\_ec2.py detener <instance\_id>



\### Terminar instancia



python3 ec2/gestionar\_ec2.py terminar <instance\_id>



\---



\## Uso del Script de Backup S3



Este script genera un archivo comprimido y lo sube a un bucket de S3.



Ejemplo:



bash s3/backup\_s3.sh ./data mi-bucket-devops



Parámetros:



Directorio a respaldar  

Nombre del bucket S3



\---



\## Uso del Script de Deploy



El archivo deploy.sh simula un flujo CI/CD ejecutando los scripts de EC2 y S3.



\### Ejemplo de ejecución



./deploy.sh iniciar i-123456 ./data mi-bucket-devops



Parámetros:



Acción EC2 (listar, iniciar, detener, terminar)  

ID de instancia  

Directorio a respaldar  

Bucket de S3



\---



\## Flujo DevOps Implementado



El flujo utilizado en el proyecto es:



Feature → Commit → Push → Merge → Deploy → AWS



Esto permite mantener control de versiones y automatizar tareas de infraestructura.



\---



\## Buenas Prácticas Implementadas



\- Uso de commits progresivos

\- Separación de configuración y lógica

\- Automatización mediante scripts

\- Uso de Git para control de versiones

\- Documentación del proyecto

