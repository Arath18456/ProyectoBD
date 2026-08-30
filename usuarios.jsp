<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ include file="seguridad/validarSesion.jsp" %>


<!DOCTYPE html>
<html lang="es-MX">

<head>

<meta charset="UTF-8">

<title>Usuarios</title>

<link rel="stylesheet" href="css/estilos.css">

<style>
:root{

--azul:#12355b;
--turquesa:#00a6a6;
--verde:#2a9d8f;
--fondo:#edf2f4;
--blanco:#ffffff;
--rojo:#e63946;

}


*{

margin:0;
padding:0;
box-sizing:border-box;

}


body{

font-family:'Segoe UI',sans-serif;

background:
linear-gradient(
135deg,
#edf2f4,
#d8f3dc
);

color:#263238;

}




.navegacion{


width:240px;

height:100vh;

position:fixed;

left:0;

top:0;

background:#12355b;

padding-top:30px;

box-shadow:
5px 0 20px rgba(0,0,0,.2);


}



.navegacion a{


display:block;

padding:15px 25px;

color:white;

text-decoration:none;

transition:.3s;


}



.navegacion a:hover{


background:#00a6a6;

padding-left:35px;


}



.contenedor,
header,
table,
.formulario{


margin-left:270px;


}



header{


background:white;

margin-top:30px;

margin-right:40px;

padding:25px;

border-radius:20px;

box-shadow:
0 10px 25px rgba(0,0,0,.1);


}


header h1{


color:#12355b;

}





table{


width:calc(100% - 310px);

margin-top:30px;

margin-right:40px;

background:white;

border-radius:20px;

overflow:hidden;

box-shadow:
0 10px 25px rgba(0,0,0,.1);


}



th{


background:#12355b;

color:white;

padding:18px;


}


td{


padding:15px;

border-bottom:1px solid #ddd;


}



tr:hover{


background:#e0fbfc;


}




button,
.agregar,
.editar,
.eliminar{


border:none;

padding:12px 20px;

border-radius:30px;

font-weight:bold;

cursor:pointer;

transition:.3s;

text-decoration:none;


}



.agregar{


background:#2a9d8f;

color:white;


}


.agregar:hover{


background:#21867a;


}



.editar{


background:#457b9d;

color:white;


}


.eliminar{


background:#e63946;

color:white;


}



.editar:hover,
.eliminar:hover,
.agregar:hover{


transform:translateY(-3px);

}




.formulario{


width:600px;

background:white;

padding:40px;

border-radius:25px;

box-shadow:
0 15px 35px rgba(0,0,0,.15);


}



.formulario input,
.formulario select,
.formulario textarea{


width:100%;

padding:14px;

margin-top:10px;

border-radius:12px;

border:2px solid #ddd;


}



.formulario input:focus{


border-color:#00a6a6;

outline:none;


}



.formulario button{


width:100%;

margin-top:20px;

background:#12355b;

color:white;


}


.formulario button:hover{


background:#00a6a6;


}





img{


border-radius:15px;

box-shadow:
0 5px 15px rgba(0,0,0,.2);


}
</style>


</head>


<body>


<%@ include file="componentes/menuNavegacion.jsp" %>


<header>

<h1>
Catálogo de Usuarios
</h1>

</header>

<%

String rolSesion = (String)session.getAttribute("rol");

if(rolSesion != null && rolSesion.equals("Administrador")){

%>

<a href="agregarUsuario.jsp" class="agregar">
Agregar usuario
</a>

<%

}

%>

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



String sql="""

SELECT

id_usuario,
nombre,
correo,
rol

FROM usuario

ORDER BY nombre

""";


PreparedStatement ps =
con.prepareStatement(sql);


ResultSet rs =
ps.executeQuery();


%>



<table>


<tr>

<th>
Nombre
</th>


<th>
Correo
</th>


<th>
Rol
</th>

<th>
    Acciones
    </th>

</tr>


<%


while(rs.next()){


%>


<tr>


<td>

<%=rs.getString("nombre")%>

</td>


<td>

<%=rs.getString("correo")%>

</td>


<td>

<%=rs.getString("rol")%>

</td>

<td>

    <%
    
    if("Administrador".equals(rolSesion)){
    
    %>
    
    <a 
    class="eliminar"
    href="eliminarUsuario.jsp?id=<%=rs.getInt("id_usuario")%>"
    onclick="return confirm('¿Desea eliminar este usuario?');">
    
    Eliminar
    
    </a>
    
    <%
    
    }else{
    
    %>
    
    Sin permisos
    
    <%
    
    }
    
    %>
    
    </td>


</tr>


<%


}


rs.close();

ps.close();

con.close();


}catch(Exception e){


%>


<tr>

<td>

<%=e.getMessage()%>

</td>

</tr>


<%


}


%>


</table>


</body>

</html>