# Reporte de exploración

## Integrantes

- Integrante A: Armando Antonio Marenco Rodezno
- Integrante B:

## Base de datos

Nombre: Electric_Vehicle_Population_data

Fuente: https://data.wa.gov/api/views/f6w7-q2d2/rows.csv


Descripción breve:

## Exploración inicial

1. directorio donde está almacenado el archivo; pwd
2. tamaño del archivo; ls -lh data/datos.csv
3. número de líneas; wc -l data/datos.csv
4. número de observaciones sin contar el encabezado; tail -n +2 data/datos.csv | wc -l
5. primeras cinco filas; head -n 5 datos.csv
6. últimas cinco filas; tail -n 5 datos.csv
7. nombres de las columnas; head -n 1 datos.csv


## Hallazgo del integrante A

### Pregunta: 

Comparar las columnas de Modelo de Carro y Tipo de Carro Eléctrico para ver para cada modelo si este es híbrido o eléctrico.

### Comando: 

tail -n +2 data/datos.csv | cut -d',' -f8,9 | sort -t',' -k8 | uniq | head -n 5

### Resultado

296 SPECIALE,Plug-in Hybrid Electric Vehicle (PHEV)
296,Plug-in Hybrid Electric Vehicle (PHEV)
330E,Plug-in Hybrid Electric Vehicle (PHEV)
500,Battery Electric Vehicle (BEV)
500E,Battery Electric Vehicle (BEV)

### Interpretación: 

Para saber que tipo de vehículo eléctrico es cada modelo de carro. Primero se especificó la base de datos a utilizar y  se eliminó el encabezado de la base, luego reducí la base a solo las columnas 8 y 9 e hice un sorteo ascendiente según los valores de la columna 8. Después, se reduce las filas para que nos de solo los valores únicos de la columna 8 para que cada modelo salga solo una vez. Finalmente, para reducir la cantidad de datos que nos imprime la terminal, se usó head -n 5 para solo tener las primeras 5 columnas.

## Hallazgo del integrante B

Pendiente.

## Conclusión del equipo

ESTADO_CONCLUSION: PENDIENTE

## Reflexión sobre Git

Pendiente.
