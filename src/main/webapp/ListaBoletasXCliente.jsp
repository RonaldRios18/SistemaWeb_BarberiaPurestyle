<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
     pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<link rel="icon" href="imagenes/iconbarbe.png">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
<link href="https://cdn.datatables.net/1.13.4/css/dataTables.bootstrap5.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<link rel="stylesheet" href="css/ClienteList.css">

<meta charset="UTF-8">
<title>Mis Compras/Boletas</title>
<style>
:root {
    --primary-color: #2c3e50;
    --secondary-color: #3498db;
    --accent-color: #e74c3c;
    --light-color: #ecf0f1;
    --dark-color: #2c3e50;
    --success-color: #27ae60;
    --warning-color: #f39c12;
}

body {
    background-color: #f8f9fa;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    color: #333;
}

.header {
    background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
    padding: 2rem 0;
    margin-bottom: 2rem;
    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
}

.header h1 {
    color: white;
    font-weight: 700;
    text-shadow: 1px 1px 3px rgba(0,0,0,0.2);
}

.conte {
    background-color: white;
    border-radius: 10px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    padding: 2rem;
    margin: 0 auto;
    max-width: 95%;
}

.boleta-container {
    border: 1px solid #e0e0e0;
    margin-bottom: 30px;
    padding: 0;
    border-radius: 10px;
    background-color: #ffffff;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
    overflow: hidden;
}

.boleta-header {
    background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
    padding: 20px;
    color: white;
}

.boleta-header h3 {
    margin: 0 0 10px 0;
    font-size: 1.5em;
    font-weight: 600;
}

.boleta-header p {
    margin: 5px 0;
    font-size: 0.95em;
    opacity: 0.9;
}

.boleta-header .total {
    font-size: 1.2em;
    font-weight: bold;
    margin-top: 10px;
    color: white;
}

.boleta-body {
    padding: 0;
}

.table {
    margin-bottom: 0;
}

.table thead th {
    background-color: #f8f9fa;
    color: var(--primary-color);
    font-weight: 600;
    text-transform: uppercase;
    font-size: 0.85rem;
    padding: 12px 15px;
    border-bottom: 2px solid #e0e0e0;
}

.table tbody td {
    padding: 12px 15px;
    vertical-align: middle;
    border-bottom: 1px solid #f0f0f0;
}

.table tbody tr:last-child td {
    border-bottom: none;
}

.table tbody tr:hover {
    background-color: rgba(52, 152, 219, 0.05);
}

.sub-menu-link {
    display: inline-flex;
    align-items: center;
    background-color: var(--secondary-color);
    color: white;
    padding: 12px 25px;
    border-radius: 8px;
    text-decoration: none;
    font-size: 1.1em;
    font-weight: bold;
    text-transform: uppercase;
    letter-spacing: 1px;
    transition: all 0.3s ease;
    box-shadow: 0 4px 8px rgba(0,0,0,0.1);
    margin: 20px auto;
    border: none;
}

.sub-menu-link:hover {
    background-color: #2980b9;
    transform: translateY(-2px);
    box-shadow: 0 6px 12px rgba(0,0,0,0.15);
}

.sub-menu-link i {
    margin-right: 10px;
}

.no-records {
    text-align: center;
    color: #888;
    padding: 40px;
    font-size: 1.1em;
    background-color: #fff;
    border-radius: 8px;
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
}

.count-badge {
    background-color: var(--secondary-color);
    color: white;
    padding: 5px 15px;
    border-radius: 20px;
    font-size: 0.9em;
    font-weight: bold;
    display: inline-block;
    margin-bottom: 20px;
}

@media (max-width: 768px) {
    .conte {
        padding: 1rem;
    }
    
    .header h1 {
        font-size: 1.8rem;
    }
    
    .sub-menu-link {
        padding: 10px 20px;
        font-size: 1em;
    }
    
    .table thead {
        display: none;
    }
    
    .table tbody tr {
        display: block;
        margin-bottom: 15px;
        border: 1px solid #e0e0e0;
        border-radius: 8px;
    }
    
    .table tbody td {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 10px;
        border-bottom: 1px solid #e0e0e0;
    }
    
    .table tbody td:before {
        content: attr(data-label);
        font-weight: bold;
        margin-right: 10px;
        color: var(--primary-color);
    }
}
</style>
</head>
<body>
<div class="header">
    <div class="container">
        <h1>Sus Compras Generadas</h1>
    </div>
</div>

<div class="container">
    <div class="text-center">
        <a href="Index.jsp" class="sub-menu-link">
            <i class="fas fa-arrow-left"></i>
            <p>VOLVER AL MENU</p>
        </a>
    </div>
    
<div class="text-center">
    <span class="count-badge">
        <i class="fas fa-receipt"></i> Número total de boletas: 
        <c:set var="boletasUnicas" value="${0}" />
        <c:set var="currentBoletaId" value="${'-1'}" />
        <c:forEach var="detalle" items="${listaBoletasConDetalle}">
            <c:if test="${detalle.ID_BOLETA ne currentBoletaId}">
                <c:set var="boletasUnicas" value="${boletasUnicas + 1}" />
                <c:set var="currentBoletaId" value="${detalle.ID_BOLETA}" />
            </c:if>
        </c:forEach>
        ${boletasUnicas}
    </span>
</div>

        <c:choose>
            <c:when test="${not empty listaBoletasConDetalle}">
                <c:set var="currentBoletaId" value="-1" />

                <c:forEach var="detalle" items="${listaBoletasConDetalle}">
                    <c:if test="${detalle.ID_BOLETA != currentBoletaId}">
                        <c:if test="${currentBoletaId != -1}">
                                </tbody>
                            </table>
                        </div>
                        </div>
                        </c:if>

                        <div class="boleta-container">
                            <div class="boleta-header">
                                <h3>Boleta # ${detalle.ID_BOLETA}</h3>
                                <p><i class="far fa-calendar-alt"></i> Fecha de Emisión: ${detalle.FECHA_EMISION}</p>
                                <p><i class="fas fa-user"></i> Cliente: ${detalle.NOMBREREAL}</p>
                                <p class="total"><i class="fas fa-tag"></i> Total Boleta: S/ ${detalle.TOTAL}</p>
                            </div>
                            <div class="boleta-body">
                                <table class="table">
                                    <thead>
                                        <tr>
                                            <th>ID Detalle</th>
                                            <th>Producto</th>
                                            <th>Cantidad</th>
                                            <th>Precio Unitario</th>
                                            <th>Subtotal</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:set var="currentBoletaId" value="${detalle.ID_BOLETA}" />
                    </c:if>
                                        <tr>
                                            <td data-label="ID Detalle">${detalle.ID_DETALLE}</td>
                                            <td data-label="Producto">${detalle.NOMPRODUC}</td>
                                            <td data-label="Cantidad">${detalle.CANTIDAD}</td>
                                            <td data-label="Precio Unitario">S/ ${detalle.PRECIO_UNITARIO}</td>
                                            <td data-label="Subtotal">S/ ${detalle.SUBTOTAL}</td>
                                        </tr>
                </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
            </c:when>
            <c:otherwise>
                <div class="no-records">
                    <i class="far fa-folder-open fa-3x mb-3" style="color: #ccc;"></i>
                    <p>No se encontraron compras/boletas para el cliente especificado.</p>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<script src="https://code.jquery.com/jquery-3.5.1.js"></script>
<script
    src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"
    integrity="sha384-kenU1KFdBIe4zVF0s0G1M5b4hcpxyD9F7jL+jjXkk+Q2h455rYXK/7HAuoJl+0I4"
    crossorigin="anonymous"></script>
<script src="https://cdn.datatables.net/1.13.4/js/jquery.dataTables.min.js"></script>
<script src="https://cdn.datatables.net/1.13.4/js/dataTables.bootstrap5.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-validator/0.4.0/js/bootstrapValidator.js"></script>
<script>
$(document).ready(function () {
    // Hacer la tabla responsive en móviles
    function setupMobileTables() {
        if ($(window).width() < 768) {
            $('.table thead').hide();
            $('.table tbody td').each(function() {
                var cellIndex = $(this).index();
                var headerText = $('.table thead th').eq(cellIndex).text();
                $(this).attr('data-label', headerText);
            });
        } else {
            $('.table thead').show();
            $('.table tbody td').removeAttr('data-label');
        }
    }
    
    // Ejecutar al cargar y al redimensionar
    setupMobileTables();
    $(window).resize(setupMobileTables);
});
</script>
<script src="js/desplegarmenu.js"></script>
</body>
</html>