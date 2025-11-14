<%@ page language="java" contentType="text/html;charset=UTF-8" %>
<%@ page import="model.Cliente" %>
<%
    Cliente usuario=(Cliente)request.getAttribute("micliente");
%>
<!DOCTYPE html>
<html>
<head>
<link rel="icon" href="imagenes/iconbarbe.png">
    <meta charset="UTF-8">
    <title>Editar Perfil</title>
    <link rel="stylesheet" href="css/EditarPerfil.css">  
</head>
<body> 
    <h2>Editar Perfil</h2>
    <form action="gestioncliente" method="post">
        <input type="hidden" name="menu" value="cliente">
        <input type="hidden" name="accion" value="Actualizar">
        <input type="hidden" name="id" value="<%= usuario.getID_CLIENTE() %>">

        <label>Nombre real:</label>
        <input type="text" name="nomreal" value="<%= usuario.getNOMBREREAL() %>" required><br>

        <label>Usuario:</label>
        <input type="text" name="usuario" value="<%= usuario.getUSUARIO() %>" required><br>

        <label>Correo:</label>
        <input type="email" name="email" value="<%= usuario.getCORREO() %>" required><br>

        <label>Número de Celular:</label>
        <input type="text" name="numerocell" value="<%= usuario.getNRO_CEL() %>" required><br>

        <label>Contraseña:</label>
        <input type="password" name="contrasena" value="<%= usuario.getCONTRASEÑA() %>" required><br>

        <label>Imagen (URL):</label>
        <input type="text" name="imagen" value="<%= usuario.getIMAGENCLI() %>"><br>

        <button type="submit">Guardar Cambios</button>
    </form>
    <br>
    <a href="Index.jsp">Volver al inicio</a>
</body>
</html>
