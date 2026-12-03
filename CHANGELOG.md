# progra-Regios

Nombre del equipo; Regios

## Equipo
- Armando Antonio Marenco Rodezno
- Josué De Jesús Escobosa Burgara

# Tarea 4 - Actualización:

## Retroalimentación

1. Las gráficas eran principalmente univariadas.

2. Los notebooks repetian funciones que debían venir en un módulo

3. El Notebook 1 tenian un celda que no deberia estar

4. Que la base se descargue y las capas del duckDB se hagan de forma automática

## Cambios Realizados

1. Todas las gráficas se cambiaron para otorgar información más relevante y multivariadas. La primera y segunda gráficas ahora muestran separaciones a nivel condado en vez de nivel estatal; la tercera gráfica ahora muestra el rengo eléctrico promedio por modelo de vehículo en vez del tipode carro. Adicionalmente, se eliminan los registros con un rango eléctrico de 0; la cuarta gráfica, en vez de mostrar la presencia total de cada fabricante, se muestran los tres fabricantes con mayor presencia en diferentes condados; la última gráfica ahora muestra cuales condados tienen un mayor porcentage de carros que son considerados un "reemplazo limpio" en comparación a aquellos que no alcanzan esta métrica. No se toma en consideración aquellos carros que no han sido calificados porque no reportan información relevante.

2. El comando para establecer que se hace una consulta a través de SQL se guarda en un archivo a parte llamado modulo.py y se llama a través de "from progra_regios.db.modulo import myquery".

3. Se elimino la celda en el Notebook 1 que llamaba una variable no existente.

4. A través de pipelines, se puede descargar la base de datos y construir las tablas de duckDB a través de archivos .sh

5. Actualización de las capas de clean y model al igual que el reporte Quarto