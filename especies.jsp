<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="seguridad/validarSesion.jsp" %>
<!DOCTYPE html>
<html lang="es-MX">

<head>

<meta charset="UTF-8">

<title>Catálogo de Especies</title>

<link rel="stylesheet" href="css/estilos.css">

<style>

    *{
        box-sizing:border-box;
    }
    
    
    body{
    
        font-family:'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background:#f8f9fa;
        margin:0;
        color:#212529;
    
    }
    
    

    
    header{
    
        background:linear-gradient(135deg,#023047,#126782);
        color:white;
        padding:45px 20px;
        text-align:center;
        box-shadow:0 5px 15px rgba(0,0,0,.25);
    
    }
    
    
    header h1{
    
        margin:0;
        font-size:34px;
        letter-spacing:1px;
    
    }
    
    

    
    .agregar{
    
        display:inline-block;
        margin:30px 5%;
        background:#8338ec;
        color:white;
        padding:14px 28px;
        border-radius:12px;
        text-decoration:none;
        font-weight:bold;
        box-shadow:0 5px 12px rgba(131,56,236,.35);
        transition:.3s;
    
    }
    
    
    .agregar:hover{
    
        background:#5a189a;
        transform:scale(1.05);
    
    }
    
    

    
    .busqueda{
    
        text-align:center;
        margin:25px;
    
    }
    
    
    .busqueda input{
    
        width:380px;
        max-width:80%;
        padding:14px 20px;
        border-radius:30px;
        border:2px solid #ced4da;
        font-size:16px;
        outline:none;
        background:white;
    
    }
    
    
    .busqueda input:focus{
    
        border-color:#8338ec;
    
    }
    
    
    
    .busqueda button{
    
        padding:14px 25px;
        margin-left:10px;
        border:none;
        border-radius:30px;
        background:#06d6a0;
        color:#073b4c;
        font-weight:bold;
        cursor:pointer;
        transition:.3s;
    
    }
    
    
    .busqueda button:hover{
    
        background:#00b383;
    
    }
    
    

    
    table{
    
        width:92%;
        margin:40px auto;
        border-collapse:separate;
        border-spacing:0 12px;
    
    }
    
    
    
    th{
    
        background:#073b4c;
        color:white;
        padding:18px;
        font-size:15px;
    
    }
    
    
    
    th:first-child{
    
        border-radius:15px 0 0 15px;
    
    }
    
    
    th:last-child{
    
        border-radius:0 15px 15px 0;
    
    }
    
    
    
    td{
    
        background:white;
        padding:16px;
        text-align:center;
        box-shadow:0 4px 12px rgba(0,0,0,.08);
    
    }
    
    
    
    tr td:first-child{
    
        border-radius:15px 0 0 15px;
    
    }
    
    
    
    tr td:last-child{
    
        border-radius:0 15px 15px 0;
    
    }
    
    
    
    tr:hover td{
    
        background:#edf6f9;
        transform:scale(1.01);
    
    }
    
    

    
    img{
    
        width:130px;
        height:110px;
        object-fit:cover;
        border-radius:50%;
        border:5px solid #ffd166;
    
    }
    
    

    
    
    .editar,
    .eliminar{
    
        display:inline-block;
        padding:10px 18px;
        border-radius:25px;
        color:white;
        font-weight:bold;
        transition:.3s;
    
    }
    
    
    
    .editar{
    
        background:#118ab2;
    
    }
    
    
    .editar:hover{
    
        background:#073b4c;
    
    }
    
    
    
    .eliminar{
    
        background:#ef476f;
    
    }
    
    
    .eliminar:hover{
    
        background:#c9184a;
    
    }
    
    

    
    .editar,
    .eliminar{
    
        margin:3px;
    
    }
    
    

    
    @media(max-width:900px){
    
    
    table{
    
        width:100%;
        font-size:12px;
    
    }
    
    
    th,td{
    
        padding:8px;
    
    }
    
    
    img{
    
        width:70px;
        height:70px;
    
    }
    
    }
    
    </style>

</head>

<body>
    <%@ include file="componentes/menuNavegacion.jsp" %>
<header>

<h1>Inventario de Especies Endémicas de México</h1>

</header>

<a class="agregar" href="agregarEspecie.jsp">

Agregar especie

</a>


<form method="get" action="especies.jsp" class="busqueda">

    <input 
    type="text" 
    name="buscar"
    placeholder="Buscar especie..."
    value="<%=request.getParameter("buscar") != null ? request.getParameter("buscar") : ""%>"
    >

    <button type="submit">
        Buscar
    </button>

</form>


<%

String url="jdbc:postgresql://localhost:5432/proyecto";

String usuario="arath";

String password="Arath1845";

try{

Class.forName("org.postgresql.Driver");

Connection con=DriverManager.getConnection(url,usuario,password);

String buscar = request.getParameter("buscar");

String consulta;

PreparedStatement ps;


if(buscar != null && !buscar.trim().isEmpty()){


consulta="""

SELECT

e.id_especie,
e.nombre_comun,
e.nombre_cientifico,
e.fotografia,
e.numero_ejemplares,
g.nombre AS genero,
t.nombre AS tipo,
ec.nombre AS estado,
STRING_AGG(r.nombre, ', ' ORDER BY r.nombre) AS regiones

FROM especie e

INNER JOIN genero g
ON e.id_genero=g.id_genero

INNER JOIN tipo_endemismo t
ON e.id_tipo=t.id_tipo

INNER JOIN estado_conservacion ec
ON e.id_estado=ec.id_estado

LEFT JOIN especie_region er
ON e.id_especie=er.id_especie

LEFT JOIN region r
ON er.id_region=r.id_region

WHERE 
e.nombre_comun ILIKE ?
OR
e.nombre_cientifico ILIKE ?

GROUP BY

e.id_especie,
e.nombre_comun,
e.nombre_cientifico,
e.fotografia,
e.numero_ejemplares,
g.nombre,
t.nombre,
ec.nombre

ORDER BY e.nombre_comun

""";


ps = con.prepareStatement(consulta);

ps.setString(1,"%"+buscar+"%");
ps.setString(2,"%"+buscar+"%");


}else{


consulta="""

SELECT

e.id_especie,
e.nombre_comun,
e.nombre_cientifico,
e.fotografia,
e.numero_ejemplares,
g.nombre AS genero,
t.nombre AS tipo,
ec.nombre AS estado,
STRING_AGG(r.nombre, ', ' ORDER BY r.nombre) AS regiones

FROM especie e

INNER JOIN genero g
ON e.id_genero=g.id_genero

INNER JOIN tipo_endemismo t
ON e.id_tipo=t.id_tipo

INNER JOIN estado_conservacion ec
ON e.id_estado=ec.id_estado

LEFT JOIN especie_region er
ON e.id_especie=er.id_especie

LEFT JOIN region r
ON er.id_region=r.id_region

GROUP BY

e.id_especie,
e.nombre_comun,
e.nombre_cientifico,
e.fotografia,
e.numero_ejemplares,
g.nombre,
t.nombre,
ec.nombre

ORDER BY e.nombre_comun

""";


ps = con.prepareStatement(consulta);


}

ResultSet rs=ps.executeQuery();

%>

<table>

<tr>

<th>Foto</th>

<th>Nombre común</th>

<th>Nombre científico</th>

<th>Género</th>

<th>Tipo de endemismo</th>

<th>Estado</th>

<th>Ejemplares</th>

<th>Regiones</th>

<th>Acciones</th>

</tr>

<%

while(rs.next()){

%>

<tr>

<td>

<img src="img/<%=rs.getString("fotografia")%>">

</td>

<td>

<%=rs.getString("nombre_comun")%>

</td>

<td>

<i><%=rs.getString("nombre_cientifico")%></i>

</td>

<td>

<%=rs.getString("genero")%>

</td>

<td>

<%=rs.getString("tipo")%>

</td>

<td>

<%=rs.getString("estado")%>

</td>

<td>

<%=rs.getInt("numero_ejemplares")%>

</td>

<td>

<%=rs.getString("regiones")%>

</td>

<td>
    <a

class="editar"

href="editarEspecie.jsp?id=<%=rs.getInt("id_especie")%>">

Editar

</a>

&nbsp;

<a

class="eliminar"

href="eliminarEspecie.jsp?id=<%=rs.getInt("id_especie")%>"

onclick="return confirm('¿Desea eliminar esta especie?');">

Eliminar

</a>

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

<td colspan="9">

<%=e.getMessage()%>

</td>

</tr>

<%

}

%>

</table>

</body>

</html>