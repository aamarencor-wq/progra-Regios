# Reporte de exploración

## Integrantes

- Integrante A:
- Integrante B:Josué De Jesús Escobosa Burgara

## Base de datos

Nombre:

Fuente:

Descripción breve: Por lo que se puede observar y hacer desde la terminal, esta es una base del total de vehículos eléctricos en el estado de Washington en Estados Unidos a través de varios años. En total, la base cuenta con 300,142 vehículos registrados. Las columnas de la base incluyen: el condado, ciudad, C.P., año, quién lo fabrica, si es un vehículo híbrido o eléctrico, su autonomía eléctrica, etc. 

## Exploración inicial

Pendiente.

## Hallazgo del integrante A

Pendiente.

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

ESTADO_CONCLUSION: PENDIENTE

## Reflexión sobre Git

Pendiente.
