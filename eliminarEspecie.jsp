<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="seguridad/validarSesion.jsp" %>
<%

String url = "jdbc:postgresql://localhost:5432/proyecto";
String usuario = "arath";
String password = "Arath1845";

Connection con = null;

try{

    Class.forName("org.postgresql.Driver");

    con = DriverManager.getConnection(
        url,
        usuario,
        password
    );

    int idEspecie = Integer.parseInt(
        request.getParameter("id")
    );

    String consulta = """
SELECT numero_ejemplares
FROM especie
WHERE id_especie=?
""";

PreparedStatement psConsulta =
con.prepareStatement(consulta);

psConsulta.setInt(1,idEspecie);

ResultSet rs = psConsulta.executeQuery();

int ejemplares = 0;

if(rs.next()){

    ejemplares = rs.getInt("numero_ejemplares");

}

rs.close();
psConsulta.close();

String sqlGestion = """
INSERT INTO gestiona
(
    id_usuario,
    id_especie,
    fecha,
    hora,
    tipo_movimiento,
    ejemplares_anteriores,
    ejemplares_actuales,
    observaciones
)
VALUES
(?,?,?,?,?,?,?,?)
""";


PreparedStatement psGestion =
con.prepareStatement(sqlGestion);


psGestion.setInt(
    1,
    (Integer)session.getAttribute("id_usuario")
);

psGestion.setInt(
    2,
    idEspecie
);

psGestion.setDate(
    3,
    new java.sql.Date(System.currentTimeMillis())
);

psGestion.setTime(
    4,
    new java.sql.Time(System.currentTimeMillis())
);

psGestion.setString(
    5,
    "ELIMINAR"
);

psGestion.setInt(
    6,
    ejemplares
);

psGestion.setInt(
    7,
    0
);

psGestion.setString(
    8,
    "Se eliminó la especie"
);

psGestion.executeUpdate();

psGestion.close();

    // Eliminar relaciones con regiones

    String sqlRegion = """
        DELETE FROM especie_region
        WHERE id_especie=?
    """;

    PreparedStatement psRegion =
        con.prepareStatement(sqlRegion);

    psRegion.setInt(1,idEspecie);

    psRegion.executeUpdate();

    psRegion.close();


    // Eliminar especie

    String sqlEspecie = """
        DELETE FROM especie
        WHERE id_especie=?
    """;

    PreparedStatement psEspecie =
        con.prepareStatement(sqlEspecie);

    psEspecie.setInt(1,idEspecie);

    psEspecie.executeUpdate();

    psEspecie.close();

    con.close();

%>

<script>

alert("Especie eliminada correctamente.");

window.location="especies.jsp";

</script>

<%

}
catch(Exception e){

%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Error</title>
</head>

<body>
    <%@ include file="componentes/menuNavegacion.jsp" %>
<h2>Error al eliminar la especie</h2>

<p><%=e.getMessage()%></p>

<br>

<a href="especies.jsp">

Regresar

</a>

</body>

</html>

<%

}

%>