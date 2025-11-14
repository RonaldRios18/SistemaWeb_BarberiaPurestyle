<%@ page import="model.Cliente" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%
    Cliente usuario = (Cliente) session.getAttribute("usuario");
%>
<c:if test="${not empty sessionScope.usuario}">
<link rel="stylesheet" href="css/nav.css">
<style>
.nombreusu{
color: #000000;
}
</style>
<header>
    <br>
    <a href="gestionproducto?menu=IndexProducto&accion=ListaPro">
        <img class="imgpri" src="imagenes/barberNAV.png">
    </a>
    <nav>
        <ul>
            <li><a style="${PaginaActual eq 'Index' ? 'color: #92BDF9' : ''}" href="Index.jsp">Inicio</a></li>
            <li><a style="${PaginaActual eq 'IndexProducto' ? 'color: #92BDF9' : ''}" href="gestionproducto?menu=IndexProducto&accion=ListaPro">Tienda</a></li>
            <li><a style="${PaginaActual eq 'ReservaCita' ? 'color: #92BDF9' : ''}" href="gestioncita?menu=Cita&accion=ListarSede">Reserva tu Cita</a></li>
            <li><a style="${PaginaActual eq 'Ubicacion' ? 'color: #92BDF9' : ''}" href="gestionSede?menu=Sede&accion=ListaUbicaciones">Ubicanos</a></li>
        </ul>
    </nav>
    <div class="raya"></div>

    <img src="<%= usuario.getIMAGENCLI() %>" class="usuarioimg" onclick="desplegarmenu()">
    <div class="sub-menu-warp" id="subMenu">
        <div class="sub-menu">
            <div class="user-info">
                <img src="<%= usuario.getIMAGENCLI() %>">
                <h3 class="nombreusu"><%= usuario.getNOMBREREAL() %></h3>
            </div>
            <hr>
            <a href="gestioncliente?menu=cliente&accion=Editar&id=<%= usuario.getID_CLIENTE() %>" class="sub-menu-link">
                <img src="imagenes/profile.png">
                <p>Editar Perfil</p>
                <span></span>
            </a>
            
              

            
           <a href="gestionReportes?accion=ListarReportes&codCli=${usuario.ID_CLIENTE}" class="sub-menu-link">
                <img src="imagenes/profile.png">
                <p>Listar Reservas</p>
                <span></span>
            </a>   
     

                 <a href="gestionReportes?accion=listarBoletas&codCli=${usuario.ID_CLIENTE}" class="sub-menu-link">
                <img src="imagenes/profile.png"> <%-- Puedes cambiar el icono si tienes uno para boletas/compras --%>
                <p>Mis Compras/Boletas</p>
                <span></span>
            </a>
            
     
            <a href="gestioncliente?menu=iniciarsesion&accion=Salir" class="sub-menu-link">
                <img src="imagenes/logout.png">
                <p>Cerrar Sesion</p>
                <span></span>
            </a>
        </div>
    </div>
    <br>
</header>
</c:if>

