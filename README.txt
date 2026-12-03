SOLUCIÓN: BEMBOS - GESTIÓN DE SUCURSALES
=========================================

REQUISITOS
- JDK 17
- Apache NetBeans con soporte Maven
- Apache Tomcat 10.1
- MySQL Server y MySQL Workbench (o phpMyAdmin)

PASO 1. CREAR LA BASE DE DATOS
1. Abre MySQL Workbench.
2. Conéctate a tu servidor local.
3. Abre el archivo database.sql.
4. Ejecuta todo el script (icono del rayo).
5. Comprueba que exista la base bembos_db y la tabla sucursal.

PASO 2. CONFIGURAR LA CONEXIÓN
Abre:
src/main/java/pe/cibertec/bembos/config/Conexion.java
Revisa USUARIO y CLAVE. El ejemplo usa usuario root y contraseña vacía.
Si tu MySQL tiene contraseña, escríbela entre comillas en CLAVE.

PASO 3. ABRIR EL PROYECTO
1. Descomprime el ZIP.
2. Abre NetBeans.
3. Selecciona File > Open Project.
4. Selecciona la carpeta bembos-sucursales (donde está pom.xml).
5. Espera a que Maven descargue las dependencias.

PASO 4. CONFIGURAR TOMCAT
1. En NetBeans, abre Tools > Servers.
2. Agrega Apache Tomcat 10.1 si todavía no aparece.
3. Selecciona la carpeta donde instalaste Tomcat.
4. Si NetBeans pide usuario y contraseña de Tomcat, configura un usuario administrador en Tomcat.

PASO 5. EJECUTAR
1. Clic derecho sobre el proyecto.
2. Selecciona Clean and Build.
3. Luego selecciona Run.
4. La dirección normalmente será:
   http://localhost:8080/bembos-sucursales/SucursalServlet

PASO 6. PROBAR
- Registra una sucursal con todos los campos.
- Comprueba que aparezca en la tabla.
- Comprueba en MySQL con:
  USE bembos_db;
  SELECT * FROM sucursal;
- Prueba dejar un campo vacío.
- Prueba escribir un DNI que no tenga 8 números.

IMPORTANTE
Este proyecto usa Jakarta Servlet 6 y Tomcat 10.1 (no Tomcat 9).
Si tu clase utiliza Tomcat 9 o javax.servlet, habría que adaptar los imports y dependencias.
Bootstrap se carga desde CDN, por lo que el diseño requiere conexión a Internet.
