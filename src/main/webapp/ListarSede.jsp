<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>        
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link rel="stylesheet" href="css/Barbero.css">
<style type="text/css">
*{
    margin: 0;
    padding: 0;
    font-family: 'Open Sans';
}


body { --scrollbar-border-thickness: 0px; --scrollbar-height: 20px; --scrollbar-width: 20px; --scrollbar-border-radius: 5px; --scrollbar-thumb-color: #585E68; } body::-webkit-scrollbar { width: var(--scrollbar-width, 20px); height: var(--scrollbar-height, 20px); }body::-webkit-scrollbar-thumb { background: var(--scrollbar-thumb-color, #3B82F6); border: var(--scrollbar-border-thickness, 3px) solid var(--scrollbar-border-color, rgb(255, 255, 255)); border-radius: var(--scrollbar-border-radius, 4px); }body::-webkit-scrollbar-track { background: var(--scrollbar-track-color, #A1A1AA); }body::-webkit-scrollbar-corner { background: var(--scrollbar-corner-color, #FFFFFF); border: var(--scrollbar-border-thickness, 3px) solid var(--scrollbar-border-color, rgb(255, 255, 255)); border-radius: var(--scrollbar-border-radius, 4px); }body::-webkit-scrollbar-button:vertical:start:increment, #preview::-webkit-scrollbar-button:vertical:end:decrement, #preview::-webkit-scrollbar-button:horizontal:start:increment, #preview::-webkit-scrollbar-button:horizontal:end:decrement { display: var(--show-double-buttons, none); }
html{
    scroll-behavior: smooth;
}
body {
	background-color: #F8F4E6;
}
.principalimagem{
    background: url(imagenes/barberimg.jpg);
    background-size: cover;
    background-repeat: no-repeat;
    background-position: center;
    height: 50vh;
    display: flex;
    justify-content: center;
    align-items: center;
}
.principalimagem h1{
    text-align: center;
    font-size: 40px;
    color: #000;
    padding: 30px 0;
}
.contenedor{
    max-width: 1200px;
    padding: 10px;
    margin: auto;
    display: flex;
    justify-content: space-between;
    contain: paint;
}
.contenedor .contenedor-Sedes {
    margin-top: 30px;
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
    gap: 10px;
    justify-content: center;
    justify-items: center;
    text-align:center;
    width: 100%;
    transition: .3s;
}

.contenedor .contenedor-Sedes .Sede{
    max-width: 200px;
    margin: auto;
    border: 1px solid #666;
    border-radius: 10px;
    padding: 22px;
    transition: .4s;
}
.contenedor .contenedor-Sedes .Sede:hover{
    box-shadow: 0 0 10px #666;
    scale: 1.05;
    border: 3px solid #666;
}
.contenedor .contenedor-Sedes .Sede .img-sede{
    width: 120px;
    height: 150px;
    border-radius: 5px;
}
.contenedor .contenedor-Sedes .Sede .nombre-sede{
    display: block;
    font-size: 15px;
    font-weight: bold;
    text-align: center;
    text-transform: uppercase;
}
.contenedor .contenedor-Sedes .Sede .precio-item{
    display: block;
    text-align: center;
    font-weight: bold;
    font-size: 22px;
}
.idsede{
    display: block;
    font-weight: bold;
    text-align: center;
    text-transform: uppercase;
}
.contenedor .contenedor-Sedes .Sede .boton-item{
    font-size: 13px;
    display: block;
    margin: 10px auto;
    border: none;
    background: black;
    color: #fff;
    padding: 5px 15px;
    border-radius: 5px;
    cursor: pointer;
    text-decoration: none;
    transition: .4s;
}
.contenedor .contenedor-Sedes .Sede .boton-item:hover{
background: #363838;
padding: 6px 17px;
font-size: 15px;
}
</style>
<link rel="icon" href="imagenes/iconbarbe.png">
<title>Selecciona Tu Sede!</title>
</head>
<body>
<%
    request.setAttribute("PaginaActual", "ReservaCita");
%>
<jsp:include page="Header.jsp" />

<div class="principalimagem">
<h1></h1>
</div>
<br><br>

<div class="titulo" style="text-align: center;">
<h1>Selecciona el local de tú Reserva</h1>

</div>
<section class="contenedor">
<div class="contenedor-Sedes">
        <c:forEach var="s" items="${listasede}">
        <div class="Sede">
                <!-- <span class="idsede">ID: ${s.getID_SEDE()}</span> -->        
                <span class="nombre-sede">${s.getNOM_SEDE()}</span>
                <img src="${s.getIMG_SEDE()}" class="img-sede">
                <a class="boton-item" href="gestioncita?menu=Cita&accion=Sedeseleccionada&id=${s.getID_SEDE()}">Seleccionar Sede</a>
            </div>
        </c:forEach>
        </div>
</section>
<script src="js/desplegarmenu.js"></script>   
</body>
</html>