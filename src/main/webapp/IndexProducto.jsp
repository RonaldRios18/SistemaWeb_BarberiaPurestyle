<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>    
<%@ page import="model.Cliente" %>
<!DOCTYPE html>
<html>
<head>
<link rel="icon" href="imagenes/iconbarbe.png">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css" integrity="sha512-Kc323vGBEqzTmouAECnVceyQqyqdsSiqLQISBL29aUW4U/M7pSPA/gEUZQqv1cwx4OnYxTxve5UMg5GT6L4JJg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
<script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<!-- Sweet alert librerias -->   
<script src="https://code.jquery.com/jquery-3.7.1.js" integrity="sha256-eKhayi8LEQwp4NKxN+CfCh+3qOVUtJn3QNZ0TciWLP4=" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<link rel="stylesheet" href="css/IndexProduct.css">
<%
    Cliente usuario = (Cliente) session.getAttribute("usuario");
%>
<meta charset="UTF-8">
<script>
    window.clienteId = "<%= usuario.getID_CLIENTE() %>";
    window.clienteNombre = "<%= usuario.getNOMBREREAL() %>";
    window.clienteUsuario = "<%= usuario.getUSUARIO() %>";
    window.clienteCorreo = "<%= usuario.getCORREO() %>";
    window.clienteTelefono = "<%= usuario.getNRO_CEL() %>";
</script>
<title>PureStyle</title>

</head>
<body>
<%
    request.setAttribute("PaginaActual", "IndexProducto");
%>
<jsp:include page="Header.jsp" />   
    
    <div class="principalimagem">
<h1>Pure Style</h1>
</div>

<div class="contendor-categospe">
    <div class="contendor-dropdown">
        <div class="seleccionar">
            <span class="seleccionado">${empty param.catego ? 'Categorías' : param.catego}</span>
            <div class="caret"></div>
        </div>
        <ul class="menu">
          <li onclick="location.href='gestionproducto?menu=IndexProducto&accion=ListaPro'">Todos</li>
          <li onclick="location.href='gestionproducto?menu=IndexProducto&accion=ListaXcatego&catego=Cuidado De Barba'">Cuidado De Barba</li>
          <li onclick="location.href='gestionproducto?menu=IndexProducto&accion=ListaXcatego&catego=Perfume'">Perfume</li>
          <li onclick="location.href='gestionproducto?menu=IndexProducto&accion=ListaXcatego&catego=Afeitado'">Afeitado</li>
        </ul>
    </div>
</div>

    <section class="contenedor">
        <div class="contenedor-Items">
        <c:forEach var="datitos" items="${misdatitos}">
        <div class="item" data-id="${datitos.getID_PRODUCTO()}">
                <!-- <span class="idproducto">ID: ${datitos.getID_PRODUCTO()}</span> -->        
                <span class="titulo-item">${datitos.getNOMPRODUC()}</span>
                <img src="${datitos.getIMAGEN()}" class="img-item">
                <span class="precio-item">$${datitos.getPRECIO()}</span>
                <button class="boton-item" data-id="${datitos.getID_PRODUCTO()}">Agregar al Carrito</button>
            </div>
        </c:forEach>
        </div>

        <div class="carrito">
 
            <div class="header-carrito">
                <h2>Tu Carrito</h2>
            </div>
            <div class="carrito-items">
                <!--  
                <div class="carrito-item">
                    <img src="https://i.pinimg.com/564x/22/ec/3a/22ec3a50adf5f014e321b7128c93d209.jpg" width="80px">
                    <div class="carrito-item-detalles">
                        <span class="carrito-item-titulo">Box Engasse</span>
                        <div class="selector-cantidad">
                            <i class="fa-solid fa-minus restar-cantidad"></i>
                            <input type="text" value="1" class="carrito-item-cantidad" disabled>
                            <i class="fa-solid fa-plus sumar-cantidad"></i>
                        </div>
                        <span class="carrito-item-precio">$15.000</span>
                    </div>
                    <span class="btn-eliminar">
                        <i class="fa-solid fa-trash"></i>
                    </span>
                </div>
                <div class="carrito-item">
                    <img src="https://i.pinimg.com/474x/36/63/2a/36632a316da1d722f5f61012bb67a765.jpg" width="80px">
                    <div class="carrito-item-detalles">
                        <span class="carrito-item-titulo">Box Engasse</span>
                        <div class="selector-cantidad">
                            <i class="fa-solid fa-minus restar-cantidad"></i>
                            <input type="text" value="2" class="carrito-item-cantidad" disabled>
                            <i class="fa-solid fa-plus sumar-cantidad"></i>
                        </div>
                        <span class="carrito-item-precio">$15.000</span>
                    </div>
                    <span class="btn-eliminar">
                        <i class="fa-solid fa-trash"></i>
                    </span>
                </div>
                -->
            </div>
            <!--
            <div class="Pago">
                <h2>Seleccione Un Metodo De Pago</h2>
                <div class="tarjetas">
                    <img src="imagenes/mc.png" class="tarjeta">
                    <img src="imagenes/pp.png" class="tarjeta">
                    <img src="imagenes/vi.png" class="tarjeta">
                </div>
            </div> -->
            <div class="carrito-total">
                <div class="fila">
                    <strong>Tu Total</strong>
                    <span class="carrito-precio-total">
                        $0,00
                    </span>
                </div>
                <button class="btn-pagar">Pagar<i class="fa-solid fa-bag-shopping"></i></button>
            </div>
        </div>
    </section>
  
<script src="js/desplegarmenu.js"></script>
<script src="js/ListarXCategoria.js"></script>
<script src="js/carrito.js"></script>
<c:if test="${not empty sessionScope.titulo}">
  <script type="text/javascript">
  	$(document).ready(function(){   
          Swal.fire({
              position: "center",
              icon: "<%=request.getSession().getAttribute("icon")%>",
              title: "<%=request.getSession().getAttribute("titulo")%>",
              text:	"<%=request.getSession().getAttribute("mensaje")%>",
              showConfirmButton: true,
              timer: 3000
          });
      });
  </script>
  <% session.removeAttribute("titulo"); %>
  <% session.removeAttribute("mensaje"); %>
  <% session.removeAttribute("icon"); %>
</c:if>

<jsp:include page="Footer.jsp" /> 

</body>
</html>