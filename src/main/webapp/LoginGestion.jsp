
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ page isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<!-- Estilos del login -->
<link rel="stylesheet" href="css/login.css">

<!-- Libreria Bootstrap v3  -->
<link rel="stylesheet" href="css/bootstrapV3.css">

<!-- Librería Jquery v3.7.1-->
<script src="https://code.jquery.com/jquery-3.7.1.js" integrity="sha256-eKhayi8LEQwp4NKxN+CfCh+3qOVUtJn3QNZ0TciWLP4=" crossorigin="anonymous"></script>

<!-- Librería Bootstrap v5.3.3 -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>

<!-- Bootstrao-Select v1.14.0-beta3 -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-select@1.14.0-beta3/dist/css/bootstrap-select.min.css">

<!-- 
	Librería Bootstrap-select(v1.14.0-gamma1) NoOficial 
	Author: mattymatty76
-->
<script src="js/bootstrap-select(v1.14.0-gamma1).js"></script>

<!-- Librería SweetAlert2 -->
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<!-- Librería BootstrapValidator -->
<link rel="stylesheet" href="//cdnjs.cloudflare.com/ajax/libs/jquery.bootstrapvalidator/0.5.1/css/bootstrapValidator.min.css"/>
<script type="text/javascript" src="//cdnjs.cloudflare.com/ajax/libs/jquery.bootstrapvalidator/0.5.1/js/bootstrapValidator.min.js"></script>

<!-- Librería moment -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/moment.js/2.29.1/moment.min.js"></script>

<title>Pure Style</title>	
<link rel="icon" type="image/x-icon" href="img/logo-icon.ico">		
</head>
<body>

<section class="bg-primary bg-gradient text-white overflow-hidden w-auto p-3 min-vh-100 d-flex align-items-center">
  <div class="container px-4 px-md-5 text-center text-lg-start w-100">
    <div class="d-flex row gx-lg-5 align-items-center">
      <div class="col-lg-6 mb-5 mb-lg-0" style="z-index: 10">
        <h1 class="my-5 display-5 fw-bold ls-tight" style="color: hsl(218, 81%, 95%)">
          Gestion Pure Style<br/>
          <span style="color: hsl(30, 30%, 70%)">Bienvenidos</span>
        </h1>
        <p class="mb-4 opacity-70" style="color: hsl(218, 81%, 85%); text-align: justify">
          Ofrecemos los mejores Servicios
        </p>
      </div>
      
      <div class="col-lg-6 mb-5 mb-lg-0 position-relative">
        <div id="radius-shape-1" class="position	-absolute rounded-circle shadow-5-strong"></div>
        <div id="radius-shape-2" class="position-absolute shadow-5-strong"></div>

        <div class="card bg-glass">
          <div class="card-body px-4 py-5 px-md-5">
            <form id="frmUsuario" role="form" action="gestionadmin?menu=Acceder" method="post">
              <!-- 2 column grid layout with text inputs for the first and last names -->
         		<div style="text-align: center; margin-bottom: 30px">
         		<h1 style="margin-bottom: 20px;color: black">INICIAR SESIÓN</h1>
         		<svg xmlns="http://www.w3.org/2000/svg" width="100" height="100" fill="black" class="bi bi-person-circle" viewBox="0 0 16 16">
  					<path d="M11 6a3 3 0 1 1-6 0 3 3 0 0 1 6 0"/>
  					<path fill-rule="evenodd" d="M0 8a8 8 0 1 1 16 0A8 8 0 0 1 0 8m8-7a7 7 0 0 0-5.468 11.37C3.242 11.226 4.805 10 8 10s4.757 1.225 5.468 2.37A7 7 0 0 0 8 1"/>
				</svg>
         		</div>
	              <div data-mdb-input-init class="form-outline mb-4">
	                <label class="form-label" style="color: black;">Usuario</label>
	                <input type="text" class="form-control" id="txtUsuario" name="txtUsuario" placeholder="Ingrese el nombre de usuario"/>
	                
	              </div>
	              <div data-mdb-input-init class="form-outline mb-4">
	                <label class="form-label" style="color: black;">Contraseña</label>
	                <input type="password" class="form-control" id="txtPassword" name="txtPassword" placeholder="Ingrese contraseña"/>
	                
	              </div>

	             <div style="display: flex; flex-direction: column; align-items: center;">
	             <button type="submit" class="button_slide " style="margin-bottom:20px; color: blue;" name="accion" value="Login">
			     	Ingresar 
			     </button>
	             
			    
	             </div>
                          
		    </form>
		    
		   </div>
		   </div>
		   </div>
		</div>
	</div>
</section>
            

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
</body>
</html>






