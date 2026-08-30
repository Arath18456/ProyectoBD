<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ include file="seguridad/validarSesion.jsp" %>

<!DOCTYPE html>
<html lang="es-MX">

<head>

<meta charset="UTF-8">

<title>Catálogo de Endemismos</title>

<link rel="stylesheet" href="css/estilos.css">

<style>

    :root{
    
        --azul:#12355b;
        --turquesa:#00a6a6;
        --fondo:#edf2f4;
        --blanco:#ffffff;
    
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
    
        margin:30px 40px 30px 270px;
    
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
    
        line-height:1.5;
    
    }
    
    
    
    
    tr:hover{
    
        background:#e0fbfc;
    
    }
    
    
    
    
    td:first-child{
    
        font-weight:bold;
    
        color:#12355b;
    
    }
    
    
    
    
    td:nth-child(3){
    
        font-size:22px;
    
        font-weight:bold;
    
        color:#00a6a6;
    
    }
    
    
    
    
    td:last-child{
    
        text-align:left;
    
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

<h1>
Catálogo de Tipos de Endemismo
</h1>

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



String sql="""

SELECT

t.nombre,

t.descripcion,

COUNT(e.id_especie) AS cantidad,

STRING_AGG(
    e.nombre_comun,
    ', ' 
    ORDER BY e.nombre_comun
) AS especies


FROM tipo_endemismo t


LEFT JOIN especie e

ON t.id_tipo=e.id_tipo


GROUP BY

t.id_tipo,
t.nombre,
t.descripcion


ORDER BY t.nombre

""";



PreparedStatement ps=
con.prepareStatement(sql);


ResultSet rs=
ps.executeQuery();



%>


<table>


<tr>

<th>
Nombre
</th>

<th>
Descripción
</th>

<th>
Número de especies
</th>

<th>
Especies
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

<%=rs.getInt("cantidad")%>

</td>

<td>

    <%=rs.getString("especies") != null 
    ? rs.getString("especies") 
    : "Sin especies registradas"%>
    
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