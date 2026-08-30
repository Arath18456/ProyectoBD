<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <title>Prueba PostgreSQL</title>
</head>

<body>

<h1>Prueba de conexión</h1>

<%

String url = "jdbc:postgresql://localhost:5432/proyecto";
String usuario = "arath";
String password = "Arath1845";

try {

    Class.forName("org.postgresql.Driver");

    Connection con = DriverManager.getConnection(
        url,
        usuario,
        password
    );

    out.println("<h2>Conexión exitosa a PostgreSQL</h2>");

    con.close();

} catch(Exception e) {

    out.println("<h2>Error de conexión:</h2>");
    out.println(e.getMessage());

}

%>

</body>
</html>