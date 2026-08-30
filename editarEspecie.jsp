<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="seguridad/validarSesion.jsp" %>
<!DOCTYPE html>
<html lang="es-MX">

<head>

    <meta charset="UTF-8">
    <title>Editar especie</title>

    <link rel="stylesheet" href="css/estilos.css">

</head>

<body>
    <%@ include file="componentes/menuNavegacion.jsp" %>
<header>
    <h1>Editar especie</h1>
</header>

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
    int idEspecie = Integer.parseInt(request.getParameter("id"));

    String consultaEspecie = """
SELECT *
FROM especie
WHERE id_especie=?
""";


PreparedStatement psEspecie =
con.prepareStatement(consultaEspecie);


psEspecie.setInt(1,idEspecie);


ResultSet especie =
psEspecie.executeQuery();


especie.next();
int ejemplaresAntes = especie.getInt("numero_ejemplares");
%>

<form method="post" class="formulario">

    <label>Nombre común</label><br>
    <input 
type="text"
name="nombre_comun"
value="<%=especie.getString("nombre_comun")%>"
required>

    <br><br>

    <label>Nombre científico</label><br>
    <input 
type="text"
name="nombre_cientifico"
value="<%=especie.getString("nombre_cientifico")%>"
required>

    <br><br>

    <label>Fotografía</label><br>
    <input 
type="text"
name="fotografia"
value="<%=especie.getString("fotografia")%>">

    <br><br>

    <label>Descripción</label><br>
    <textarea name="descripcion"><%=especie.getString("descripcion")%></textarea>

    <br><br>

    <label>Número de ejemplares</label><br>
    <input 
type="number"
name="numero_ejemplares"
value="<%=especie.getInt("numero_ejemplares")%>"
required>

    <br><br>

    <label>Género</label><br>

    <select name="id_genero">

    <%

    Statement stGenero = con.createStatement();

    ResultSet rsGenero = stGenero.executeQuery(
        "SELECT id_genero,nombre FROM genero ORDER BY nombre"
    );

    while(rsGenero.next()){

    %>

    <option 
    value="<%=rsGenero.getInt("id_genero")%>"
    
    <%=rsGenero.getInt("id_genero") == especie.getInt("id_genero") ? "selected" : ""%>
    >
    
    <%=rsGenero.getString("nombre")%>
    
    </option>

    <%

    }

    rsGenero.close();
    stGenero.close();

    %>

    </select>

    <br><br>

    <label>Tipo de endemismo</label><br>

    <select name="id_tipo">

    <%

    Statement stTipo = con.createStatement();

    ResultSet rsTipo = stTipo.executeQuery(
        "SELECT id_tipo,nombre FROM tipo_endemismo ORDER BY nombre"
    );

    while(rsTipo.next()){

    %>

    <option 
    value="<%=rsTipo.getInt("id_tipo")%>"
    
    <%=rsTipo.getInt("id_tipo") == especie.getInt("id_tipo") ? "selected" : ""%>
    >
    
    <%=rsTipo.getString("nombre")%>
    
    </option>

    <%

    }

    rsTipo.close();
    stTipo.close();

    %>

    </select>

    <br><br>

    <label>Estado de conservación</label><br>

    <select name="id_estado">

    <%

    Statement stEstado = con.createStatement();

    ResultSet rsEstado = stEstado.executeQuery(
        "SELECT id_estado,nombre FROM estado_conservacion ORDER BY nombre"
    );

    while(rsEstado.next()){

    %>

    <option 
    value="<%=rsEstado.getInt("id_estado")%>"
    
    <%=rsEstado.getInt("id_estado") == especie.getInt("id_estado") ? "selected" : ""%>
    >
    
    <%=rsEstado.getString("nombre")%>
    
    </option>

    <%

    }

    rsEstado.close();
    stEstado.close();

    %>

    </select>

    <br><br>
    <label>Área de concentración</label><br>

    <select id="area" onchange="filtrarRegiones()">
    
    <%
    
    int areaActual = 0;
    
    
    // Obtener el área actual de la especie
    
    String consultaArea = """
    SELECT r.id_area
    FROM especie_region er
    JOIN region r
    ON er.id_region=r.id_region
    WHERE er.id_especie=?
    LIMIT 1
    """;
    
    
    PreparedStatement psAreaActual =
    con.prepareStatement(consultaArea);
    
    psAreaActual.setInt(1,idEspecie);
    
    
    ResultSet rsAreaActual =
    psAreaActual.executeQuery();
    
    
    if(rsAreaActual.next()){
    
        areaActual =
        rsAreaActual.getInt("id_area");
    
    }
    
    
    rsAreaActual.close();
    psAreaActual.close();
    
    
    
    
    Statement stArea = con.createStatement();
    
    ResultSet rsArea =
    stArea.executeQuery(
    "SELECT id_area,nombre FROM area_concentracion ORDER BY nombre"
    );
    
    
    while(rsArea.next()){
    
    %>
    
    
    <option
    
    value="<%=rsArea.getInt("id_area")%>"
    
    <%=rsArea.getInt("id_area")==areaActual ? "selected" : ""%>
    
    >
    
    <%=rsArea.getString("nombre")%>
    
    </option>
    
    
    <%
    
    }
    
    rsArea.close();
    stArea.close();
    
    %>
    
    
    </select>
    
    <br><br>
    
    <label>Regiones donde habita</label><br>

    <select 
id="regiones"
name="regiones" 
multiple 
size="6">
    
    <%
    
    Statement stRegion = con.createStatement();
    
    ResultSet rsRegion = stRegion.executeQuery(
        "SELECT id_region,nombre,id_area FROM region ORDER BY nombre"
    );
    
    
    Statement stSeleccionadas = con.createStatement();
    
    ResultSet rsSeleccionadas = stSeleccionadas.executeQuery(
        "SELECT id_region FROM especie_region WHERE id_especie="+idEspecie
    );
    
    
    java.util.ArrayList<Integer> regionesActuales = new java.util.ArrayList<>();
    
    while(rsSeleccionadas.next()){
    
        regionesActuales.add(
            rsSeleccionadas.getInt("id_region")
        );
    
    }
    
    
    
    while(rsRegion.next()){
    
        int idRegionActual = rsRegion.getInt("id_region");
    
    %>
    
    
    <option 

    value="<%=idRegionActual%>"
    
    data-area="<%=rsRegion.getInt("id_area")%>"
    
    <%
    if(regionesActuales.contains(idRegionActual)){
    %>
    
    selected
    
    <%
    }
    %>
    
    >
    
    <%=rsRegion.getString("nombre")%>
    
    </option>
    
    
    <%
    
    }
    
    
    rsRegion.close();
    stRegion.close();
    
    rsSeleccionadas.close();
    stSeleccionadas.close();
    
    %>
    
    </select>

    <br>

    <small>
        En Mac usa ⌘ (Command) y en Windows Ctrl para seleccionar varias regiones.
    </small>

    <br><br>

    <button type="submit">

        Actualizar especie

    </button>

</form>

<%

if(request.getMethod().equals("POST")){

    String sql = """
    UPDATE especie
    SET
    nombre_comun=?,
    nombre_cientifico=?,
    fotografia=?,
    descripcion=?,
    numero_ejemplares=?,
    id_genero=?,
    id_tipo=?,
    id_estado=?
    WHERE id_especie=?
    """;

    PreparedStatement ps = con.prepareStatement(sql);

    ps.setString(1,request.getParameter("nombre_comun"));
    ps.setString(2,request.getParameter("nombre_cientifico"));
    ps.setString(3,request.getParameter("fotografia"));
    ps.setString(4,request.getParameter("descripcion"));

    ps.setInt(
        5,
        Integer.parseInt(
            request.getParameter("numero_ejemplares")
        )
    );

    ps.setInt(
        6,
        Integer.parseInt(
            request.getParameter("id_genero")
        )
    );

    ps.setInt(
        7,
        Integer.parseInt(
            request.getParameter("id_tipo")
        )
    );

    ps.setInt(
        8,
        Integer.parseInt(
            request.getParameter("id_estado")
        )
    );

    ps.setInt(
    9,
    idEspecie
);

    ps.executeUpdate();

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
        "ACTUALIZAR"
    );
    
    
    psGestion.setInt(
        6,
        ejemplaresAntes
    );
    
    
    psGestion.setInt(
        7,
        Integer.parseInt(request.getParameter("numero_ejemplares"))
    );
    
    
    psGestion.setString(
        8,
        "Se actualizaron los datos de la especie"
    );
    
    
    psGestion.executeUpdate();
    
    psGestion.close();

    // Borrar regiones anteriores

String borrarRegiones = """
DELETE FROM especie_region
WHERE id_especie=?
""";


PreparedStatement psDelete = con.prepareStatement(borrarRegiones);

psDelete.setInt(1,idEspecie);

psDelete.executeUpdate();

psDelete.close();


    String[] regiones = request.getParameterValues("regiones");

    if(regiones != null){

        String sqlRegion = """
            INSERT INTO especie_region
            (
                id_especie,
                id_region
            )
            VALUES (?,?)
        """;

        PreparedStatement psRegion = con.prepareStatement(sqlRegion);

        for(String r : regiones){

            psRegion.setInt(1,idEspecie);
            psRegion.setInt(2,Integer.parseInt(r));

            psRegion.executeUpdate();

        }

        psRegion.close();

    }

%>

<script>

alert("Especie actualizada correctamente.");

window.location="especies.jsp";

</script>

<%

}

con.close();

}
catch(Exception e){

%>

<h2>Error</h2>

<p><%=e.getMessage()%></p>

<%

}

%>

<script>

    function filtrarRegiones(){
    
        let area =
        document.getElementById("area").value;
    
    
        let regiones =
        document.querySelectorAll("#regiones option");
    
    
        regiones.forEach(function(region){
    
    
            if(region.dataset.area == area){
    
                region.style.display="";
    
            }
            else{
    
                region.style.display="none";
                region.selected=false;
    
            }
    
    
        });
    
    }
    
    
    // Ejecutar al abrir la página
    filtrarRegiones();
    
    </script>

</body>

</html>