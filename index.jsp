<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="es">

<head>

    <meta charset="UTF-8">
    <link rel="icon" href="/img/OsoPanda.jpg">
    <title>Inventario de Especies Endémicas</title>

    <link rel="stylesheet" href="css/estilos.css">

</head>

<body>

<div class="login">

    <h1>Inventario de Especies Endémicas</h1>

    <h2>Iniciar sesión</h2>

    <form action="login.jsp" method="post">

        <label>Correo electrónico</label>

        <input
        type="email"
        name="correo"
        required>

        <label>Contraseña</label>

        <input
        type="password"
        name="contrasena"
        required>

        <button type="submit">

            Ingresar

        </button>

    </form>

</div>

</body>

</html>