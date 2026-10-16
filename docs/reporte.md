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

Para facilitar la visualización, hicimos un sort a través de la variable de Modelo de Carro y solo imprimimos los primeros cinco modelos únicos. Con esto, tenemos que los modelos de 296 Speciale, 296 y 330E son carros híbridos, mientras que los modelos de 500 y 500 son eléctricos.


## Hallazgo del integrante B

Pendiente.

## Conclusión del equipo

ESTADO_CONCLUSION: PENDIENTE

## Reflexión sobre Git

Pendiente.
