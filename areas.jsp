<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="seguridad/validarSesion.jsp" %>

<!DOCTYPE html>
<html lang="es-MX">

<head>

<meta charset="UTF-8">

<title>Catálogo de Áreas de Concentración</title>

<link rel="stylesheet" href="css/estilos.css">

<style>

body{

    font-family:Arial, Helvetica, sans-serif;
    background:#f4f4f4;
    margin:0;

}

header{

    background:#2d6a4f;
    color:white;
    padding:20px;
    text-align:center;

}

table{

    width:95%;
    margin:30px auto;
    border-collapse:collapse;
    background:white;

}

th{

    background:#2d6a4f;
    color:white;

}

th,td{

    border:1px solid #ccc;
    padding:12px;
    text-align:center;
    vertical-align:top;

}

</style>

</head>

<body>

<%@ include file="componentes/menuNavegacion.jsp" %>

<header>

<h1>Catálogo de Áreas de Concentración</h1>

</header>

<%

String url="jdbc:postgresql://localhost:5432/proyecto";
String usuario="arath";
String password="Arath1845";

try{

Class.forName("org.postgresql.Driver");

Connection con=
DriverManager.getConnection(
url,
usuario,
password
);

String consulta="""

SELECT

a.nombre,
a.descripcion,

COUNT(DISTINCT r.id_region) AS cantidad_regiones,

STRING_AGG(
DISTINCT r.nombre,
', '
ORDER BY r.nombre
) AS regiones,

COUNT(DISTINCT e.id_especie) AS cantidad_especies,

STRING_AGG(
DISTINCT e.nombre_comun,
', '
ORDER BY e.nombre_comun
) AS especies

FROM area_concentracion a

LEFT JOIN region r

ON a.id_area=r.id_area

LEFT JOIN especie_region er

ON r.id_region=er.id_region

LEFT JOIN especie e

ON er.id_especie=e.id_especie

GROUP BY

a.id_area,
a.nombre,
a.descripcion

ORDER BY

a.nombre

""";

PreparedStatement ps=
con.prepareStatement(consulta);

ResultSet rs=
ps.executeQuery();

%>

<table>

<tr>

<th>
Área de concentración
</th>

<th>
Descripción
</th>

<th>
Regiones
</th>

<th>
Cantidad de regiones
</th>

<th>
Especies
</th>

<th>
Cantidad de especies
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

<%=rs.getString("descripcion")%>

</td>

<td>

<%=rs.getString("regiones") != null ?
rs.getString("regiones")
:
"Sin regiones"%>

</td>

<td>

<%=rs.getInt("cantidad_regiones")%>

</td>

<td>

<%=rs.getString("especies") != null ?
rs.getString("especies")
:
"Sin especies registradas"%>

</td>

<td>

<%=rs.getInt("cantidad_especies")%>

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

<td colspan="6">

<%=e.getMessage()%>

</td>

</tr>

<%

}

%>

</table>

</body>

</html>