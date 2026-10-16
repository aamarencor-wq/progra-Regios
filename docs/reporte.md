# Reporte de exploración

## Integrantes

- Integrante A:Armando Antonio Marenco Rodezno
- Integrante B:Josué De Jesús Escobosa Burgara

## Base de datos

Nombre: Electric_Vehicle_Population_data

Fuente: https://data.wa.gov/api/views/f6w7-q2d2/rows.csv


Descripción breve: Por lo que se puede observar y hacer desde la terminal, esta es una base del total de vehículos eléctricos en el estado de Washington en Estados Unidos a través de varios años. En total, la base cuenta con 300,142 vehículos registrados. Las columnas de la base incluyen: el condado, ciudad, C.P., año, quién lo fabrica, si es un vehículo híbrido o eléctrico, su autonomía eléctrica, etc. 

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

### Pregunta

¿Cuáles carros Cayenne hay en Seattle del año 2023?

### Comando: 

grep "2023" datos.csv | grep "CAYENNE" | grep "SEATTLE" | wc -l

### Resultado: 

3

### Interpretación: 

Con el comando grep, se hace un filtro a través de un patrón que definimos con 3 variables (año, modelo del carro, ciudad) para determinar la cantidad de carros Cayenne que hay en Seattle en el 2023. Finalmente, se agregó un word count para tener la cantidad exacta de carros.


## Conclusión del equipo

ESTADO_CONCLUSION: Con el uso de comandos CLI, pudimos explorar una base de datos y hacer acciones para responder alguna pregunta que tengamos sobre ella, Específicamente, usamos una base de datos de la población de carros eléctricos en el estado de Washington en los Estados Unidos. Después de hacer una exploración inicial, utilizamos los comandos de ‘grep’ y ‘wc’ para cuantificar el número de carros del modelo Cayenne en Seattle durante el 2023. Adicionalmente, para poder identificar qué tipo de carro eléctrico es cada modelo de carro incluido en la base de datos, utilizamos los comandos: ‘tail’, ‘cut’, ‘sort’, ‘uniq’ y ‘head’. En general, esta tarea muestra que tan útil son los comandos de CLI en su habilidad para explorar una base de datos nueva y lo que se tiene que hacer si se genera conflictos en el merge de archivos en GitHub.

## Reflexión sobre Git

Pendiente.
