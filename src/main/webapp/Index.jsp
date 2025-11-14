<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="model.Cliente" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link rel="icon" href="imagenes/iconbarbe.png">

<style type="text/css">
/* ------------------ GENERAL ------------------ */
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

body {
  font-family: 'Oswald', sans-serif;
  background-color: #1a1a1a;
  color: #fff;
  line-height: 1.6;
}

.container {
  width: 90%;
  max-width: 1200px;
  margin: auto;
}

/* ------------------ NAVBAR ------------------ */
.navbar {
  background-color: #0e0e0e;
  padding: 1rem 0;
  position: fixed;
  width: 100%;
  top: 0;
  z-index: 1000;
}

.logo {
  color: #f1c40f;
  font-size: 1.8rem;
  font-weight: bold;
  display: inline-block;
}

/* ------------------ HERO ------------------ */
.hero {
  height: 100vh;
  position: relative;
  display: flex;
  align-items: center;
  justify-content: center;
  text-align: center;
  overflow: hidden;
  padding-top: 60px;
}

.hero img {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  object-fit: cover;
  opacity: 0.4;
  z-index: -1;
}

.hero-text {
  z-index: 2;
}

.hero-text h2 {
  font-size: 3rem;
  color: #fff;
  margin-bottom: 1rem;
}

.hero-text p {
  font-size: 1.2rem;
  margin-bottom: 1.5rem;
}

.btn {
  background: #f1c40f;
  color: #000;
  padding: 1rem 2rem;
  text-decoration: none;
  font-weight: bold;
  border-radius: 5px;
  transition: background 0.3s ease;
}

.btn:hover {
  background: #e1b70d;
}

/* ------------------ SECCIONES ------------------ */
section {
  padding: 80px 0;
  text-align: center;
}

h2 {
  color: #f1c40f;
  font-size: 2.5rem;
  margin-bottom: 1rem;
}

section p {
  max-width: 800px;
  margin: 0 auto;
  padding: 0 10px;
}

/* ------------------ SOBRE NOSOTROS ------------------ */
.sobre img {
  max-width: 300px;
  margin-bottom: 1rem;
  border-radius: 10px;
}

/* ------------------ BARBEROS ------------------ */
.barberos-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 30px;
  margin-top: 2rem;
}

.barbero img {
  width: 100%;
  border-radius: 10px;
}

.barbero h3 {
  margin-top: 10px;
  font-size: 1.3rem;
}

/* ------------------ PRECIOS ------------------ */
.servicios-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 20px;
  margin-top: 2rem;
}

.servicio {
  background-color: #2c2c2c;
  padding: 1.5rem;
  border-radius: 10px;
  border: 2px solid #f1c40f;
  font-weight: bold;
}

/* ------------------ GALERÍA ------------------ */
.galeria-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 20px;
  margin-top: 2rem;
}

.galeria-grid img {
  width: 100%;
  border-radius: 10px;
}

/* ------------------ RESERVA ------------------ */
.reserva form {
  max-width: 500px;
  margin: 0 auto;
  display: flex;
  flex-direction: column;
  gap: 20px;
  margin-top: 2rem;
}

.reserva input {
  padding: 1rem;
  border: none;
  border-radius: 8px;
  background-color: #333;
  color: #fff;
  font-size: 1rem;
}

.reserva input::placeholder {
  color: #ccc;
}

.reserva button {
  padding: 1rem;
  background-color: #f1c40f;
  border: none;
  border-radius: 8px;
  font-weight: bold;
  font-size: 1rem;
  cursor: pointer;
  transition: background-color 0.3s ease;
}

.reserva button:hover {
  background-color: #e1b70d;
}

/* ------------------ FOOTER / CONTACTO ------------------ */
.footer {
  background-color: #0e0e0e;
  padding: 3rem 0 1rem;
  color: #fff;
}

.footer-content {
  display: flex;
  flex-wrap: wrap;
  gap: 40px;
  justify-content: space-between;
}

.footer-info {
  flex: 1;
  min-width: 250px;
}

.footer-info h2 {
  margin-bottom: 1rem;
  color: #f1c40f;
}

.footer-info p {
  margin: 0.5rem 0;
}

.footer .mapa {
  flex: 1;
  min-width: 250px;
}

.footer .mapa iframe {
  width: 100%;
  border-radius: 10px;
}

.footer-bottom {
  text-align: center;
  margin-top: 2rem;
  border-top: 1px solid #333;
  padding-top: 1rem;
  font-size: 0.9rem;
  color: #aaa;
}

/* ------------------ RESPONSIVE ------------------ */
@media screen and (max-width: 768px) {
  nav ul {
    flex-direction: column;
    align-items: flex-start;
  }

  .footer-content {
    flex-direction: column;
    align-items: center;
  }

  .hero-text h2 {
    font-size: 2rem;
  }

  .hero-text p {
    font-size: 1rem;
  }
}

</style>



 <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.2.1/css/all.min.css" integrity="sha512-MV7K8+y+gLIBoVD59lQIYicR65iaqukzvf/nwasF0nqhPay5w/9lJmVM2hMDcnK1OnMGCdVK+iQrJ7lzPJQd1w==" crossorigin="anonymous" referrerpolicy="no-referrer" />
<title>Pure Style</title>

</head>
<body>
<%
    request.setAttribute("PaginaActual", "Index");
%>
<jsp:include page="Header.jsp" /> 

  <!-- Hero -->
  <section class="hero">
    <img src="imagenes/barberimg.jpg" alt="Imagen de barbería" />
    <div class="hero-text">
      <h2>Más que una barbería</h2>
      <p>Transformamos tu estilo con precisión y carácter.</p>
      <a href="gestioncita?menu=Cita&accion=ListarSede" class="btn">Reservar Ahora</a>
    </div>
  </section>

  <!-- Sobre Nosotros -->
  <section id="sobre" class="sobre">
    <div class="container">
      <img src="imagenes/imag.jpg" alt="Imagen sobre nosotros" />
      <h2>Sobre Nosotros</h2>
      <p>Pure Style es más que una línea de productos especializada para el cuidado masculino. Es un espacio exclusivo para todos los hombres que buscan sentirse ellos mismos, sin perder estilo y naturalidad. Desarrollamos productos especializados para ellos, que refuerzan su identidad y masculinidad.</p>
      <p>Si buscas experimentar y sentirte cómodo con tu estilo, te damos la bienvenida a este espacio construido solo para ti.</p>
    </div>
  </section>

  <!-- Barberos -->
  <section id="maestros" class="maestros">
    <div class="container">
      <h2>Nuestros Barberos</h2>
      <div class="barberos-grid">
        <div class="barbero">
          <img src="imagenes/barbero1.jpg" alt="Barbero Alex" />
          <h3>Jake Sánchez</h3>
          <p>Barbero Senior</p>
        </div>
        <div class="barbero">
          <img src="imagenes/barbero3.jpg" alt="Barbero Iván" />
          <h3>Andrew Gómez</h3>
          <p>Barbero Estilista</p>
        </div>
        <div class="barbero">
          <img src="imagenes/barbero2.jpg" alt="Barbero Javier" />
          <h3>Enrique León</h3>
          <p>Especialista en Barbas</p>
        </div>
      </div>
    </div>
  </section>


  <!-- Galería -->
  <section id="galeria" class="galeria">
    <div class="container">
      <h2>Galería</h2>
      <div class="galeria-grid">
        <img src="imagenes/1.jpg" alt="Galería 1" />
        <img src="imagenes/5.jpg" alt="Galería 2" />
        <img src="imagenes/3.jpg" alt="Galería 3" />
        <img src="imagenes/4.jpg" alt="Galería 4" />
      </div>
    </div>
  </section>


  <!-- Footer / Contacto -->
  <footer class="footer" id="contacto">
    <div class="container">
      <div class="footer-content">
        <div class="footer-info">
          <h2>Contacto</h2>
          <p><strong>Dirección:</strong> Calle Principal #123, Lima</p>
          <p><strong>Teléfono:</strong> +51 987 654 321</p>
          <p><strong>Horario:</strong> Lun - Sáb: 10:00 - 22:00</p>
          <p><strong>Email:</strong> contacto@purestyle.com</p>
        </div>
        <div class="mapa">
          <iframe 
            src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3901.4326547938235!2d-77.037852!3d-12.088078!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x9105c8d0f2e0dfe9%3A0xb8d2a11e0a657e03!2sLima%2C%20Per%C3%BA!5e0!3m2!1ses-419!2spe!4v1620422203764!5m2!1ses-419!2spe" 
            width="100%" height="250" style="border:0;" allowfullscreen="" loading="lazy">
          </iframe>
        </div>
      </div>
      <div class="footer-bottom">
        <p>&copy; 2025 Pure Style. Todos los derechos reservados.</p>
      </div>
    </div>
  </footer>
<script src="js/desplegarmenu.js"></script>         
</body>
</html>