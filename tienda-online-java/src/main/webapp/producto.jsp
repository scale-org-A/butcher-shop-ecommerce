<%@ page language="java" contentType="text/html; charset=UTF-8" import="java.util.List,tienda.*" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="es">

<head>
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
	<link rel="stylesheet" href="./bootstrap/css/bootstrap.min.css">
	<script src="./bootstrap/js/bootstrap.min.js"></script>
	<link rel="stylesheet" href="./css/estilos.css" type="text/css">


	<title>Productos</title>
	<link rel="icon" type="image/ico" href="img/icono.jpg" sizes="64x64">

	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
</head>

<body>
    <% 
        AccesoBD con = AccesoBD.getInstance();
        List<ProductoBD> productos = con.obtenerProductosBD();
    %>
    <div>
        <mi-cabecera></mi-cabecera>
    </div>
    <div class="Titulo">
        <h1>PRODUCTOS DISPONIBLES</h1>
    </div>
    <div>
        <div class="tabla">
            <div class="row">
                <% for (ProductoBD producto : productos) { %>
                    <div class="col-md-4">
                        <div class="card">
                            <img src="<%=producto.getImagen()%>" class="card-img-top" alt="<%=producto.getDescripcion()%>">
                            <div class="card-body">
                                <h5 class="card-title"><%=producto.getDescripcion()%></h5>
                                <p class="card-text"><%=producto.getPrecio()%>€</p>
                                <a href="detalles.html" class="btn btn-primary">Ver detalles</a>
                                <% if (producto.getStock() > 0) { %>
                                    <%
                                            int codigo = producto.getCodigo();
                                            String descripcion = producto.getDescripcion();
                                            float precio = producto.getPrecio();
                                            int stock = producto.getStock();
                                        %>
                                <a class="btn btn-primary" onclick="anadirCarrito(<%=codigo%>, '<%=descripcion%>', <%=precio%>, <%=stock%>)">
                                   
                                        <i class="fa-solid fa-cart-shopping"></i> Añadir al carrito
                                    </a>
                                <% } else { %>
                                    <span class="btn btn-primary disabled">No disponible</span>
                                <% } %>
                            </div>
                        </div>
                    </div>
                <% } %>
            </div>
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