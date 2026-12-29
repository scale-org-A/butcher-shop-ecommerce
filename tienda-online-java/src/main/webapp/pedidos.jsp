<%@ page language="java" contentType="text/html; charset=UTF-8" import="java.util.List,tienda.*" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link rel="stylesheet" href="./bootstrap/css/bootstrap.min.css">
    <script src="./bootstrap/js/bootstrap.min.js"></script>
    <link rel="stylesheet" href="./css/estilos.css" type="text/css">
    <title>Pago</title>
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
                            <th>Código</th>
                            <th>Fecha</th>
                            <th>Importe</th>
                            <th>Estado</th>
                            <th></th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% List<Pedidos> pedidos = (List<Pedidos>) request.getAttribute("pedidos");
                            for (Pedidos pedido : pedidos) { %>
                            <tr>
                                <td><%= pedido.getCodigo() %></td>
                                <td><%= pedido.getFecha() %></td>
                                <td><%= pedido.getImporte() %>€</td>
                                <td><%= pedido.obtenerEstado() %></td>
                                <td>
                                    <a href="detallePedido.html?codigoPedido=<%=pedido.getCodigo()%>" class="btn btn-primary">Ver detalles</a>
                                </td>
								<td>
									<% if (pedido.getEstado() == 1) { %>
										<form action="eliminarPedido.html" method="post">
											<input type="hidden" name="codigoPedido" value="<%= pedido.getCodigo() %>">
											<button type="submit" class="btn btn-danger">Cancelar pedido</button>
										</form>
									<% } else { %>
										 
									<% } %>
								</td>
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
