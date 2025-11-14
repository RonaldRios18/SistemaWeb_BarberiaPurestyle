<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="model.Cliente" %>
<!DOCTYPE html>
<html>
<head>
<link rel="icon" href="imagenes/iconbarbe.png">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
<link href="https://cdn.datatables.net/1.13.4/css/dataTables.bootstrap5.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<link rel="stylesheet" href="css/ClienteList.css">

<meta charset="UTF-8">
<title>Lista De Reservas</title>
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

.sub-menu-link {
    display: inline-block;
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

.sub-menu-link p {
    margin: 0;
    padding: 0;
}

.conte {
    background-color: white;
    border-radius: 10px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    padding: 2rem;
    margin: 0 auto;
    max-width: 95%;
}

.table-container {
    overflow-x: auto;
}

#tablacliente {
    width: 100% !important;
}

#tablacliente thead th {
    background-color: var(--primary-color);
    color: white;
    font-weight: 600;
    text-transform: uppercase;
    font-size: 0.9rem;
    padding: 1rem;
}

#tablacliente tbody tr {
    transition: all 0.2s ease;
}

#tablacliente tbody tr:hover {
    background-color: rgba(52, 152, 219, 0.1);
}

#tablacliente tbody td {
    padding: 0.75rem 1rem;
    border-bottom: 1px solid #eee;
    vertical-align: middle;
}

/* Estilos para los estados */
.status-completed {
    color: var(--success-color);
    font-weight: bold;
}

.status-pending {
    color: var(--warning-color);
    font-weight: bold;
}

.status-cancelled {
    color: var(--accent-color);
    font-weight: bold;
}

/* Paginación y filtros de DataTables */
.dataTables_wrapper .dataTables_paginate .paginate_button {
    border-radius: 4px !important;
    margin: 0 2px;
    transition: all 0.3s ease;
}

.dataTables_wrapper .dataTables_paginate .paginate_button.current,
.dataTables_wrapper .dataTables_paginate .paginate_button.current:hover {
    background: var(--secondary-color) !important;
    color: white !important;
    border: 1px solid var(--secondary-color) !important;
}

.dataTables_wrapper .dataTables_paginate .paginate_button:hover {
    background: #e0e0e0 !important;
    border: 1px solid #ccc !important;
}

.dataTables_wrapper .dataTables_filter input {
    border-radius: 4px;
    border: 1px solid #ddd;
    padding: 5px 10px;
    margin-left: 10px;
}

.dataTables_wrapper .dataTables_length select {
    border-radius: 4px;
    border: 1px solid #ddd;
    padding: 5px;
}

/* Responsive */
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
}
</style>
</head>

<body>
<div class="header">
    <div class="container">
        <h1>Sus Reservas Generadas</h1>
    </div>
</div>

<div class="container text-center">
    <a href="Index.jsp" class="sub-menu-link">
        <p><i class="fas fa-arrow-left me-2"></i>VOLVER AL MENU</p>
    </a> 
</div>

<div class="container my-4">
    <div class="conte">
        <div class="table-container">
            <table id="tablacliente" class="table table-hover">
                <thead>
                    <tr>
                        <th>ID CITA</th>
                        <th>FECHA</th>
                        <th>ESTADO</th>
                        <th>SERVICIO</th>
                        <th>BARBERO</th>
                        <th>SEDE</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="r" items="${listaReservas}">
                        <tr>
                            <td>${r.ID_CITA}</td>
                            <td>${r.FECHA_HORA}</td>
                            <td class="status-${r.ESTADO_CITA.toLowerCase()}">${r.ESTADO_CITA}</td>
                            <td>${r.NOM_SERVICIO}</td>
                            <td>${r.NOMB_BARB}</td>
                            <td>${r.NOM_SEDE}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>

<!-- libreria JS general -->
<script src="https://code.jquery.com/jquery-3.5.1.js"></script>
<!-- libreria JS de bootstrap -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"
    integrity="sha384-kenU1KFdBIe4zVF0s0G1M5b4hcpxyD9F7jL+jjXkk+Q2h455rYXK/7HAuoJl+0I4"
    crossorigin="anonymous"></script>
<!-- librerias de la tabla "datatable" -->    
<script src="https://cdn.datatables.net/1.13.4/js/jquery.dataTables.min.js"></script>
<script src="https://cdn.datatables.net/1.13.4/js/dataTables.bootstrap5.min.js"></script>    
<!-- libreria para validar -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-validator/0.4.0/js/bootstrapValidator.js"></script>
<!-- bloque script -->
<script>
$(document).ready(function () {
    $('#tablacliente').DataTable({
        "lengthMenu": [ [5, 10, 15], [5, 10, 15] ],
        "language": {
            "lengthMenu": "Mostrar _MENU_ registros por página",
            "search": "Buscar:",
            "info": "Mostrando _START_ a _END_ de _TOTAL_ registros",
            "infoEmpty": "No hay registros disponibles",
            "infoFiltered": "(filtrado de _MAX_ registros totales)",
            "paginate": {
                "first": "Primero",
                "last": "Último",
                "next": "Siguiente",
                "previous": "Anterior"
            },
            "zeroRecords": "No se encontraron resultados",
            "emptyTable": "No hay datos en la tabla"
        }
    });
    
    // Aplicar clases de estado dinámicamente
    $('#tablacliente tbody tr').each(function() {
        var estado = $(this).find('td:nth-child(3)').text().trim().toLowerCase();
        $(this).find('td:nth-child(3)').addClass('status-' + estado);
    });
});
</script>
<script src="js/desplegarmenu.js"></script>    

</body>
</html>