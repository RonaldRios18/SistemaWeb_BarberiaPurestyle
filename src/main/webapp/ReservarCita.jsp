<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css" integrity="sha512-Evv84Mr4kqVGRNSgIGL/F/aIDqQb7xQ2vcrdIwxfjThSH8CSR7PBEakCr51Ck+w+/U6swU2Im1vVX0SVk9ABhg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
<link rel="icon" href="imagenes/iconbarbe.png">
<title>Reservar Cita</title>
<style type="text/css">
@import url('https://fonts.googleapis.com/css2?family=Open+Sans:ital,wght@0,300..800;1,300..800&display=swap');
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


.formconte{
display: flex;
justify-content: center;
}
.contenedor {
  width: 100%;
  max-width: 1200px;
  margin: auto;
  display: flex;
  padding: 2rem;
  border-radius: 16px;
  box-shadow: 0 0 30px rgba(0, 0, 0, 0.05);
  background-color: #eeecec;
  gap: 2rem;
}


.conte-barbero {
  width: 30%;
  text-align: center;
  border-right: 1px solid #e0e0e0;
}
.img-bar {
  width: 150px;
  height: 150px;
  object-fit: cover;
  border-radius: 50%;
}
.nom-bar {
  font-size: 1.3rem;
  margin-top: 10px;
  color: #5c5c5c;
}

.contenedor .contenedor-combopegene{
width: 70%;
}
.contenedor .conte-combos{
display: flex;
justify-content: center;
align-items: center;
margin-top: 35px;
}
.contenedor .conte-combos .combo .seleccom{
width: 15rem;
height: 3rem;
padding-left: 15px;
font-size: 16px;
border: 1.9px solid #lightgray;
border-radius: 4px;
color: #39325A;
outline: none;
-webkit-appearance:none;
cursor: pointer;
background: #eeecec;
}
input[type="datetime-local"].seleccom {
  width: 15rem;
  height: 3rem;
  padding-left: 15px;
  font-size: 16px;
  border: 1.9px solid gray;
  border-radius: 4px;
  color: #39325A;
  outline: none;
  background: #eeecec;
  cursor: pointer;
}
.contenedor .conte-combos .combo .titulope1, .titulope2{
position: relative;
color: #908D92
}
.contenedor .conte-combos .combo .titulope1::before{
position: absolute;
content: 'FechaHora:';
top: -24px;
left: -216px;
background: #eeecec;
width: 80px;
height: 22px;
text-align: center;
font-size: 15px
}
.contenedor .conte-combos .combo .titulope2::before{
position: absolute;
content: 'Servicio:';
top: -24px;
left: -216px;
background: #eeecec;
width: 66px;
height: 22px;
text-align: center;
font-size: 15px
}
.contenedor .conte-combos .combo .icon{
position: relative;
font-size: 12px;
color: #908D92;
left: -33px;
pointer-events: none;
padding: 19px 9px 15px 9px;
}
.contenedor .conte-combos .combo{
margin: 20px;
}
.conte-butons{
display: flex;
justify-content: center;
align-items: center;
flex-direction: column;
margin-top: 1rem;
padding: 10px;
}
.btn-success{
font-size: 14px;
background: #80ee8d;
padding: 10px 21px;
border: none;
border-radius: 10px;
cursor: pointer;
margin-bottom: 0.5rem;
}
.btn-cancel{
font-size: 14px;
background: #d53a00;
padding: 10px 20px;
border: none;
border-radius: 10px;
cursor: pointer;
text-decoration: none;
color: #2c2624;
}
</style>
</head>
<body>
<%
    request.setAttribute("PaginaActual", "ReservaCita");
%>
<jsp:include page="Header.jsp" />

<div class="principalimagem">
<h1>¡Reserva tu Cita!</h1>
</div>
<br><br>

<form class="formconte" action="gestioncita?menu=Cita" method="post">
<section class="contenedor">
<div class="conte-barbero">
<h1>Tu Barbero:</h1>
<img class="img-bar" src="${barbero.getIMG_BARB()}">
<h3 class="nom-bar">${barbero.getNOMB_BARB()}</h3>
<input type="hidden" name="idbarbe" value="${barbero.getID_BARB()}">
</div>

<div class="contenedor-combopegene">
  <input type="hidden" name="sede" value="${sessionScope.sedeselect}">
  
  <div class="conte-combos">
    <div class="combo">
  <select class="seleccom" name="servicio" id="servicio" required>
  <option value="" disabled selected>Elija Un Servicio</option>
  <c:forEach var="service" items="${serviciolista}">
  <option value="${service.getID_SERVICIO()}" data-precio="${service.getPRECIO()}">${service.getNOM_SERVICIO()}</option>
  </c:forEach>
  </select>
  <span class="titulope2"></span>
  <i class="fa-solid fa-chevron-down icon"></i>
  </div>
  
  <div class="combo">
  <input type="datetime-local" class="seleccom" id="fechaHora" name="fechaHora" required>
  <span class="titulope1"></span>
  </div>
 
 
 
  </div>
  
  <h2 style="text-align: center; color: #2c3e50;" id="precio">Precio: S/ --</h2>
  
</div>

<div class="conte-butons">
<input type="submit" name="accion" value="Reservar" class="btn btn-success">
<a class="btn btn-cancel" href="gestioncita?menu=Cita&accion=Cancelar">Cancelar</a>
</div>

</section>
</form>

<script>
  document.addEventListener("DOMContentLoaded", function () {
    // Establecer fecha mínima como la fecha/hora actual
    const fechaHoraInput = document.getElementById("fechaHora");
    const now = new Date();
    
    // Ajustar el formato para datetime-local (eliminar los segundos y milisegundos)
    now.setMinutes(now.getMinutes() - now.getTimezoneOffset());
    const fechaMinima = now.toISOString().slice(0, 16);
    
    fechaHoraInput.min = fechaMinima;
    
    // Código existente para el precio del servicio
    const selectServicio = document.getElementById("servicio");
    const precioElemento = document.getElementById("precio");

    selectServicio.addEventListener("change", function () {
      const selectedOption = this.options[this.selectedIndex];
      const precio = selectedOption.getAttribute("data-precio");

      if (precio) {
        precioElemento.textContent = "Precio: S/ " + parseFloat(precio).toFixed(2);
      } else {
        precioElemento.textContent = "Precio: S/ --";
      }
    });
  });
</script>
<script src="js/desplegarmenu.js"></script>   
<jsp:include page="Footer.jsp" /> 

</body>
</html>