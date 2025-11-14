<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false" %>    
<!DOCTYPE html>
<html>
<head>
<link rel="icon" href="imagenes/iconbarbe.png">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="css/Relo.css">
    <link rel="stylesheet" href="css/bootstrapValidator.css">
    <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
    <script src="https://code.jquery.com/jquery-3.7.1.js" integrity="sha256-eKhayi8LEQwp4NKxN+CfCh+3qOVUtJn3QNZ0TciWLP4=" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <title>Register/Login</title>
</head>
<body>
<section class="Contenedor">
        <span class="bg-animacion"></span>
        <span class="bg-animacion2"></span>

        <div class="form-caja login">
            <h2 class="animacioon" style="--i:0; --j:21;">Iniciar Sesion</h2>
            <form action="gestioncliente?menu=iniciarsesion" method="post">
                <div class="input-caja animacioon" style="--i:1; --j:22;">
                    <input type="text" required name="Loginname">
                    <label>Usuario</label>
                    <i class='bx bxs-user'></i>
                </div>
                <div class="input-caja animacioon" style="--i:2; --j:23;">
                    <input type="password" required name="Logincontrasena">
                    <label>Contraseña</label>
                    <i class='bx bxs-lock-alt' ></i>
                </div>
                <button type="submit" name="accion" value="login" class="btn animacioon" style="--i:3; --j:24">Login</button>
                <div class="loreg-link animacioon" style="--i:4; --j:25;">
                    <p>No Tiene Una Cuenta? <a href="#" class="register-link">Registrate Aqui!</a></p>
                </div>
            </form>
        </div>
        <div class="info-text login">
            <h2 class="animacioon" style="--i:0; --j:20;">¡BIENVENIDO DE NUEVO!</h2>
            <p  class="animacioon" style="--i:1; --j:21;">Nos alegra tenerte aquí otra vez. Explora nuestras novedades!</p>
        </div>
        <div class="form-caja register">
            <h2 class="animacioon" style="--i:17; --j:0;">Registrate!</h2>
            <form action="gestioncliente?menu=cliente" id="reform" method="post">
                <div class="input-caja animacioon" style="--i:18; --j:1;">
                    <input type="text" required name="nomreal">
                    <label>Nombre Completo</label>
                    <i class='bx bxs-user'></i>
                </div>
                <div class="input-caja animacioon" style="--i:19; --j:2;">
                    <input type="text" required name="usuario">
                    <label>Usuario</label>
                    <i class='bx bxs-user'></i>
                </div>
                <div class="input-caja animacioon" style="--i:20; --j:3;">
                    <input type="text" required name="email">
                    <label>Email</label>
                    <i class='bx bxs-envelope' ></i>
                </div>
                <div class="input-caja animacioon" style="--i:21; --j:4;">
                    <input type="text" required name="numerocell">
                    <label>Nro Telefono</label>
                    <i class='bx bxs-phone' ></i>
                </div>
                <div class="input-caja animacioon" style="--i:22; --j:5;">
                    <input type="password" required name="contrasena">
                    <label>Contraseña</label>
                    <i class='bx bxs-lock-alt' ></i>
                </div>
                <div class="input-caja animacioon" style="--i:23; --j:6;">
                    <input type="password" required name="confirmcontra">
                    <label>Confirmar Contraseña</label>
                    <i class='bx bxs-lock-alt' ></i>
                </div>
                <div class="input-caja animacioon" style="--i:24; --j:7;">
                    <input type="text" required name="imagen">
                    <label>Perfil Imagen URL</label>
                    <i class='bx bx-image-alt'></i>
                </div>
                <button type="submit" name="accion" value="Crear" class="btn animacioon" style="--i:25; --j:8;">Crear Cuenta!</button>
                <div class="loreg-link animacioon" style="--i:26; --j:9;">
                    <p>Ya tienes una cuenta? <a href="#" class="login-link">Inicia Sesion Aqui!</a></p>
                </div>
            </form>
        </div>
        <div class="info-text register">
            <h2 class="animacioon" style="--i:17; --j:0;">¡ÚNETE A NOSOTROS!</h2>
            <p class="animacioon" style="--i:18; --j:1;">Regístrate y descubre lo último en moda. Accede a ofertas exclusivas y disfruta de una experiencia única.</p>
        </div>
    </section>
<script src="js/Regilogi.js"></script>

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