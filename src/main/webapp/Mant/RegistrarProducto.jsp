<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Registrar Producto</title>
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- BootstrapValidator CSS -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-validator/0.5.3/css/bootstrapValidator.min.css"/>
    
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.1/css/all.min.css">
    
    <style>
        body {
            background-color: #f8f9fa;
            padding: 20px;
        }
        .form-container {
            background: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        .table-container {
            background: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            max-height: 600px;
            overflow-y: auto;
        }
        .table img {
            width: 35px;
            height: 35px;
            object-fit: cover;
        }
        /* Estilo para mensajes de error */
        .help-block {
            color: #dc3545;
            font-size: 0.875em;
            margin-top: 5px;
        }
        .has-error .form-control {
            border-color: #dc3545;
        }
        .has-success .form-control {
            border-color: #28a745;
        }
        /* Estilo para etiquetas flotantes */
        .form-group {
            position: relative;
            margin-bottom: 1.5rem;
        }
        .form-control {
            padding: 10px 15px;
        }
    </style>
</head>
<body>
    <div class="container-fluid">
        <div class="row">
            <!-- Formulario -->
            <div class="col-md-3">
                <div class="form-container">
                
                <div class="titulo" style="text-align: center;" >
                <h2>Registro Productos </h2>
                </div>
                    <form id="productoForm" action="gestionproducto?menu=Producto" method="post">
                        <input type="hidden" name="id_barbero" value="${mibarbero.ID_BARB}">
                        
                        <!-- Nombre Producto -->
                        <div class="form-group">
                            <label class="form-label">Nombre Producto</label>
                            <input type="text" class="form-control" name="nombproduc" value="${miproducto.getNOMPRODUC()}" required>
                            <small class="help-block" data-bv-for="nombproduc" data-bv-result="INVALID" style="display: none;"></small>
                        </div>
                        
                        <!-- Descripción -->
                        <div class="form-group">
                            <label class="form-label">Descripción</label>
                            <input type="text" class="form-control" name="descripprodu" value="${miproducto.getDESCRIPCION()}" required>
                            <small class="help-block" data-bv-for="descripprodu" data-bv-result="INVALID" style="display: none;"></small>
                        </div>
                        
                        <!-- Precio -->
                        <div class="form-group">
                            <label class="form-label">Precio</label>
                            <input type="text" class="form-control" name="preciopro" value="${miproducto.getPRECIO()}" required>
                            <small class="help-block" data-bv-for="preciopro" data-bv-result="INVALID" style="display: none;"></small>
                        </div>
                        
                        <!-- Stock Actual -->
                        <div class="form-group">
                            <label class="form-label">Stock Actual</label>
                            <input type="text" class="form-control" name="stockAct" value="${miproducto.getSTOCKACTUAL()}" required>
                            <small class="help-block" data-bv-for="stockAct" data-bv-result="INVALID" style="display: none;"></small>
                        </div>
                        
                        <!-- Stock Mínimo -->
                        <div class="form-group">
                            <label class="form-label">Stock Mínimo</label>
                            <input type="text" class="form-control" name="StockMini" value="${miproducto.getSTOCKMINIMO()}" required>
                            <small class="help-block" data-bv-for="StockMini" data-bv-result="INVALID" style="display: none;"></small>
                        </div>
                        
                        <!-- Stock Máximo -->
                        <div class="form-group">
                            <label class="form-label">Stock Máximo</label>
                            <input type="text" class="form-control" name="StockMaxim" value="${miproducto.getSTOCKMAXIMO()}" required>
                            <small class="help-block" data-bv-for="StockMaxim" data-bv-result="INVALID" style="display: none;"></small>
                        </div>
                        
                        <!-- URL Imagen -->
                        <div class="form-group">
                            <label class="form-label">URL Imagen</label>
                            <input type="text" class="form-control" name="img" value="${miproducto.getIMAGEN()}" required>
                            <small class="help-block" data-bv-for="img" data-bv-result="INVALID" style="display: none;"></small>
                        </div>
                        
                        <!-- Categoría -->
                        <div class="form-group">
                            <label class="form-label">Categoría</label>
                            <select class="form-control" name="idCat" required>
                                <option value="" disabled selected>Seleccione categoría</option>
                                <c:forEach var="cat" items="${miscategos}">
                                    <option value="${cat.idCategoria}" ${miproducto.categoria != null && miproducto.categoria.idCategoria == cat.idCategoria ? 'selected' : ''}>
                                        ${cat.nomCategoria}
                                    </option>
                                </c:forEach>
                            </select>
                            <small class="help-block" data-bv-for="idCat" data-bv-result="INVALID" style="display: none;"></small>
                        </div>
                        
                        <!-- Botones -->
                        <div class="d-grid gap-2">
                            <button type="submit" name="accion" value="Agregar" class="btn btn-success">Agregar</button>
                            <button type="submit" name="accion" value="Actualizar" class="btn btn-primary">Actualizar</button>
                        </div>
                    </form>
                </div>
            </div>
            
            <!-- Tabla -->
            <div class="col-md-9">
                <div class="table-container">
                    <table class="table table-striped">
                        <thead class="table-dark">
                            <tr>
                                <th>Código</th>
                                <th>Categoría</th>
                                <th>Imagen</th>
                                <th>Nombre</th>
                                <th>Descripción</th>
                                <th>Precio</th>
                                <th>Stock Actual</th>
                                <th>Stock Mínimo</th>
                                <th>Stock Máximo</th>
                                <th>Acciones</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="prod" items="${misdatitos}">
                                <tr>
                                    <td>${prod.getID_PRODUCTO()}</td>
                                    <td>${prod.getCategoria().getIdCategoria()}</td>
                                    <td><img src="${prod.getIMAGEN()}"></td>
                                    <td>${prod.getNOMPRODUC()}</td>
                                    <td>${prod.getDESCRIPCION()}</td>
                                    <td>${prod.getPRECIO()}</td>
                                    <td>${prod.getSTOCKACTUAL()}</td>
                                    <td>${prod.getSTOCKMINIMO()}</td>
                                    <td>${prod.getSTOCKMAXIMO()}</td>
                                    <td>
                                        <a href="gestionproducto?menu=Producto&accion=Editar&id=${prod.getID_PRODUCTO()}" class="btn btn-warning btn-sm">Editar</a>
                                        <a href="gestionproducto?menu=Producto&accion=eliminar&id=${prod.getID_PRODUCTO()}" class="btn btn-danger btn-sm">Eliminar</a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <!-- jQuery primero, luego Bootstrap JS, luego BootstrapValidator -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-validator/0.5.3/js/bootstrapValidator.min.js"></script>
    
    <script>
    $(document).ready(function() {
        $('#productoForm').bootstrapValidator({
            feedbackIcons: {
                valid: 'glyphicon glyphicon-ok',
                invalid: 'glyphicon glyphicon-remove',
                validating: 'glyphicon glyphicon-refresh'
            },
            fields: {
                nombproduc: {
                    validators: {
                        notEmpty: {
                            message: 'El nombre es requerido'
                        },
                        stringLength: {
                            min: 3,
                            message: 'Mínimo 3 caracteres'
                        }
                    }
                },
                descripprodu: {
                    validators: {
                        notEmpty: {
                            message: 'La descripción es requerida'
                        }
                    }
                },
                preciopro: {
                    validators: {
                        notEmpty: {
                            message: 'El precio es requerido'
                        },
                        numeric: {
                            message: 'Debe ser un número',
                            decimalSeparator: '.'
                        },
                        greaterThan: {
                            value: 0,
                            message: 'Debe ser mayor a 0'
                        }
                    }
                },
                stockAct: {
                    validators: {
                        notEmpty: {
                            message: 'El stock actual es requerido'
                        },
                        integer: {
                            message: 'Debe ser un número entero'
                        },
                        greaterThan: {
                            value: -1,
                            message: 'No puede ser negativo'
                        }
                    }
                },
                StockMini: {
                    validators: {
                        notEmpty: {
                            message: 'El stock mínimo es requerido'
                        },
                        integer: {
                            message: 'Debe ser un número entero'
                        },
                        greaterThan: {
                            value: -1,
                            message: 'No puede ser negativo'
                        }
                    }
                },
                StockMaxim: {
                    validators: {
                        notEmpty: {
                            message: 'El stock máximo es requerido'
                        },
                        integer: {
                            message: 'Debe ser un número entero'
                        },
                        greaterThan: {
                            value: 0,
                            message: 'Debe ser mayor a 0'
                        },
                        callback: {
                            message: 'Debe ser mayor al stock mínimo',
                            callback: function(value, validator, $field) {
                                var min = validator.getFieldElements('StockMini').val();
                                return (value > min);
                            }
                        }
                    }
                },
                img: {
                    validators: {
                        notEmpty: {
                            message: 'La URL de la imagen es requerida'
                        },
                        uri: {
                            message: 'URL no válida'
                        }
                    }
                },
                idCat: {
                    validators: {
                        notEmpty: {
                            message: 'Seleccione una categoría'
                        }
                    }
                }
            }
        }).on('success.form.bv', function(e) {
            // Si la validación es exitosa, el formulario se enviará normalmente
        });
    });
    </script>
</body>
</html>