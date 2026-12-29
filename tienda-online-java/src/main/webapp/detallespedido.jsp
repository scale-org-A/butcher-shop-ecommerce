<%@ page language="java" contentType="text/html; charset=UTF-8" import="java.util.List,tienda.*" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link rel="stylesheet" href="./bootstrap/css/bootstrap.min.css">
    <script src="./bootstrap/js/bootstrap.min.js"></script>
    <link rel="stylesheet" href="./css/estilos.css" type="text/css">
    <title>Detalles</title>
    <link rel="icon" type="image/ico" href="./img/icono.jpg" sizes="64x64">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
</head>
<body>
	<mi-cabecera></mi-cabecera>
    <div class="pedidos">
    <div class="container mt-5">
        <h1 class="mb-4">Mis Pedidos</h1>
        <div class="row">
            <div class="col">
                <table class="table">
                    <thead>
                        <tr>
                            <th>Código pedido</th>
                            <th>Descripción</th>
                            <th>Unidades</th>
                            <th>Precio unitario</th>
                           
                        </tr>
                    </thead>
                    <tbody>
                        <%
                        List<Detalles> detallesPedido = (List<Detalles>) request.getAttribute("detallesPedido");
                        for (Detalles detalle : detallesPedido) {
                    %>
                    <tr>
                        <td><%= detalle.getCodigo_pedido() %></td>
                        <td><%= detalle.getDescripcion_producto() %></td>
                        <td><%= detalle.getUnidades() %></td>
                        <td><%= detalle.getPrecio_unitario() %></td>
                    </tr>
                    <% } %>
                    </tbody>
                </table>
            </div>
        </div>
        <a href="infousuario.jsp" class="btn btn-primary mt-3">Volver</a>
    </div>
</div>
	<mi-pie></mi-pie>
    <script src="js/carrito.js"></script>
    <script src="./js/mis-etiquetas.js"></script>
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.4/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>
