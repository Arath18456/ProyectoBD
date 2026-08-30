<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="seguridad/validarSesion.jsp" %>

<!DOCTYPE html>
<html lang="es-MX">

<head>

<meta charset="UTF-8">

<title>Catálogo de Regiones</title>

<link rel="stylesheet" href="css/estilos.css">

<style>

    :root{
    
        --azul:#12355b;
        --turquesa:#00a6a6;
        --verde:#2a9d8f;
        --fondo:#edf2f4;
    
    }
    

    
    body{
    
        margin:0;
    
        font-family:'Segoe UI',Arial,Helvetica,sans-serif;
    
        background:
        linear-gradient(
            135deg,
            #edf2f4,
            #d8f3dc
        );
    
        color:#263238;
    
    }
    
    

    
    header{
    
        background:white;
    
        margin:30px 40px 20px 270px;
    
        padding:30px;
    
        border-radius:20px;
    
        box-shadow:
        0 10px 25px rgba(0,0,0,.12);
    
    }
    
    
    
    header h1{
    
        margin:0;
    
        text-align:center;
    
        color:#12355b;
    
        font-size:32px;
    
    }
    

    
    table{
    
        width:calc(100% - 310px);
    
        margin:30px 40px 40px 270px;
    
        border-collapse:collapse;
    
        background:white;
    
        border-radius:20px;
    
        overflow:hidden;
    
        box-shadow:
        0 10px 25px rgba(0,0,0,.12);
    
    }
    
    

    
    th{
    
        background:#12355b;
    
        color:white;
    
        padding:18px;
    
        font-size:16px;
    
    }
    
    

    
    td{
    
        padding:18px;
    
        text-align:center;
    
        border-bottom:1px solid #e0e0e0;
    
    }
    
    

    
    tr:hover{
    
        background:#e0fbfc;
    
    }
    

    
    td:first-child{
    
        font-weight:bold;
    
        color:#12355b;
    
        font-size:17px;
    
    }
    

    
    td:nth-child(2){
    
        font-size:24px;
    
        font-weight:bold;
    
        color:#00a6a6;
    
    }
    

    
    td:last-child{
    
        text-align:left;
    
        line-height:1.6;
    
    }
    
    
    
    @media(max-width:900px){
    
    
    header{
    
        margin:20px;
    
    }
    
    
    table{
    
        width:95%;
    
        margin:20px auto;
    
        font-size:14px;
    
    }
    
    
    }
    
    </style>

</head>

<body>

<%@ include file="componentes/menuNavegacion.jsp" %>

<header>

<h1>Catálogo de Regiones</h1>

</header>

<%

String url="jdbc:postgresql://localhost:5432/proyecto";
String usuario="arath";
String password="Arath1845";

try{

    Class.forName("org.postgresql.Driver");

    Connection con=DriverManager.getConnection(
        url,
        usuario,
        password
    );

    String consulta="""

    SELECT

    r.nombre,

    COUNT(e.id_especie) AS cantidad,

    STRING_AGG(
        e.nombre_comun,
        ', '
        ORDER BY e.nombre_comun
    ) AS especies

    FROM region r

    LEFT JOIN especie_region er

    ON r.id_region=er.id_region

    LEFT JOIN especie e

    ON er.id_especie=e.id_especie

    GROUP BY

    r.id_region,
    r.nombre

    ORDER BY r.nombre

    """;

    PreparedStatement ps=
    con.prepareStatement(consulta);

    ResultSet rs=
    ps.executeQuery();

%>

<table>

<tr>

<th>

Región

</th>

<th>

Número de especies

</th>

<th>

Especies registradas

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

<%=rs.getInt("cantidad")%>

</td>

<td>

<%=rs.getString("especies") != null ?
rs.getString("especies")
:
"Sin especies registradas"%>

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

<td colspan="3">

<%=e.getMessage()%>

</td>

</tr>

<%

}

%>

</table>

</body>

</html>