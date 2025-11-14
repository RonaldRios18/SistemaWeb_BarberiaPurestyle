

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>    
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Pure Style - Nuestras Sucursales</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" integrity="sha512-iecdLmaskl7CVkqkXNQ/ZH/XLlvWZOJyj7Yy7tcenmpD1ypASozpmT/E0iPtmFIB46ZmdtAc9eNBvH0H/ZpiBw==" crossorigin="anonymous" referrerpolicy="no-referrer" />
    <link rel="stylesheet" href="css/style.css">
    
    <link rel="icon" href="imagenes/iconbarbe.png">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css" integrity="sha512-Kc323vGBEqzTmouAECnVceyQqyqdsSiqLQISBL29aUW4U/M7pSPA/gEUZQqv1cwx4OnYxTxve5UMg5GT6L4JJg==" crossorigin="anonymous" referrerpolicy="no-referrer" />

    <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf-autotable/3.5.23/jspdf.plugin.autotable.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://code.jquery.com/jquery-3.7.1.js" integrity="sha256-eKhayi8LEQwp4NKxN+CfCh+3qOVUtJn3QNZ0TciWLP4=" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <link rel="stylesheet" href="css/IndexProduct.css">
    
    <style>
        /* Estilos generales del body para asegurar consistencia */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; /* Fuente más moderna y legible */
            margin: 0;
            padding: 0;
            background-color: #F8F4E6; /* Fondo más suave y moderno */
            color: #333;
            line-height: 1.6;
        }

        /* --- SECCIÓN PRINCIPAL DE UBICACIONES --- */
        .locations-main-content {
            max-width: 1200px;
            margin: 60px auto; /* Más margen para separación */
            padding: 0 25px; /* Más padding para los lados */
            text-align: center;
        }

        .section-title {
            font-size: 2.8em; /* Título más grande */
            color: #2c3e50; /* Color azul oscuro/gris */
            margin-bottom: 50px; /* Más espacio debajo del título */
            font-weight: 700; /* Negrita para el título */
            text-shadow: 1px 1px 2px rgba(0,0,0,0.05); /* Ligera sombra de texto */
        }

        .sucursales-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr)); /* Min-width ajustado para mejor flexibilidad */
            gap: 25px; /* Espacio entre las tarjetas */
            justify-content: center;
            align-items: stretch; /* Asegura que las tarjetas tengan la misma altura */
        }

        .sucursal-item {
            background-color: #ffffff; /* Fondo blanco puro */
            border: none; /* Quitamos el borde para un look más limpio */
            border-radius: 12px; /* Esquinas más redondeadas */
            padding: 25px; /* Más padding interno */
            box-shadow: 0 8px 16px rgba(0,0,0,0.1); /* Sombra más pronunciada pero suave */
            transition: all 0.3s ease-in-out; /* Transición para todos los cambios */
            display: flex;
            flex-direction: column;
            justify-content: space-between; /* Espacia el contenido */
            align-items: center; /* Centra el contenido horizontalmente */
        }

        .sucursal-item:hover {
            transform: translateY(-8px) scale(1.02); /* Efecto de elevación y ligero aumento de tamaño */
            box-shadow: 0 12px 24px rgba(0,0,0,0.15); /* Sombra más fuerte al pasar el mouse */
        }

        .sucursal-item img {
            max-width: 100%;
            height: 220px; /* Altura de imagen ligeramente mayor */
            object-fit: cover;
            border-radius: 8px; /* Esquinas de la imagen más redondeadas */
            margin-bottom: 20px; /* Más espacio debajo de la imagen */
            border: 1px solid #eee; /* Borde sutil para la imagen */
        }

        .sucursal-item h3 {
            font-size: 1.6em; /* Título de sucursal más grande */
            color: #34495e; /* Color más oscuro para los títulos de sucursal */
            margin-bottom: 8px; /* Espacio debajo del título */
            font-weight: 600;
        }

        .sucursal-item p {
            font-size: 1.05em; /* Texto de dirección ligeramente más grande */
            color: #7f8c8d; /* Color de texto más suave */
            margin-bottom: 25px; /* Más espacio debajo de la dirección antes del botón */
            flex-grow: 1; /* Permite que el párrafo ocupe el espacio disponible */
        }

        .sucursal-item .map-link {
            display: inline-block;
            background-color: #3498db; /* Azul más vibrante */
            color: white;
            padding: 12px 25px; /* Más padding para el botón */
            border-radius: 6px; /* Bordes más suaves del botón */
            font-weight: 500; /* Texto del botón ligeramente más grueso */
            transition: background-color 0.3s ease, transform 0.2s ease;
            text-transform: uppercase; /* Texto en mayúsculas */
            letter-spacing: 0.5px; /* Espaciado entre letras */
            text-decoration: none;
        }

        .sucursal-item .map-link:hover {
            background-color: #2980b9; /* Azul más oscuro al pasar el mouse */
            transform: translateY(-2px); /* Ligero efecto de elevación en el botón */
        }

        /* --- Media Queries (para Responsividad) --- */
        @media (max-width: 992px) {
            .sucursales-grid {
                grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
                gap: 20px;
            }
            .section-title {
                font-size: 2.2em;
            }
        }

        @media (max-width: 768px) {
            .locations-main-content {
                margin: 40px auto;
                padding: 0 15px;
            }
            .section-title {
                font-size: 2em;
                margin-bottom: 30px;
            }
            .sucursales-grid {
                grid-template-columns: 1fr;
                gap: 20px;
            }
            .sucursal-item {
                padding: 20px;
            }
            .sucursal-item img {
                height: 180px;
            }
            .sucursal-item h3 {
                font-size: 1.3em;
            }
            .sucursal-item p {
                font-size: 0.95em;
            }
            .sucursal-item .map-link {
                padding: 10px 20px;
                font-size: 0.95em;
            }
        }

        @media (max-width: 480px) {
            .section-title {
                font-size: 1.8em;
            }
            .sucursal-item {
                padding: 15px;
            }
            .sucursal-item img {
                height: 160px;
            }
        }
    </style>
</head>
<body>
<%
    request.setAttribute("PaginaActual", "Ubicacion");
%>
    <jsp:include page="Header.jsp" />    
    
    <br>
    <main class="locations-main-content">
        <h1 class="section-title">Nuestras Sucursales</h1>
        <section class="sucursales-section">
            <%-- El contenedor de la cuadrícula debe estar FUERA del bucle para que aplique los estilos a todos los elementos --%>
            <div class="sucursales-grid">
                <c:forEach var="s" items="${listadsedes}"> <%-- Corregido: asumimos que la variable es 'listasedes' como en los ejemplos anteriores --%>
                    <div class="sucursal-item"> <%-- Cada iteración del bucle crea un nuevo item individual de la cuadrícula --%>
                        <img src="${s.getIMG_SEDE()}" alt="${s.getNOM_SEDE()}"> <%-- Usar directamente la propiedad para EL --%>
                        <h3>${s.getNOM_SEDE()}</h3>
                        <p>${s.getDireccion()}</p>
                        <a href="${s.getUrl_Ubicacion()}" target="_blank" class="map-link">Ver en el mapa</a> <%-- Usar directamente la propiedad para EL --%>
                    </div>
                </c:forEach>
            </div>
            <%-- Asegúrate de que no haya otros bloques de HTML con sucursales hardcodeadas aquí, para evitar duplicación y desorden --%>
        </section>
    </main>

    <script src="js/desplegarmenu.js"></script>
    
<jsp:include page="Footer.jsp" />    
    
</body>
</html>