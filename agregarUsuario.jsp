<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ include file="seguridad/validarSesion.jsp" %>

<!DOCTYPE html>
<html lang="es-MX">

<head>

<meta charset="UTF-8">

<title>Agregar usuario</title>

<link rel="stylesheet" href="css/estilos.css">

</head>


<body>


<%@ include file="componentes/menuNavegacion.jsp" %>


<header>

<h1>Agregar usuario</h1>

</header>



<%

String url="jdbc:postgresql://localhost:5432/proyecto";
String usuario="arath";
String password="Arath1845";


try{


Class.forName("org.postgresql.Driver");


Connection con =
DriverManager.getConnection(
url,
usuario,
password
);


if(request.getMethod().equals("POST")){


String sql="""

INSERT INTO usuario
(
nombre,
correo,
contrasena,
rol
)

VALUES
(?,?,?,?)

""";


PreparedStatement ps =
con.prepareStatement(sql);


ps.setString(
1,
request.getParameter("nombre")
);


ps.setString(
2,
request.getParameter("correo")
);


ps.setString(
3,
request.getParameter("contrasena")
);


ps.setString(
4,
request.getParameter("rol")
);



ps.executeUpdate();


ps.close();


%>


<script>

alert("Usuario agregado correctamente.");

window.location="usuarios.jsp";

</script>


<%


}


%>


<form method="post" class="formulario">


<label>
Nombre
</label>

<br>

<input 
type="text"
name="nombre"
required>


<br><br>



<label>
Correo
</label>

<br>

<input 
type="email"
name="correo"
required>


<br><br>



<label>
Contraseña
</label>

<br>

<input 
type="password"
name="contrasena"
required>


<br><br>



<label>
Rol
</label>

<br>


<select name="rol">


<option value="Administrador">
Administrador
</option>


<option value="Usuario">
Usuario
</option>


</select>


<br><br>



<button type="submit">

Guardar usuario

</button>


</form>


<%


con.close();


}catch(Exception e){


%>


<h2>Error</h2>

<p>

<%=e.getMessage()%>

</p>


<%


}


%>


</body>

</html>