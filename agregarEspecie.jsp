<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="seguridad/validarSesion.jsp" %>
<!DOCTYPE html>
<html lang="es-MX">

<head>

    <meta charset="UTF-8">
    <title>Agregar especie</title>

    <link rel="stylesheet" href="css/estilos.css">

</head>

<body>
    <%@ include file="componentes/menuNavegacion.jsp" %>
<header>
    <h1>Agregar nueva especie</h1>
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

%>

<form method="post" class="formulario">

    <label>Nombre común</label><br>
    <input type="text" name="nombre_comun" required>

    <br><br>

    <label>Nombre científico</label><br>
    <input type="text" name="nombre_cientifico" required>

    <br><br>

    <label>Fotografía</label><br>
    <input type="text" name="fotografia">

    <br><br>

    <label>Descripción</label><br>
    <textarea name="descripcion" rows="4" cols="40"></textarea>

    <br><br>

    <label>Número de ejemplares</label><br>
    <input type="number" name="numero_ejemplares" required>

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

        <option value="<%=rsGenero.getInt("id_genero")%>">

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

        <option value="<%=rsTipo.getInt("id_tipo")%>">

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

        <option value="<%=rsEstado.getInt("id_estado")%>">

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
    
    <option value="">
    Seleccione un área
    </option>
    
    <%
    
    Statement stArea = con.createStatement();
    
    ResultSet rsArea = stArea.executeQuery(
        "SELECT id_area,nombre FROM area_concentracion ORDER BY nombre"
    );
    
    
    while(rsArea.next()){
    
    %>
    
    <option value="<%=rsArea.getInt("id_area")%>">
    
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

while(rsRegion.next()){

%>

<option

value="<%=rsRegion.getInt("id_region")%>"

data-area="<%=rsRegion.getInt("id_area")%>"

style="display:none"

>

<%=rsRegion.getString("nombre")%>

</option>

<%

}

rsRegion.close();
stRegion.close();

%>

    </select>

    <br>

    <small>
        En Mac usa ⌘ (Command) y en Windows Ctrl para seleccionar varias regiones.
    </small>

    <br><br>

    <button type="submit">

        Guardar especie

    </button>

</form>

<%

if(request.getMethod().equals("POST")){

    String sql = """
        INSERT INTO especie
        (
            nombre_comun,
            nombre_cientifico,
            fotografia,
            descripcion,
            numero_ejemplares,
            id_genero,
            id_tipo,
            id_estado
        )
        VALUES(?,?,?,?,?,?,?,?)
    """;

    PreparedStatement ps = con.prepareStatement(
        sql,
        Statement.RETURN_GENERATED_KEYS
    );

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

    ps.executeUpdate();

    ResultSet claves = ps.getGeneratedKeys();

    int idEspecie = 0;

    if(claves.next()){

        idEspecie = claves.getInt(1);

    }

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
        "INSERTAR"
    );
    
    
    psGestion.setInt(
        6,
        0
    );
    
    
    psGestion.setInt(
        7,
        Integer.parseInt(
            request.getParameter("numero_ejemplares")
        )
    );
    
    
    psGestion.setString(
        8,
        "Nueva especie registrada"
    );
    
    
    psGestion.executeUpdate();
    
    psGestion.close();

    claves.close();
    ps.close();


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

alert("Especie agregada correctamente.");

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
    
        let area = document.getElementById("area").value;
    
        let regiones = document.querySelectorAll("#regiones option");
    
    
        regiones.forEach(function(region){
    
            if(region.dataset.area == area){
    
                region.style.display="";
    
            }else{
    
                region.style.display="none";
                region.selected=false;
    
            }
    
        });
    
    }
    
    </script>
</body>

</html>