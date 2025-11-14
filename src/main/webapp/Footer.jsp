<!DOCTYPE html>
<html>
<head>
    <style>
        body {
            font-family: 'Arial', sans-serif;
            margin: 0;
            padding: 0;
            color: #333;
        }
        
        /* Estilos para el footer */
        .footer {
            background-color: #1a1a1a;
            color: #ffffff;
            padding: 40px 0;
            font-size: 14px;
        }
        
        .footer-container {
            max-width: 1200px;
            margin: 0 auto;
            display: flex;
            flex-wrap: wrap;
            justify-content: space-between;
            padding: 0 20px;
        }
        
        .footer-section {
            width: 23%;
            min-width: 200px;
            margin-bottom: 30px;
        }
        
        .footer-title {
            color: #ffffff;
            font-size: 18px;
            margin-bottom: 20px;
            position: relative;
            padding-bottom: 10px;
        }
        
        .footer-title:after {
            content: '';
            position: absolute;
            left: 0;
            bottom: 0;
            width: 50px;
            height: 2px;
            background-color: #d4af37; /* Color dorado para elegancia */
        }
        
        .footer-links {
            list-style: none;
            padding: 0;
        }
        
        .footer-links li {
            margin-bottom: 10px;
        }
        
        .footer-links a {
            color: #b3b3b3;
            text-decoration: none;
            transition: color 0.3s;
        }
        
        .footer-links a:hover {
            color: #d4af37;
        }
        
        .contact-info p {
            margin-bottom: 15px;
            line-height: 1.6;
            color: #b3b3b3;
        }
        
        .contact-info i {
            margin-right: 10px;
            color: #d4af37;
        }
        
        .footer-bottom {
            background-color: #0d0d0d;
            padding: 20px 0;
            text-align: center;
        }
        
        .footer-bottom p {
            margin: 0;
            color: #b3b3b3;
            font-size: 13px;
        }
        
        .social-icons {
            display: flex;
            margin-top: 20px;
        }
        
        .social-icons a {
            display: inline-block;
            width: 35px;
            height: 35px;
            background-color: #333;
            color: #fff;
            border-radius: 50%;
            text-align: center;
            line-height: 35px;
            margin-right: 10px;
            transition: all 0.3s;
        }
        
        .social-icons a:hover {
            background-color: #d4af37;
            transform: translateY(-3px);
        }
        
        @media (max-width: 768px) {
            .footer-section {
                width: 48%;
            }
        }
        
        @media (max-width: 480px) {
            .footer-section {
                width: 100%;
            }
        }
    </style>
    <!-- Iconos de Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
</head>
<body>

    <footer class="footer">
        <div class="footer-container">
            <div class="footer-section">
                <h3 class="footer-title">Open Style</h3>
                <p style="color: #b3b3b3;">Tu destino premium para productos de barberos y cuidado personal masculinos.</p>
                <div class="social-icons">
                    <a href="#"><i class="fab fa-facebook-f"></i></a>
                    <a href="#"><i class="fab fa-instagram"></i></a>
                    <a href="#"><i class="fab fa-twitter"></i></a>
                    <a href="#"><i class="fab fa-whatsapp"></i></a>
                </div>
            </div>
            
            <div class="footer-section">
                <h3 class="footer-title">Menú</h3>
                <ul class="footer-links">
                    <li><a href="#">Productos</a></li>
                    <li><a href="#">Sobre Nosotros</a></li>
                    <li><a href="#">Contacto</a></li>
                    <li><a href="#">Términos y Condiciones</a></li>
                </ul>
            </div>
            
            <div class="footer-section">
                <h3 class="footer-title">Horario</h3>
                <div class="contact-info">
                    <p><i class="far fa-clock"></i> Lunes - Viernes: 9am - 7pm</p>
                    <p><i class="far fa-clock"></i> Sábado: 10am - 5pm</p>
                    <p><i class="far fa-clock"></i> Domingo: Cerrado</p>
                </div>
            </div>
            
            <div class="footer-section">
                <h3 class="footer-title">Contacto</h3>
                <div class="contact-info">
                    <p><i class="fas fa-map-marker-alt"></i> Av. Barberos 123, Lima, Perú</p>
                    <p><i class="fas fa-phone-alt"></i> 987 654 321</p>
                    <p><i class="far fa-envelope"></i> info@openstyle.com</p>
                </div>
            </div>
        </div>
        
        <div class="footer-bottom">
            <p>© 2023 Open Style. Todos los derechos reservados.</p>
        </div>
    </footer>

</body>
</html>