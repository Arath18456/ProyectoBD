<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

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


    String correo = request.getParameter("correo");
    String contrasena = request.getParameter("contrasena");


    String sql = """
        SELECT *
        FROM usuario
        WHERE correo=?
        AND contrasena=?
    """;


    PreparedStatement ps = con.prepareStatement(sql);


    ps.setString(1, correo);
    ps.setString(2, contrasena);


    ResultSet rs = ps.executeQuery();


    if(rs.next()){


        session.setAttribute(
            "id_usuario",
            rs.getInt("id_usuario")
        );


        session.setAttribute(
            "nombre",
            rs.getString("nombre")
        );


        session.setAttribute(
            "rol",
            rs.getString("rol")
        );


        response.sendRedirect("menu.jsp");


    }else{


%>

<script>

alert("Correo o contraseña incorrectos");

window.location="index.jsp";

</script>


<%

    }


    rs.close();
    ps.close();
    con.close();


}catch(Exception e){

%>

<h2>Error de conexión</h2>

<p><%=e.getMessage()%></p>

<%

}

%>