<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <link rel="icon" href="imagenes/iconbarbe.png">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.datatables.net/1.13.4/css/dataTables.bootstrap5.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <title>Lista De Clientes</title>
    <style>
        :root {
            --primary-color: #2c3e50;  /* Azul oscuro de productos */
            --secondary-color: #34495e; /* Azul medio de productos */
            --accent-color: #3498db;   /* Azul claro de productos */
            --light-color: #ecf0f1;
            --danger-color: #e74c3c;
            --warning-color: #f39c12;
        }
        
        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        .conte {
            padding: 2rem;
            max-width: 1200px;
            margin: 0 auto;
        }
        
        .table-header {
            background-color: var(--primary-color); /* Azul oscuro */
            color: white;
            border-radius: 10px 10px 0 0;
            padding: 1rem;
            margin-bottom: 0;
        }
        
        .table-container {
            background-color: white;
            border-radius: 10px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
            overflow: hidden;
        }
        
        #tablacliente {
            margin-bottom: 0;
            border-collapse: separate;
            border-spacing: 0;
        }
        
        #tablacliente thead th {
            background-color: var(--secondary-color); /* Azul medio */
            color: white;
            border: none;
            font-weight: 600;
            padding: 12px 15px;
        }
        
        #tablacliente tbody tr {
            transition: all 0.2s ease;
        }
        
        #tablacliente tbody tr:hover {
            background-color: rgba(52, 152, 219, 0.05); /* Azul claro con transparencia */
        }
        
        #tablacliente tbody td {
            padding: 12px 15px;
            border-top: 1px solid #f0f0f0;
        }
        
        .user-avatar {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            object-fit: cover;
            border: 2px solid var(--accent-color); /* Azul claro */
        }
        
        .badge-id {
            background-color: var(--primary-color); /* Azul oscuro */
            color: white;
            font-weight: 500;
            padding: 5px 10px;
            border-radius: 20px;
        }
        
        .action-btns .btn {
            padding: 0.3rem 0.6rem;
            font-size: 0.85rem;
            margin: 0 2px;
        }
        
        .pagination .page-item.active .page-link {
            background-color: var(--primary-color); /* Azul oscuro */
            border-color: var(--primary-color);
        }
        
        .pagination .page-link {
            color: var(--primary-color); /* Azul oscuro */
        }
        
        /* Mantenemos todos los demás estilos igual */
        .dataTables_wrapper .dataTables_info, 
        .dataTables_wrapper .dataTables_filter input {
            color: var(--dark-color);
        }
        
        .dataTables_filter input {
            border: 1px solid #ddd !important;
            border-radius: 5px !important;
            padding: 5px 10px !important;
        }
    </style>
</head>
<body>
    <!-- Todo el contenido HTML se mantiene EXACTAMENTE igual -->
    <div class="conte">
        <div class="table-container">
            <h3 class="table-header">
                <i class="fas fa-users me-2"></i>Listado de Clientes Registrados
            </h3>
            <table id="tablacliente" class="table align-middle">
                <thead>
                    <tr>
                        <th><i class="fas fa-hashtag"></i> ID</th>
                        <th><i class="fas fa-image"></i> Foto</th>
                        <th><i class="fas fa-user"></i> Nombre</th>
                        <th><i class="fas fa-at"></i> Usuario</th>
                        <th><i class="fas fa-envelope"></i> Correo</th>
                        <th><i class="fas fa-phone"></i> Teléfono</th>
                        <th><i class="fas fa-calendar-day"></i> Registro</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="misdatitos" items="${datoscliente}">
                        <tr>
                            <td>
                                <span class="badge badge-id">${misdatitos.getID_CLIENTE()}</span>
                            </td>
                            <td>
                                <img class="user-avatar" src="${misdatitos.getIMAGENCLI()}" 
                                     onerror="this.src='imagenes/default-avatar.png'">
                            </td>
                            <td>${misdatitos.getNOMBREREAL()}</td>
                            <td>${misdatitos.getUSUARIO()}</td>
                            <td>${misdatitos.getCORREO()}</td>
                            <td>${misdatitos.getNRO_CEL()}</td>
                            <td>${misdatitos.getFECHA_REGISTRO()}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>

    <!-- Scripts se mantienen igual -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.datatables.net/1.13.4/js/jquery.dataTables.min.js"></script>
    <script src="https://cdn.datatables.net/1.13.4/js/dataTables.bootstrap5.min.js"></script>
    <script>
    $(document).ready(function () {
        $('#tablacliente').DataTable({
            "lengthMenu": [[5, 10, 15], [5, 10, 15]],
            "language": {
                "lengthMenu": "Mostrar _MENU_ registros por página",
                "search": "<i class='fas fa-search'></i> Buscar:",
                "info": "Mostrando _START_ a _END_ de _TOTAL_ registros",
                "infoEmpty": "No hay registros disponibles",
                "infoFiltered": "(filtrado de _MAX_ registros totales)",
                "paginate": {
                    "first": "<i class='fas fa-angle-double-left'></i>",
                    "last": "<i class='fas fa-angle-double-right'></i>",
                    "next": "<i class='fas fa-angle-right'></i>",
                    "previous": "<i class='fas fa-angle-left'></i>"
                },
                "zeroRecords": "No se encontraron resultados",
                "emptyTable": "No hay datos en la tabla"
            },
            "dom": '<"top"lf>rt<"bottom"ip><"clear">',
            "initComplete": function() {
                $('.dataTables_filter input').addClass('form-control');
                $('.dataTables_length select').addClass('form-select');
            }
        });
    });
    </script>
</body>
</html>