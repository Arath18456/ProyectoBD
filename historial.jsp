<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ include file="seguridad/validarSesion.jsp" %>


<!DOCTYPE html>
<html lang="es">

<head>

<meta charset="UTF-8">

<title>Historial de movimientos</title>

<link rel="stylesheet" href="css/estilos.css">

</head>


<body>
    <%@ include file="componentes/menuNavegacion.jsp" %>

<div class="contenedor">


<h1>
Historial de movimientos
</h1>


<table>

<thead>

<tr>

<th>Usuario</th>

<th>Especie</th>

<th>Movimiento</th>

<th>Fecha</th>

<th>Hora</th>

<th>Antes</th>

<th>Después</th>

<th>Observaciones</th>

</tr>

</thead>


<tbody>


<%

String url = "jdbc:postgresql://localhost:5432/proyecto";
String usuario = "arath";
String password = "Arath1845";


try{


Class.forName("org.postgresql.Driver");


Connection con = DriverManager.getConnection(
    url,
    usuario,
    password
);



String sql = """
SELECT
u.nombre,
e.nombre_comun,
g.tipo_movimiento,
g.fecha,
g.hora,
g.ejemplares_anteriores,
g.ejemplares_actuales,
g.observaciones

FROM gestiona g

JOIN usuario u
ON g.id_usuario=u.id_usuario

LEFT JOIN especie e
ON g.id_especie=e.id_especie

ORDER BY g.id_gestion DESC
""";



PreparedStatement ps =
con.prepareStatement(sql);



ResultSet rs =
ps.executeQuery();



while(rs.next()){


%>


<tr>


<td>
<%=rs.getString("nombre")%>
</td>


<td>

<%

if(rs.getString("nombre_comun")!=null){

%>

<%=rs.getString("nombre_comun")%>

<%

}else{

%>

Especie eliminada

<%

}

%>

</td>



<td>
<%=rs.getString("tipo_movimiento")%>
</td>



<td>
<%=rs.getDate("fecha")%>
</td>



<td>
<%=rs.getTime("hora")%>
</td>



<td>
<%=rs.getObject("ejemplares_anteriores")%>
</td>



<td>
<%=rs.getObject("ejemplares_actuales")%>
</td>



<td>
<%=rs.getString("observaciones")%>
</td>


</tr>


<%

}


rs.close();

ps.close();

con.close();


}catch(Exception e){

out.println(e.getMessage());

}


%>


</tbody>


</table>


<br>


<a href="menu.jsp">

<button>
Regresar al menú
</button>

</a>


</div>


</body>

</html>