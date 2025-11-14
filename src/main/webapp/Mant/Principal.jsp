<!doctype html>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<html lang="es">
  <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <title>Inicio</title>
    <c:if test="${empty sessionScope.admin}">
        <jsp:forward page="/LoginGestion.jsp"/>
    </c:if>
    
    <style>
      :root {
        --primary-color: #2c3e50;
        --secondary-color: #34495e;
        --accent-color: #3498db;
        --light-bg: #f8f9fa;
      }
      
      body {
        background-color: var(--light-bg);
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      }
      
      .navbar {
        background-color: var(--primary-color) !important;
      }
      
      .dropdown-menu {
        border: none;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
      }
      
      .dropdown-item:active {
        background-color: var(--accent-color);
      }
      
      .container.mt-5 {
        margin-top: 2rem !important;
      }
      
      h1.text-center {
        color: var(--primary-color);
        font-weight: 600;
        margin-bottom: 2rem;
      }
      
      .img-fluid {
        max-height: 150px;
        transition: transform 0.3s ease;
      }
      
      .img-fluid:hover {
        transform: scale(1.05);
      }
      
      .btn-outline-primary {
        color: var(--primary-color);
        border-color: var(--primary-color);
      }
      
      .btn-outline-primary:hover {
        background-color: var(--primary-color);
        color: white;
      }
      
      .iframe-container {
        background-color: white;
        border-radius: 8px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        margin: 2rem auto;
        padding: 0;
        overflow: hidden;
        height: 550px;
      }
      
      .iframe-container iframe {
        border: none;
        width: 100%;
        height: 100%;
      }
    </style>
  </head>
  <body>

    <!-- Barra de navegación (conservando estructura original) -->
    <nav class="navbar navbar-expand-lg navbar-dark">
      <div class="container-fluid">
        <ul class="navbar-nav">
          <li class="nav-item">
            <a style="margin-left: 10px; border: none;" class="btn btn-outline-light" aria-current="page" href="#">Inicio</a>
          </li>
          <li class="nav-item">
            <a style="margin-left: 10px; border: none;" class="btn btn-outline-light" aria-current="page" href="gestioncita?menu=Reserva&accion=ListaReserva">Lista Reservas</a>
          </li>
        </ul>

        <!-- Dropdown usuario -->
        <div class="dropdown ms-auto">
          <button style="border: none" class="btn btn-outline-light dropdown-toggle" type="button" data-bs-toggle="dropdown" aria-expanded="false">
            <i class="fas fa-user-circle me-1"></i> ${admin.getNombre_admin()}
          </button>
          <div class="dropdown-menu text-center">
            <a class="dropdown-item" href="#">    
              <img src="imagenes/user2.png" alt="Usuario" width="60" class="rounded-circle"/>
            </a>
            <a class="dropdown-item" href="#">${admin.getUsuario()}</a>
            <a class="dropdown-item" href="#">${admin.getTelefono_admin()}</a>
            <div class="dropdown-divider"></div>
            <form action="gestionadmin?menu=Acceder" method="post">
              <button name="accion" value="Salir" class="dropdown-item" type="submit">
                <i class="fas fa-sign-out-alt me-1"></i> Salir
              </button>
            </form>
          </div>
        </div>
      </div>
    </nav>

    <!-- Contenedor principal (estructura original) -->
    <div class="container mt-5 text-center">
      <h1 class="text-center mb-4">
        <i class="fas fa-tachometer-alt me-2"></i>Panel de Administración
      </h1>
      
      <div class="row justify-content-center mt-4">
        <!-- Sección Barberos -->
        <div class="col-12 col-md-4 text-center mb-4">
          <img src="imagenes/empleado.png" alt="Empleados" class="img-fluid mb-3">
          <h3>Barberos</h3>
          <a href="gestionbarbero?menu=Barbero&accion=ListaGestion" class="btn btn-outline-primary" target="myFrame">
            <i class="fas fa-users me-1"></i> Ver Barberos
          </a>
        </div>
        
        <!-- Sección Clientes -->
        <div class="col-12 col-md-4 text-center mb-4">
          <img src="imagenes/clientes.png" alt="Clientes" class="img-fluid mb-3">
          <h3>Clientes</h3>
          <a href="gestioncliente?menu=cliente&accion=Listar" class="btn btn-outline-primary" target="myFrame">
            <i class="fas fa-address-book me-1"></i> Ver Clientes
          </a>
        </div>
        
        <!-- Sección Productos -->
        <div class="col-12 col-md-4 text-center mb-4">
          <img src="imagenes/productoimgges.png" alt="Productos" class="img-fluid mb-3">
          <h3>Productos</h3>
          <a href="gestionproducto?menu=Producto&accion=Listarproducto" class="btn btn-outline-primary" target="myFrame">
            <i class="fas fa-store me-1"></i> Ver Productos
          </a>
        </div>
        
        
        
         <!-- Sección Productos -->
        <div class="col-12 col-md-4 text-center mb-4">
          <img src="https://tse2.mm.bing.net/th/id/OIP.VjHRzSK7QyYbmeEf1QmI_QHaFC?pid=Api&P=0&h=180" alt="Productos" class="img-fluid mb-3">
          <h3>Sedes</h3>
          <a href="gestionSede?menu=Sede&accion=ListaSedes" class="btn btn-outline-primary" target="myFrame">
            <i class="fas fa-store me-1"></i> Ver Sedes
          </a>
        </div>
        
      </div>
    </div>

    <!-- Iframe (estructura original) -->
    <div class="iframe-container m-4">
      <iframe name="myFrame"></iframe>
    </div>

    <!-- Scripts -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
      // Cargar una página por defecto al inicio (opcional)
      window.onload = function() {
        document.querySelector('iframe[name="myFrame"]').src = "gestionbarbero?menu=Barbero&accion=ListaGestion";
      };
    </script>
  </body>
</html>