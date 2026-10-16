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

1. ¿Por qué en la primera parte ambas personas pudieron modificar docs/reporte.md sin generar un conflicto?
En la primera parte a nosotros si nos genero un conflicto pero fue en la parte de “Integrantes”. Cuando hicimos el pull usamos “git config pull.rebase false” para hacer el merge. Para resolver el error, abrimos el reporte en VSC e hicimos los cambios necesarios para resolver el conflicto

2. ¿Por qué en la segunda parte sí apareció un conflicto?
También ocurrió porque después de hacer un Pull Request desde el primer branch, el segundo pull request mostró que el espacio en la línea de conclusión ya estaba ocupado. Al correr este segundo pull request, el archivo del main branch se actualizó de manera errónea.

3. ¿Qué información les dio git status durante la resolución?
Antes de resolver nos dijo que teníamos unmerged paths y que teníamos que resolverlo antes de hacer un commit. Después de resolverlo, nos dijo que “All conflicts fixed but you are still merging”. Hicimos el commit y el push y al final en la branch de main teníamos el reporte merged correctamente.

4. ¿Qué hicieron para resolver el conflicto?
En la primera sección nos dimos cuenta que había un conflicto al hacer el pull request del segundo integrante, hicimos un pull para que nos haga merge en la computadora local la versión que tenía el integrante dos y la versión en el repositorio. La primera vez, manualmente en VSC combinamos los dos nombres de los integrantes y quitamos los marcadores. La segunda vez, elegimos una de las dos conclusiones para guardar y borramos la otra. 

5. ¿Resolver un conflicto significa necesariamente escoger la versión de una sola persona?
No necesariamente. También se puede crear una tercera versión donde se combinan las ideas de ambas personas para elaborar una idea más concreta del trabajo. Si se elige la versión de una persona, probablemente es porque toca todos los puntos necesarios o es mejor redactada.

6. ¿Qué prácticas podrían utilizar en un proyecto real para reducir conflictos?
Frecuentemente comunicarse con todos los compañeros que conforman el equipo para que todos sepan que está ocurriendo y el estado de los archivos en el main branch. Igualmente, es importante ser cuidadoso al hacer pull requests al main branch para asegurarse de que no se generen conflictos.

7. ¿Qué diferencia observaron entre trabajar en una rama y trabajar directamente en main?
Mientras que en una rama hay más libertad porque puedes hacer lo que quieras sin preocupación, al trabajar en la main branch, hay más restricción y cuidado ya que es el espacio en el que todos los miembros del equipo basan su trabajo.

