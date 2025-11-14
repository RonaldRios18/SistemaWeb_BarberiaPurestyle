<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <link rel="icon" href="imagenes/iconbarbe.png">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.1/css/all.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.datatables.net/1.13.4/css/dataTables.bootstrap5.min.css" rel="stylesheet">

    <title>Registro de Barberos</title>
    
    <style type="text/css">
        :root {
            --primary-color: #2c3e50;  /* Azul oscuro de productos */
            --secondary-color: #34495e; /* Azul medio de productos */
            --accent-color: #3498db;   /* Azul claro de productos */
            --danger-color: #e74c3c;
            --warning-color: #f39c12;
            --light-color: #ecf0f1;
        }
        
        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        .CRUDCONTENEDOR {
            display: flex;
            padding: 20px;
            gap: 20px;
        }
        
        /* Estilos para la tarjeta del formulario */
        .card {
            border: none;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            background-color: #ffffff;
            width: 30%;
        }
        
        .card-body {
            padding: 25px;
        }
        
        .titulo h2 {
            color: var(--primary-color);
            margin-bottom: 20px;
            font-weight: 600;
        }
        
        /* Estilos para el formulario */
        .form-group {
            margin-bottom: 1.2rem;
        }
        
        .form-control {
            border: 1px solid #ced4da;
            border-radius: 6px;
            padding: 10px 15px;
            transition: all 0.3s;
        }
        
        .form-control:focus {
            border-color: var(--accent-color);
            box-shadow: 0 0 0 0.2rem rgba(52, 152, 219, 0.25);
        }
        
        label {
            font-weight: 500;
            color: var(--secondary-color);
            margin-bottom: 0.5rem;
        }
        
        /* Estilos para la tabla - Actualizados con colores de productos */
        .contenedortabla {
            background-color: #ffffff;
            border-radius: 10px;
            padding: 0;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            width: 70%;
            overflow: hidden;
        }
        
        .table-container {
            overflow-y: auto;
            height: 550px;
            padding: 15px;
        }
        
        .table-header {
            background-color: var(--primary-color);
            color: white;
            padding: 15px;
            margin: 0;
        }
        
        .table {
            width: 100%;
            margin-bottom: 0;
        }
        
        .table thead th {
            background-color: var(--secondary-color);
            color: white;
            position: sticky;
            top: 0;
            padding: 12px 15px;
            border: none;
        }
        
        .table tbody td {
            padding: 10px 15px;
            vertical-align: middle;
            border-top: 1px solid #e9ecef;
        }
        
        .table tbody tr:hover {
            background-color: rgba(52, 152, 219, 0.05);
        }
        
        .table img {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            object-fit: cover;
            border: 2px solid var(--accent-color);
        }
        
        /* Estilos para botones */
        .btn {
            padding: 6px 12px;
            border-radius: 6px;
            font-weight: 500;
            transition: all 0.3s;
            font-size: 0.85rem;
            margin: 2px;
        }
        
        .btn-success {
            background-color: #28a745;
            border-color: #28a745;
        }
        
        .btn-primary {
            background-color: var(--accent-color);
            border-color: var(--accent-color);
        }
        
        .btn-warning {
            background-color: var(--warning-color);
            border-color: var(--warning-color);
            color: #212529;
        }
        
        .btn-danger {
            background-color: var(--danger-color);
            border-color: var(--danger-color);
        }
        
        .btn:hover {
            opacity: 0.9;
            transform: translateY(-1px);
        }
        
        /* Estilos para select */
        select.form-control {
            appearance: none;
            background-image: url("data:image/svg+xml;charset=UTF-8,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='%23212529'%3e%3cpath d='M7 10l5 5 5-5z'/%3e%3c/svg%3e");
            background-repeat: no-repeat;
            background-position: right 10px center;
            background-size: 15px;
        }
        
        /* Badges */
        .badge-id {
            background-color: var(--primary-color);
            color: white;
            padding: 5px 10px;
            border-radius: 20px;
            font-weight: 500;
        }
        
        /* DataTables customization */
        .dataTables_wrapper .dataTables_filter input {
            border: 1px solid #ddd !important;
            border-radius: 4px !important;
            padding: 5px 10px !important;
        }
        
        .dataTables_length select {
            border-radius: 4px !important;
            padding: 5px !important;
        }
        
        .pagination .page-item.active .page-link {
            background-color: var(--primary-color);
            border-color: var(--primary-color);
        }
        
        .pagination .page-link {
            color: var(--primary-color);
        }
    </style>
    
    <!-- Scripts necesarios -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.datatables.net/1.13.4/js/jquery.dataTables.min.js"></script>
    <script src="https://cdn.datatables.net/1.13.4/js/dataTables.bootstrap5.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-validator/0.5.3/js/bootstrapValidator.min.js"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-validator/0.5.3/css/bootstrapValidator.min.css"/>
</head>
<body>
    <div class="CRUDCONTENEDOR">
       <!-- Formulario de Registro (se mantiene igual) -->
       <div class="card">
            <div class="card-body">
                <div class="titulo">  
                    <h2>Registro de Barberos</h2>
                </div>
                <form id="id_form" name="frmcliente" class="form-horizontal" action="gestionbarbero?menu=Barbero" method="post">
                    <input type="hidden" name="id_barbero" value="${mibarbero.ID_BARB}">
                    
                    <!-- Campos del formulario se mantienen igual -->
                    <div class="form-group">
                        <label for="nom_barb">NOMBRE</label>
                        <input type="text" class="form-control" name="nom_barb" id="nom_barb" value="${mibarbero.NOMB_BARB}" placeholder="Ingrese Nombre" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="ape_barb">APELLIDO</label>
                        <input type="text" class="form-control" name="ape_barb" id="ape_barb" value="${mibarbero.APE_BARB}" placeholder="Ingrese Apellido" required>
                    </div>

                    <div class="form-group">
                        <label for="dni_barbero">DNI</label>
                        <input type="text" class="form-control" name="dni_barbero" id="dni_barbero" value="${mibarbero.DNI_BARB}" placeholder="Ingrese DNI" required>
                    </div>

                    <div class="form-group">
                        <label for="telefo_barb">TELÉFONO</label>
                        <input type="text" class="form-control" name="telefo_barb" id="telefo_barb" value="${mibarbero.TELEFO_BARB}" placeholder="Ingrese Teléfono" required>
                    </div>

                    <div class="form-group">
                        <label for="correo_barb">CORREO</label>
                        <input type="email" class="form-control" name="correo_barb" id="correo_barb" value="${mibarbero.CORREO_BARB}" placeholder="Ingrese Correo" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="salario_barb">SALARIO</label>
                        <input type="number" step="0.01" class="form-control" name="salario_barb" id="salario_barb" value="${mibarbero.SALARIO_BARB}" placeholder="Ingrese Salario" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="urlimagenBarb">URL IMAGEN</label>
                        <input type="url" class="form-control" name="urlimagenBarb" id="urlimagenBarb" value="${mibarbero.IMG_BARB}" placeholder="Ingrese URL de Imagen" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="idsede">SEDE</label>
                        <select class="form-control" name="idsede" id="idsede" required>
                            <option value="" disabled selected>Seleccione una sede</option>
                            <c:forEach var="s" items="${Listasede}">
                                <option value="${s.ID_SEDE}" ${mibarbero.ID_SEDE != null && mibarbero.ID_SEDE.ID_SEDE == s.ID_SEDE ? 'selected' : ''}>
                                    ${s.NOM_SEDE}
                                </option>
                            </c:forEach>
                        </select>
                    </div>
                    
                    <div class="form-group" style="margin-top: 20px;">
                        <button type="submit" name="accion" value="Agregar" class="btn btn-success">Agregar</button>
                        <button type="submit" name="accion" value="Actualizar" class="btn btn-primary">Actualizar</button>
                    </div>
                </form>
            </div>
        </div>
        
        <!-- Tabla de barberos - Estilo actualizado -->
        <div class="contenedortabla">
            <h3 class="table-header">
                <i class="fas fa-users me-2"></i> Lista de Barberos
            </h3>
            <div class="table-container">
                <table id="tablaBarberos" class="table table-hover">
                    <thead>
                        <tr>
                            <th>Código</th>
                            <th>Imagen</th>
                            <th>DNI</th>
                            <th>Apellido</th>
                            <th>Nombre</th>
                            <th>Teléfono</th>
                            <th>Correo</th>
                            <th>Salario</th>
                            <th>Fecha Contratación</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="b" items="${Listabarberos}">
                            <tr>
                                <td><span class="badge badge-id">${b.ID_BARB}</span></td>
                                <td><img src="${b.IMG_BARB}" onerror="this.src='imagenes/default-avatar.png'"></td>
                                <td>${b.DNI_BARB}</td>
                                <td>${b.APE_BARB}</td>
                                <td>${b.NOMB_BARB}</td>
                                <td>${b.TELEFO_BARB}</td>
                                <td>${b.CORREO_BARB}</td>
                                <td>S/. ${b.SALARIO_BARB}</td>
                                <td>${b.FECHA_CONTRATACION}</td>
                                <td>
                                    <a class="btn btn-warning" href="gestionbarbero?menu=Barbero&accion=Editar&id=${b.ID_BARB}">
                                        <i class="fas fa-edit"></i>
                                    </a>
                                    <a class="btn btn-danger" href="gestionbarbero?menu=Barbero&accion=Eliminar&id=${b.ID_BARB}">
                                        <i class="fas fa-trash-alt"></i>
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
    
    <!-- Script de validación y DataTables -->
    <script type="text/javascript">
    $(document).ready(function() {
        // Validación del formulario (se mantiene igual)
        $('#id_form').bootstrapValidator({
            feedbackIcons: {
                valid: 'glyphicon glyphicon-ok',
                invalid: 'glyphicon glyphicon-remove',
                validating: 'glyphicon glyphicon-refresh'
            },
            fields: {
                nom_barb: {
                    validators: {
                        notEmpty: { message: 'El nombre es obligatorio' },
                        regexp: {
                            regexp: /^[a-zA-ZáéíóúÁÉÍÓÚñÑ\s]+$/,
                            message: 'Solo letras y espacios'
                        }
                    }
                },
                ape_barb: {
                    validators: {
                        notEmpty: { message: 'El apellido es obligatorio' },
                        regexp: {
                            regexp: /^[a-zA-ZáéíóúÁÉÍÓÚñÑ\s]+$/,
                            message: 'Solo letras y espacios'
                        }
                    }
                },
                dni_barbero: {
                    validators: {
                        notEmpty: { message: 'El DNI es obligatorio' },
                        digits: { message: 'Solo números permitidos' },
                        stringLength: {
                            min: 8, max: 8,
                            message: 'El DNI debe tener 8 dígitos'
                        }
                    }
                },
                telefo_barb: {
                    validators: {
                        notEmpty: { message: 'El teléfono es obligatorio' },
                        digits: { message: 'Solo números permitidos' },
                        stringLength: {
                            min: 9, max: 9,
                            message: 'El teléfono debe tener 9 dígitos'
                        }
                    }
                },
                correo_barb: {
                    validators: {
                        notEmpty: { message: 'El correo es obligatorio' },
                        emailAddress: { message: 'Correo electrónico no válido' }
                    }
                },
                salario_barb: {
                    validators: {
                        notEmpty: { message: 'El salario es obligatorio' },
                        numeric: { 
                            message: 'Solo números permitidos',
                            decimalSeparator: '.'
                        },
                        greaterThan: {
                            value: 0,
                            message: 'Debe ser mayor a 0'
                        }
                    }
                },
                urlimagenBarb: {
                    validators: {
                        notEmpty: { message: 'La URL es obligatoria' },
                        uri: { message: 'URL no válida' }
                    }
                },
                idsede: {
                    validators: {
                        notEmpty: { message: 'Debe seleccionar una sede' }
                    }
                }
            }
        }).on('success.form.bv', function(e) {
            // Si la validación es exitosa, el formulario se enviará normalmente
        });
        
        // DataTables para la tabla
        $('#tablaBarberos').DataTable({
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