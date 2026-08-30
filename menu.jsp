<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%

if(session.getAttribute("id_usuario") == null){

    response.sendRedirect("index.jsp");

    return;

}

%>


<!DOCTYPE html>
<html lang="es">

<head>

<meta charset="UTF-8">

<title>Menú principal</title>

<link rel="stylesheet" href="css/estilos.css">

</head>


<body>


<div class="menu">


<h1>
    Inventario de Especies Endémicas
</h1>


<h2>
Bienvenido,
<%=session.getAttribute("nombre")%>
</h2>


<p>
Rol:
<%=session.getAttribute("rol")%>
</p>



<div class="opciones">


<a href="especies.jsp">

<button>
    Especies
</button>

</a>


<a href="usuarios.jsp">

<button>
    Usuarios
</button>

</a>


<a href="historial.jsp">

<button>
    Historial
</button>

</a>


<a href="logout.jsp">

<button>
    Cerrar sesión
</button>

</a>


</div>


</div>


</body>

</html>