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

    <title>Registro de Sedes</title>
    
    <style type="text/css">
        :root {
            --primary-color: #2c3e50;
            --secondary-color: #34495e;
            --accent-color: #3498db;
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
        
        .badge-id {
            background-color: var(--primary-color);
            color: white;
            padding: 5px 10px;
            border-radius: 20px;
            font-weight: 500;
        }
        
        .has-error .form-control {
            border-color: var(--danger-color);
        }
        
        .help-block {
            color: var(--danger-color);
            font-size: 0.85rem;
            margin-top: 5px;
        }
    </style>
    
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.datatables.net/1.13.4/js/jquery.dataTables.min.js"></script>
    <script src="https://cdn.datatables.net/1.13.4/js/dataTables.bootstrap5.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-validator/0.5.3/js/bootstrapValidator.min.js"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-validator/0.5.3/css/bootstrapValidator.min.css"/>
</head>
<body>
    <div class="CRUDCONTENEDOR">
       <div class="card">
            <div class="card-body">
                <div class="titulo">  
                    <h2><i class="fas fa-store me-2"></i> Registro de Sedes</h2>
                </div>
                <form id="id_form" name="frmcliente" class="form-horizontal" action="gestionSede?menu=Sede" method="post">
                    <input type="hidden" name="id_sede" value="${misede.getID_SEDE()}">
                    
                    <div class="form-group">
                        <label for="urlImagenSede"><i class="fas fa-image me-2"></i> Imagen de la Sede</label>
                        <input type="text" class="form-control" name="urlImagenSede" id="urlImagenSede" 
                               value="${misede.getIMG_SEDE()}" placeholder="Ingrese URL de la imagen">
                    </div>
                    
                    <div class="form-group">
                        <label for="nom_sede"><i class="fas fa-signature me-2"></i> Nombre de la Sede</label>
                        <input type="text" class="form-control" name="nom_sede" id="nom_sede" 
                               value="${misede.getNOM_SEDE()}" placeholder="Ingrese nombre de la sede">
                    </div>

                    <div class="form-group">
                        <label for="direccion"><i class="fas fa-map-marker-alt me-2"></i> Dirección</label>
                        <input type="text" class="form-control" name="direccion" id="direccion" 
                               value="${misede.getDireccion()}" placeholder="Ingrese dirección">
                    </div>

                    <div class="form-group">
                        <label for="ubicacion"><i class="fas fa-map-marked-alt me-2"></i> URL de Ubicación</label>
                        <input type="text" class="form-control" name="ubicacion" id="ubicacion" 
                               value="${misede.getUrl_Ubicacion()}" placeholder="Ingrese URL de ubicación">
                    </div>
                    
                    <div class="form-group" style="margin-top: 20px;">
                        <button type="submit" name="accion" value="Agregar" class="btn btn-success">
                            <i class="fas fa-plus-circle me-1"></i> Agregar
                        </button>
                        <button type="submit" name="accion" value="Actualizar" class="btn btn-primary">
                            <i class="fas fa-sync-alt me-1"></i> Actualizar
                        </button>
                    </div>
                </form>
            </div>
        </div>
        
        <div class="contenedortabla">
            <h3 class="table-header">
                <i class="fas fa-store-alt me-2"></i> Lista de Sedes
            </h3>
            <div class="table-container">
                <table id="tablaSedes" class="table table-hover">
                    <thead>
                        <tr>
                            <th><i class="fas fa-hashtag me-1"></i> ID</th>
                            <th><i class="fas fa-image me-1"></i> Imagen</th>
                            <th><i class="fas fa-signature me-1"></i> Nombre</th>
                            <th><i class="fas fa-map-marker-alt me-1"></i> Dirección</th>
                            <th><i class="fas fa-cogs me-1"></i> Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="s" items="${listadsedes}">
                            <tr>
                                <td><span class="badge badge-id">${s.ID_SEDE}</span></td>
                                <td><img src="${s.IMG_SEDE}" onerror="this.src='imagenes/default-avatar.png'"></td>
                                <td>${s.NOM_SEDE}</td>
                                <td>${s.direccion}</td>
                                <td>
                                    <a class="btn btn-warning" href="gestionSede?menu=Sede&accion=Editar&id_sede=${s.getID_SEDE()}">
                                        <i class="fas fa-edit me-1"></i>
                                    </a>
                                    <a class="btn btn-danger" href="gestionSede?menu=Sede&accion=Eliminar&id_sede=${s.getID_SEDE()}">
                                        <i class="fas fa-trash-alt me-1"></i>
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
    
    <script type="text/javascript">
    $(document).ready(function() {
        // Validación del formulario
        $('#id_form').bootstrapValidator({
            feedbackIcons: {
                valid: 'glyphicon glyphicon-ok',
                invalid: 'glyphicon glyphicon-remove',
                validating: 'glyphicon glyphicon-refresh'
            },
            fields: {
                urlImagenSede: {
                    validators: {
                        notEmpty: {
                            message: 'La URL de la imagen es requerida'
                        },
                        uri: {
                            message: 'Debe ser una URL válida'
                        }
                    }
                },
                nom_sede: {
                    validators: {
                        notEmpty: {
                            message: 'El nombre de la sede es requerido'
                        },
                        stringLength: {
                            min: 3,
                            max: 50,
                            message: 'El nombre debe tener entre 3 y 50 caracteres'
                        }
                    }
                },
                direccion: {
                    validators: {
                        notEmpty: {
                            message: 'La dirección es requerida'
                        },
                        stringLength: {
                            min: 5,
                            max: 100,
                            message: 'La dirección debe tener entre 5 y 100 caracteres'
                        }
                    }
                },
                ubicacion: {
                    validators: {
                        notEmpty: {
                            message: 'La URL de ubicación es requerida'
                        },
                        uri: {
                            message: 'Debe ser una URL válida'
                        }
                    }
                }
            }
        }).on('success.form.bv', function(e) {
            // Si la validación es exitosa, el formulario se enviará normalmente
        });
        
        // DataTables para la tabla
        $('#tablaSedes').DataTable({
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