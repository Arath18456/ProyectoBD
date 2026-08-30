<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ include file="seguridad/validarSesion.jsp" %>

<%

String rol = (String)session.getAttribute("rol");


// Solo administradores

if(!"Administrador".equals(rol)){

%>

<script>

alert("No tienes permisos para eliminar usuarios.");

window.location="usuarios.jsp";

</script>

<%

return;

}


String url="jdbc:postgresql://localhost:5432/proyecto";
String usuario="arath";
String password="Arath1845";


Connection con=null;


try{


Class.forName("org.postgresql.Driver");


con=DriverManager.getConnection(
url,
usuario,
password
);


int idUsuario=Integer.parseInt(
request.getParameter("id")
);



// Evitar borrar la cuenta actual

int usuarioSesion =
(Integer)session.getAttribute("id_usuario");


if(idUsuario == usuarioSesion){


%>

<script>

alert("No puedes eliminar tu propio usuario.");

window.location="usuarios.jsp";

</script>


<%

return;

}



// Revisar si tiene historial

String consultaHistorial="""

SELECT COUNT(*)
FROM gestiona
WHERE id_usuario=?

""";


PreparedStatement psHistorial =
con.prepareStatement(consultaHistorial);


psHistorial.setInt(1,idUsuario);


ResultSet rs =
psHistorial.executeQuery();


rs.next();


int cantidad =
rs.getInt(1);


rs.close();
psHistorial.close();



if(cantidad > 0){


%>


<script>

alert("No se puede eliminar este usuario porque tiene registros en el historial de cambios.");

window.location="usuarios.jsp";

</script>


<%


return;

}



// Eliminar usuario


String sql="""

DELETE FROM usuario
WHERE id_usuario=?

""";


PreparedStatement ps =
con.prepareStatement(sql);


ps.setInt(1,idUsuario);


ps.executeUpdate();


ps.close();

con.close();


%>


<script>

alert("Usuario eliminado correctamente.");

window.location="usuarios.jsp";

</script>


<%


}
catch(Exception e){

%>

<h2>Error al eliminar usuario</h2>

<p>
<%=e.getMessage()%>
</p>

<a href="usuarios.jsp">
Regresar
</a>


<%

}

%>