<img width="100%" src="https://capsule-render.vercel.app/api?type=waving&color=0:007ACC,100:5DADE2&height=260&section=header&text=Asistente%20Acad%C3%A9mico&desc=Bienvenidos%20usuarios%20a%20mi%20proyecto&fontSize=43&fontColor=ffffff&descSize=18&fontAlignY=38&descAlignY=58&animation=fadeIn"/>

<p align="justify">Este proyecto, llamado <b>asistente académico</b>, fue desarrollado en <b>pseint</b> como un ejercicio práctico para fortalecer la lógica de programación mediante la creación de un sistema de seguimiento académico desde la consola. El programa cuenta con un menú principal de ocho opciones que permite <b>registrar, editar, eliminar, buscar, listar y consultar la información completa</b> de los seguimientos académicos, además de mostrar estadísticas sobre los estados de las actividades. Cada seguimiento almacena datos como el nombre del estudiante, el curso, la materia, el docente, la actividad académica, la fecha, el estado y una observación, utilizando nueve arreglos con una capacidad declarada de <b>100 posiciones cada uno</b>. Durante su desarrollo se aplicaron conceptos fundamentales de programación, como variables, arreglos, estructuras condicionales, ciclos repetitivos y estructuras de selección, además de procesos para buscar, modificar, eliminar y organizar registros. Este proyecto permite poner en práctica los conocimientos adquiridos en PSeInt y sirve como base para desarrollar sistemas de seguimiento académico más avanzados utilizando otros lenguajes y tecnologías.</p>

<h2 align="center">⚙️ Funcionamiento del menú principal</h2>

### ➕ Registrar seguimiento académico

<p align="justify">La opción <b>1) registrar seguimiento académico</b> permite registrar un nuevo seguimiento en el sistema. Al comenzar, el programa asigna un identificador mediante la variable <b>siguienteID</b>, lo almacena en el arreglo <b>id</b> y aumenta su valor en uno. Después, solicita el <b>nombre del estudiante, curso, materia, docente, actividad académica, fecha, estado y observación</b>. Los datos se almacenan en la posición correspondiente de sus respectivos arreglos. Finalmente, aumenta la variable <b>totalRegistros</b> en uno y muestra el mensaje <b>"seguimiento academico registrado correctamente."</b>. El sistema presenta los estados <b>pendiente, en proceso, entregada y calificada</b> como opciones de referencia, pero no valida que el usuario introduzca exclusivamente esos valores ni comprueba que exista espacio disponible antes de registrar un nuevo seguimiento.</p>

### ✏️ Editar seguimiento académico

<p align="justify">La opción <b>2) editar seguimiento académico</b> permite modificar la información de un seguimiento registrado. Primero, el programa comprueba si existen registros mediante la variable <b>totalRegistros</b>. Si no hay seguimientos almacenados, muestra el mensaje <b>"no hay seguimientos registrados."</b>. En caso contrario, presenta una lista con el ID, estudiante, curso, materia, docente, actividad y fecha de cada seguimiento, junto con su estado. Después, solicita el ID del seguimiento que se desea editar y utiliza la variable lógica <b>encontrado</b> para determinar si existe una coincidencia. Si encuentra el registro, solicita los nuevos datos del estudiante, curso, materia, docente, actividad académica, fecha, estado y observación, actualizando directamente los valores de los arreglos correspondientes. El ID original se mantiene sin cambios. Finalmente, presenta el mensaje <b>"seguimiento academico editado correctamente."</b>. Si el identificador no coincide con ningún registro, muestra el mensaje <b>"no se encontro un seguimiento con ese id."</b>.</p>

### 🗑️ Eliminar seguimiento académico

<p align="justify">La opción <b>3) eliminar seguimiento académico</b> permite eliminar un seguimiento mediante su identificador. Antes de realizar la operación, el programa comprueba si existen registros. Si no hay seguimientos almacenados, muestra el mensaje <b>"no hay seguimientos registrados."</b>. Si existen registros, presenta una lista con el ID, estudiante, curso, materia, docente, actividad y fecha, además del estado. Después, solicita el ID que se desea eliminar e inicializa la variable <b>encontrado</b> con el valor <b>falso</b>. Cuando localiza una coincidencia, cambia la variable a <b>verdadero</b> y, si el registro no ocupa la última posición, utiliza un ciclo <b>para</b> controlado por la variable <b>j</b> para desplazar hacia la izquierda los datos posteriores en los arreglos <b>id, estudiante, curso, materia, docente, actividad, fecha, estado y observacion</b>. Posteriormente, disminuye la variable <b>totalRegistros</b> en uno y muestra el mensaje <b>"seguimiento academico eliminado correctamente."</b>. Si el ID no existe, presenta el mensaje <b>"no se encontro un seguimiento con ese id."</b>. El código no limpia explícitamente la última posición ni incluye una instrucción para interrumpir el recorrido después de encontrar y eliminar un seguimiento.</p>

### 🔎 Buscar seguimiento académico

<p align="justify">La opción <b>4) buscar seguimiento académico</b> permite localizar un seguimiento mediante su ID. Primero, el programa comprueba si existen registros. Si no hay seguimientos almacenados, muestra el mensaje <b>"no hay seguimientos registrados."</b>. En caso contrario, solicita el identificador que se desea buscar e inicializa la variable lógica <b>encontrado</b> con el valor <b>falso</b>. A continuación, utiliza un ciclo <b>para</b> para recorrer los identificadores almacenados y compararlos con el valor introducido mediante la condición <b>id[i] = idBuscar</b>. Cuando encuentra una coincidencia, cambia la variable <b>encontrado</b> a <b>verdadero</b> y muestra el mensaje <b>"datos encontrados"</b>, seguido de la información completa del seguimiento en una sola línea. Si finaliza el recorrido sin encontrar el identificador solicitado, presenta el mensaje <b>"no se encontro un seguimiento con ese id."</b>.</p>

### 📋 Listar seguimientos académicos

<p align="justify">La opción <b>5) listar seguimientos académicos</b> permite visualizar todos los seguimientos registrados en el sistema. Antes de mostrar la información, el programa comprueba si la variable <b>totalRegistros</b> es igual a cero. Si no existen registros, muestra el mensaje <b>"no hay seguimientos registrados."</b>. Si hay seguimientos disponibles, presenta el encabezado <b>"datos registrados"</b> y utiliza un ciclo <b>para</b> para recorrer los arreglos desde la primera posición hasta el total de registros almacenados. Durante el recorrido, muestra el ID, el estudiante, el curso, la materia, el docente, la actividad, la fecha, el estado y la observación de cada seguimiento. Esta función permite consultar los registros existentes sin necesidad de buscar cada seguimiento individualmente.</p>

### 📄 Ver detalles

<p align="justify">La opción <b>6) ver detalles</b> permite consultar toda la información de un seguimiento específico. Primero, el programa comprueba si existen registros. Si no hay seguimientos almacenados, muestra el mensaje <b>"no hay seguimientos registrados."</b>. En caso contrario, solicita el ID del seguimiento que se desea consultar e inicializa la variable <b>encontrado</b> con el valor <b>falso</b>. Después, utiliza un ciclo <b>para</b> para recorrer los registros y comparar los identificadores. Cuando encuentra una coincidencia, cambia la variable a <b>verdadero</b> y muestra los datos completos del seguimiento por separado: <b>ID, estudiante, curso, materia, docente, actividad, fecha, estado y observación</b>. Si el identificador introducido no coincide con ningún registro, presenta el mensaje <b>"no se encontro un seguimiento con ese id."</b>.</p>

### 📊 Mostrar estadísticas

<p align="justify">La opción <b>7) mostrar estadísticas</b> permite conocer la cantidad total de seguimientos académicos y su distribución según el estado de las actividades. Primero, el programa comprueba si existen registros. Si no hay seguimientos almacenados, muestra el mensaje <b>"no hay seguimientos registrados."</b>. En caso contrario, inicializa en cero los contadores <b>totalPendientes, totalProceso, totalEntregadas y totalCalificadas</b>. Después, utiliza un ciclo <b>para</b> para recorrer los registros y comparar el valor de cada elemento del arreglo <b>estado</b> con los estados <b>"pendiente", "en proceso", "entregada" y "calificada"</b>. Cuando encuentra una coincidencia, incrementa el contador correspondiente. Finalmente, muestra el total de seguimientos y las cantidades de pendientes, en proceso, entregadas y calificadas. La clasificación se realiza mediante comparaciones exactas, por lo que los estados diferentes de esas cuatro cadenas no se contabilizan en ninguna de las categorías.</p>

### 🚪 Salir del menú principal

<p align="justify">La opción <b>8) salir</b> permite finalizar la ejecución del programa y muestra el mensaje <b>"gracias por utilizar asistente academico."</b>. El menú principal se encuentra dentro de una estructura repetitiva <b>repetir ... hasta que</b>, que mantiene el programa en funcionamiento mientras el usuario realiza las operaciones disponibles. En el código actual, la condición de salida es <b>hasta que opcion = 8</b>, por lo que seleccionar la opción 8 permite terminar el ciclo y finalizar la ejecución del algoritmo.</p>

<h2 align="center">🧠 Temas aplicados en el proyecto</h2>

### 📦 Variables

<p align="justify">En este proyecto se utilizan variables para almacenar la opción seleccionada en el menú, controlar la cantidad de seguimientos registrados, asignar identificadores, recorrer los arreglos, buscar registros y controlar las operaciones de edición y eliminación. También se utilizan variables para contabilizar los diferentes estados académicos. Cada variable cumple una función específica dentro de las operaciones del sistema.</p>

🔢 **opcion:** Almacena la opción seleccionada por el usuario en el menú principal.

📊 **totalRegistros:** Controla la cantidad de seguimientos académicos registrados.

🆔 **siguienteID:** Almacena el siguiente identificador que se asignará a un nuevo seguimiento.

🔄 **i:** Funciona como contador en los ciclos <b>para</b> utilizados para recorrer los registros.

🔁 **j:** Controla el desplazamiento de los datos durante la eliminación de un seguimiento.

🔎 **idBuscar:** Almacena el identificador introducido por el usuario para buscar, editar, eliminar o consultar un seguimiento.

✅ **encontrado:** Variable lógica que indica si se encontró el identificador solicitado.

### 🗃️ Arreglos

<p align="justify">En este proyecto se utilizan nueve arreglos relacionados con los datos de cada seguimiento académico. Cada arreglo tiene una capacidad declarada de <b>100 posiciones</b> y utiliza el mismo índice para representar la información correspondiente a un mismo registro. Por ejemplo, los datos de un seguimiento situado en la posición <b>1</b> se encuentran distribuidos entre <b>id[1], estudiante[1], curso[1], materia[1], docente[1], actividad[1], fecha[1], estado[1] y observacion[1]</b>. Esta organización permite recorrer, buscar, modificar, mostrar y eliminar los seguimientos de manera ordenada.</p>

🆔 **id[100]:** Almacena los identificadores de los seguimientos académicos.

🎓 **estudiante[100]:** Almacena los nombres de los estudiantes.

🏫 **curso[100]:** Almacena los cursos correspondientes a los estudiantes.

📚 **materia[100]:** Almacena las materias de los seguimientos académicos.

👨‍🏫 **docente[100]:** Almacena los nombres de los docentes.

📝 **actividad[100]:** Almacena las actividades académicas asignadas.

📅 **fecha[100]:** Almacena las fechas de los seguimientos.

📌 **estado[100]:** Almacena el estado de cada actividad académica.

💬 **observacion[100]:** Almacena las observaciones adicionales de cada seguimiento.

### 🔀 Estructuras condicionales

<p align="justify">En este proyecto se utilizan las estructuras <b>si</b> y <b>sino</b> para comprobar si existen seguimientos registrados antes de realizar determinadas operaciones, verificar si un identificador coincide con el registro solicitado, determinar si se deben desplazar los datos durante una eliminación y clasificar los registros según su estado académico. También se utilizan condiciones para comprobar si se encontró un seguimiento y decidir si se debe mostrar un mensaje cuando el identificador no existe.</p>

### 🔄 Estructuras repetitivas

<p align="justify">En este proyecto se utilizan los ciclos <b>para</b> y <b>repetir ... hasta que</b>. Los ciclos <b>para</b> permiten recorrer los arreglos para mostrar los seguimientos, buscar identificadores, modificar información, consultar detalles y calcular estadísticas. Durante la eliminación, también se utilizan para desplazar los datos de los registros posteriores una posición hacia la izquierda. Por otro lado, el ciclo <b>repetir ... hasta que</b> mantiene activo el menú principal para que el usuario pueda realizar diferentes operaciones hasta seleccionar la opción de salida.</p>

### 🎯 Estructura según

<p align="justify">El programa utiliza la estructura <b>segun</b> para evaluar el valor almacenado en la variable <b>opcion</b> y ejecutar el bloque de instrucciones correspondiente. Cada caso representa una operación específica del sistema: <b>registrar, editar, eliminar, buscar, listar, ver detalles, mostrar estadísticas o salir</b>. También se utiliza el bloque <b>de otro modo</b> para mostrar el mensaje <b>"opcion no valida."</b> cuando el usuario introduce un valor que no coincide con ninguna de las opciones definidas.</p>

### 🔢 Dimensionamiento de arreglos

<p align="justify">El programa utiliza la instrucción <b>dimension</b> para establecer la capacidad de los nueve arreglos que almacenan la información académica. Cada arreglo se declara con <b>100 posiciones</b>, mientras que la variable <b>totalRegistros</b> controla la cantidad actual de seguimientos registrados. Las operaciones recorren las posiciones comprendidas entre la primera y la última ocupada según ese contador. Sin embargo, el código actual no comprueba si se ha alcanzado la capacidad de los arreglos antes de registrar otro seguimiento.</p>

### 🔄 Reorganización de registros

<p align="justify">Cuando se elimina un seguimiento, el programa utiliza un ciclo <b>para</b> controlado por la variable <b>j</b> para desplazar hacia la izquierda los datos de los registros posteriores. Este procedimiento se aplica a los nueve arreglos: <b>id, estudiante, curso, materia, docente, actividad, fecha, estado y observacion</b>. Después del desplazamiento, la variable <b>totalRegistros</b> disminuye en uno. El código no limpia explícitamente la última posición ni incluye una instrucción para finalizar inmediatamente el recorrido de búsqueda después de eliminar el registro.</p>

<h2 align="center">¿Cómo se implementaron las operaciones crud en el proyecto?</h2>

<p align="justify">Las operaciones <b>crud</b> se implementaron mediante las opciones del menú principal para administrar los seguimientos académicos. La operación <b>crear</b> corresponde a <b>registrar seguimiento académico</b>, donde se introducen los datos de un nuevo registro; <b>leer</b> se realiza mediante las opciones <b>buscar seguimiento académico, listar seguimientos académicos y ver detalles</b>; <b>actualizar</b> corresponde a <b>editar seguimiento académico</b>, donde se modifican los datos de un seguimiento registrado; y <b>eliminar</b> se realiza mediante la opción <b>eliminar seguimiento académico</b>, que retira el registro de la lista activa y desplaza los datos posteriores cuando es necesario. Estas operaciones utilizan variables, arreglos, condicionales y ciclos para gestionar la información almacenada durante la ejecución del programa.</p>

<h2 align="center">Diagrama de flujo del proyecto</h2>

<img src="./asistente_academico.png" alt="diagrama de flujo de asistente academico" width="100%">

<h2 align="center">🛡️ Validaciones del programa</h2>

### 📭 No existen seguimientos registrados

<p align="justify">Esta comprobación se utiliza en las opciones de <b>editar, eliminar, buscar, listar, ver detalles y mostrar estadísticas</b>. El programa comprueba si la variable <b>totalRegistros</b> es igual a <b>0</b>. Si no existen registros, muestra el mensaje <b>"no hay seguimientos registrados."</b> y evita continuar con la operación que necesita información almacenada. Esta comprobación permite gestionar de manera controlada las consultas y modificaciones cuando el sistema está vacío.</p>

### ⚠️ Seguimientos no encontrados

<p align="justify">Esta comprobación se utiliza en las opciones de <b>editar, eliminar, buscar y ver detalles</b>. El programa inicializa la variable lógica <b>encontrado</b> con el valor <b>falso</b> y recorre los registros comparando el ID solicitado con los identificadores almacenados. Si encuentra una coincidencia, cambia la variable a <b>verdadero</b> y ejecuta la operación correspondiente. Si termina el recorrido sin encontrar el registro, muestra el mensaje <b>"no se encontro un seguimiento con ese id."</b>. De esta manera, el sistema informa cuando el identificador introducido no corresponde a un seguimiento registrado.</p>

### 📊 Clasificación de estados académicos

<p align="justify">Esta comprobación se realiza en la opción de <b>mostrar estadísticas</b>. El programa compara el contenido del arreglo <b>estado</b> con las cadenas <b>"pendiente", "en proceso", "entregada" y "calificada"</b> e incrementa los contadores correspondientes cuando encuentra coincidencias. Sin embargo, no existe una validación que limite los valores introducidos durante el registro o la edición. Por lo tanto, los estados diferentes de las cuatro cadenas no se contabilizan dentro de las categorías mostradas.</p>

### ⚠️ Capacidad de los arreglos

<p align="justify">Los arreglos tienen una capacidad declarada de <b>100 posiciones</b>. No obstante, el código actual no incluye una condición como <b>totalRegistros &lt; 100</b> antes de registrar un nuevo seguimiento. Por esta razón, no existe una validación explícita que impida superar la capacidad declarada. El programa tampoco valida el formato de la fecha ni el contenido de los demás campos introducidos por el usuario.</p>

### 🔢 Opción no válida

<p align="justify">La estructura <b>segun</b> incluye el bloque <b>de otro modo</b>, que muestra el mensaje <b>"opcion no valida."</b> cuando el usuario introduce un valor que no coincide con las opciones disponibles del menú. La condición de salida del ciclo es <b>hasta que opcion = 8</b>, por lo que la opción de salida definida en el menú coincide con la condición que finaliza la repetición.</p>

<h2 align="center">🎯 Objetivo del proyecto</h2>

<p align="justify">El objetivo principal de este proyecto es fortalecer la <b>lógica de programación</b> mediante el desarrollo de un sistema de seguimiento académico en <b>pseint</b>. A través de su construcción se busca aplicar los conocimientos adquiridos sobre variables, arreglos, estructuras condicionales, ciclos repetitivos y estructuras de selección, integrándolos para resolver un problema de gestión de información académica. Además, el proyecto permite comprender cómo registrar, consultar, modificar y eliminar seguimientos, así como obtener estadísticas sobre los estados de las actividades académicas. De esta manera, se establece una base para desarrollar sistemas de gestión más completos utilizando otros lenguajes y tecnologías.</p>

<img width="100%" src="https://capsule-render.vercel.app/api?type=waving&color=0:007ACC,100:5DADE2&height=110&section=footer&text=%C2%A9%202026%20%7C%20L%C3%B3gica%20de%20programaci%C3%B3n%20hecha%20en%20pseint%20%7C%20asistente%20acad%C3%A9mico&fontSize=14&fontColor=FFFFFF&fontAlignY=87.5"/>