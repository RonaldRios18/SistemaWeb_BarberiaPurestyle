<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>        
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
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

.contenedor .contenedor-Sedes .Barbero{
    max-width: 200px;
    margin: auto;
    border: 1px solid #666;
    border-radius: 10px;
    padding: 22px;
    transition: .4s;
}
.contenedor .contenedor-Sedes .Barbero:hover{
    box-shadow: 0 0 10px #666;
    scale: 1.05;
    border: 3px solid #666;
}
.contenedor .contenedor-Sedes .Barbero .img-barb{
    width: 120px;
    height: 150px;
    border-radius: 5px;
}
.contenedor .contenedor-Sedes .Barbero .nombre-barb{
    display: block;
    font-size: 15px;
    font-weight: bold;
    text-align: center;
    text-transform: uppercase;
}
.contenedor .contenedor-Sedes .Barbero .precio-item{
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
.contenedor .contenedor-Sedes .Barbero .boton-item{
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
.contenedor .contenedor-Sedes .Barbero .boton-item:hover{
background: #363838;
padding: 6px 16px;
font-size: 15px;
}
</style>
<link rel="icon" href="imagenes/iconbarbe.png">
<title>Selecciona Tu Barbero</title>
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
<div class="titulo" style="text-align:  center;">

<h1>Selecciona Tu Barbero!</h1>
</div>
<section class="contenedor">
<div class="contenedor-Sedes">
        <c:forEach var="b" items="${Listxsedebar}">
        <div class="Barbero">
                <!-- <span class="idsede">ID: ${b.getID_BARB()}</span> -->        
                <span class="nombre-barb">${b.getNOMB_BARB()}</span>
                <img src="${b.getIMG_BARB()}" class="img-barb">
                <a class="boton-item" href="gestioncita?menu=Cita&accion=BarberoSeleccionado&id=${b.getID_BARB()}">Seleccionar Barbero</a>
            </div>
        </c:forEach>
        </div>
</section>
<jsp:include page="Footer.jsp" /> 

</body>
</html>