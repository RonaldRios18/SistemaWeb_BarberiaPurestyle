<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.ReservarCita" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <link rel="icon" href="imagenes/iconbarbe.png">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.datatables.net/1.13.4/css/dataTables.bootstrap5.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <title>Lista De Reservas</title>
    <c:if test="${empty sessionScope.admin}">
        <jsp:forward page="/LoginGestion.jsp"/>
    </c:if>
    <style>
        :root {
            --primary-color: #2c3e50;
            --secondary-color: #34495e;
            --accent-color: #3498db;
            --light-color: #ecf0f1;
            --danger-color: #e74c3c;
            --warning-color: #f39c12;
        }
        
        body {
            background-color: #f5f5f5;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        .navbar {
            background-color: var(--primary-color) !important;
        }
        
        .dropdown-menu {
            min-width: 200px;
        }
        
        .dropdown-item:active {
            background-color: var(--accent-color);
        }
        
        h1 {
            color: var(--primary-color);
            text-align: center;
            margin: 20px 0;
            font-weight: 600;
        }
        
        .conte {
            padding: 20px;
            max-width: 1200px;
            margin: 0 auto;
        }
        
        .table-container {
            background-color: white;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            overflow: hidden;
        }
        
        .table-header {
            background-color: var(--primary-color);
            color: white;
            padding: 15px;
            margin: 0;
        }
        
        #tablaReservas {
            width: 100%;
            margin-bottom: 0;
        }
        
        #tablaReservas thead th {
            background-color: var(--secondary-color);
            color: white;
            padding: 12px 15px;
            border: none;
            position: sticky;
            top: 0;
        }
        
        #tablaReservas tbody td {
            padding: 12px 15px;
            vertical-align: middle;
            border-top: 1px solid #f0f0f0;
        }
        
        #tablaReservas tbody tr:hover {
            background-color: rgba(52, 152, 219, 0.05);
        }
        
        .badge-estado {
            padding: 5px 10px;
            border-radius: 20px;
            font-weight: 500;
        }
        
        .estado-abierto {
            background-color: var(--warning-color);
            color: #212529;
        }
        
        .estado-atendido {
            background-color: #2ecc71;
            color: white;
        }
        
        .btn-action {
            padding: 6px 12px;
            font-size: 0.85rem;
            margin: 2px;
        }
        
        .dataTables_wrapper .dataTables_filter input {
            border: 1px solid #ddd !important;
            border-radius: 4px !important;
            padding: 5px 10px !important;
        }
        
        .pagination .page-item.active .page-link {
            background-color: var(--primary-color);
            border-color: var(--primary-color);
        }
        
        .pagination .page-link {
            color: var(--primary-color);
        }
    </style>
</head>
<body>
    <!-- Barra de navegación -->
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container-fluid">
            <ul class="navbar-nav">
                <li class="nav-item">
                    <a class="btn btn-outline-light me-2" href="gestioncita?menu=Reserva&accion=Principal">
                        <i class="fas fa-home me-1"></i> Inicio
                    </a>
                </li>
                <li class="nav-item">
                    <a class="btn btn-outline-light me-2" href="gestioncita?menu=Reserva&accion=ListaReserva">
                        <i class="fas fa-list me-1"></i> Lista Reservas
                    </a>
                </li>
            </ul>

            <!-- Dropdown usuario -->
            <div class="dropdown">
                <button class="btn btn-outline-light dropdown-toggle" type="button" data-bs-toggle="dropdown">
                    <i class="fas fa-user-circle me-1"></i> ${admin.getNombre_admin()}
                </button>
                <div class="dropdown-menu dropdown-menu-end">
                    <div class="text-center p-3">
                        <img src="imagenes/user2.png" alt="Usuario" width="60" class="rounded-circle mb-2"/>
                        <h6 class="mb-1">${admin.getUsuario()}</h6>
                        <small>${admin.getTelefono_admin()}</small>
                    </div>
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

    <h1><i class="fas fa-calendar-check me-2"></i>Lista de Reservas Pendientes</h1>
         <div class="col-auto">
<a href="gestioncita?menu=Reserva&accion=pdf" class="btn btn-danger">Exportar PDF</a>
        <a href="gestioncita?menu=Reserva&accion=excel" class="btn btn-success">Exportar Excel</a>
    </div>

    <div class="conte">
        <div class="table-container">
            <h3 class="table-header">
                <i class="fas fa-clock me-2"></i>Reservas por Atender
            </h3>
            <table id="tablaReservas" class="table table-hover">
                <thead>
                    <tr>
                        <th><i class="fas fa-hashtag"></i> ID</th>
                        <th><i class="fas fa-calendar-day"></i> FECHA</th>
                        <th><i class="fas fa-info-circle"></i> ESTADO</th>
                        <th><i class="fas fa-scissors"></i> SERVICIO</th>
                        <th><i class="fas fa-user"></i> CLIENTE</th>
                        <th><i class="fas fa-user-tie"></i> BARBERO</th>
                        <th><i class="fas fa-store"></i> SEDE</th>
                        <th><i class="fas fa-cog"></i> ACCIONES</th>
                    </tr>
    
                </thead>
                <tbody>
                    <c:forEach var="misreservas" items="${listareservas}">
                        <tr>
                            <td>${misreservas.getID_CITA()}</td>
                            <td><fmt:formatDate value="${misreservas.getFECHA_HORA()}" pattern="dd/MM/yyyy HH:mm"/></td>
                            <td>
                                <span class="badge-estado estado-${misreservas.getESTADO_CITA().toLowerCase()}">
                                    ${misreservas.getESTADO_CITA()}
                                </span>
                            </td>
                            <td>${misreservas.SERVICIO.ID_SERVICIO}</td>
                            <td>${misreservas.CLIENTE.ID_CLIENTE}</td>
                            <td>${misreservas.BARBERO.ID_BARB}</td>
                            <td>${misreservas.SEDE.NOM_SEDE}</td>
                            <td>
                                <a class="btn btn-warning btn-action" href="gestioncita?menu=Reserva&accion=reservaAtendida&id_cita=${misreservas.getID_CITA()}">
                                    <i class="fas fa-check-circle"></i> Atender
                                </a>
                                <a class="btn btn-danger btn-action" href="gestioncita?menu=Reserva&accion=reservaEliminada&id_cita=${misreservas.getID_CITA()}">
                                    <i class="fas fa-trash-alt"></i>
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>

    <!-- Scripts -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.datatables.net/1.13.4/js/jquery.dataTables.min.js"></script>
    <script src="https://cdn.datatables.net/1.13.4/js/dataTables.bootstrap5.min.js"></script>
    <script>
    $(document).ready(function () {
        $('#tablaReservas').DataTable({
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