<%@page language="java" contentType="text/html;charset=UTF-8" import="java.util.List,tienda.*" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
		<link rel="stylesheet" href="./bootstrap/css/bootstrap.min.css">
		<script src="./bootstrap/js/bootstrap.min.js"></script>
		<link rel="stylesheet" href="./css/estilos.css" type="text/css">
		<title>Usuario</title>
		<link rel="icon" type="image/ico" href="./img/icono.jpg" sizes="64x64">
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
</head>
<body>
     
    <div class="container-center">
        <div class="section">
            <%-- Verificar si el usuario está autenticado --%>
            <% if (session.getAttribute("usuario") == null) { %>
                <%-- Si no está autenticado, redirigir al login --%>
                <% response.sendRedirect("loginCarrito.jsp?url=resguardo.jsp"); %>
            <% } else { %>
                
                    <div class="Titulo">
                        <h2>Resguardo de Compra</h2>
                    </div>
                    <% 
                    
                    int codigoUsuario = (Integer) session.getAttribute("usuario");
                    UsuarioBD usuario = AccesoBD.getInstance().obtenerUsuarioBDcodigo(codigoUsuario);
                %>
                    <% float importe = 0.0f;
                    List<Producto> carrito = (List<Producto>) session.getAttribute("carrito");
                    // Variables para la descripción, precio y cantidad
                    String descripcion = "";
                    float precioTotal = 0.0f;
                    int cantidadTotal = 0;
                    %>
                
                    <div class="resg">
                    <div class="mt-4">
                        <p>Bienvenido, <%= usuario.getNombre() %> (<%= usuario.getUsuario() %>)</p>
                        <table class="table">
                            <thead>
                                <tr>
                                    <th scope="col">Descripción</th>
                                    <th scope="col">Precio</th>
                                    <th scope="col">Cantidad</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% for (Producto producto : carrito) {
                                    int cantidad = producto.getCantidad();
                                    float precio = producto.getPrecio() * cantidad;
                                    String nombre = producto.getNombre();
                                    descripcion += nombre + ", ";
                                    cantidadTotal += cantidad;
                                    precioTotal += precio;
                                %>
                                <tr>
                                    <td><%=nombre %></td>
                                    <td><%=precio %>€</td>
                                    <td><%=cantidad %></td>
                                </tr>
                                <% } %>
                                <tr>
                                    <td>Total: </td>
                                    <td><%= String.format("%.2f", precioTotal) %>€</td>
                                    <td></td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
               
                    <div class="Titulo">
                        <h2>DATOS DE ENVIO</h2>
                      </div>
                       <div class ="resg"> 
    <form action="modificarDireccionCP.html"  method="post">

        <div class="form-group">
            <label for="username">Nombre de Usuario</label>
            <p class="form-control-static"><%= usuario.getUsuario() %></p>
          </div>

          <div class="form-group">
            <label for="nombre">Nombre</label>
            <p class="form-control-static"><%= usuario.getNombre() %></p>
          </div>
        <div class="form-group">
            <label for="direccion">Dirección:</label>
            <input type="text" class="form-control" id="direccion" name="direccion" value="<%= usuario.getDireccion() %>">
        </div>
        <div class="form-group">
            <label for="codigoPostal">Código Postal:</label>
            <input type="text" class="form-control" id="codigoPostal" name="CP" value="<%= usuario.getCP() %>">
        </div>
        <div class="form-group">
            <label for="telefono">Teléfono:</label>
            <p class="form-control-static"><%= usuario.getTelefono() %></p>

        </div>

        <div class="form-group">
            <label for="email">Correo Electrónico:</label>
            <p class="form-control-static"><%= usuario.getCorreo() %></p>
        </div>

        <input type="hidden" id="codigo" name="codigo" value="<%= usuario.getCodigo() %>">
        <input type="hidden" id="url" name="url" value="carrito.jsp">
        <button type="submit" class="btn btn-primary">Actualizar Datos de Envío</button>
    </form>
</div>  

    <div class="Titulo">
        <h2>MÉTODO DE PAGO</h2>
    </div>
    <div class="resg">      
    <form method="post" action="Tramitacion.html">
        <div class="form-group">
            <label for="metodoPago">Selecciona el método de pago:</label><br>
            <input type="radio" id="tarjeta" name="metodoPago" value="tarjeta" onclick="mostrarDatosTarjeta()">
            <label for="tarjeta">Pago con Tarjeta</label><br>
            <input type="radio" id="contrareembolso" name="metodoPago" value="contrareembolso" onclick="ocultarDatosTarjeta()">
            <label for="contrareembolso">Contrareembolso</label><br>
        </div>
    
        <div id="datosTarjeta" style="display:none;">
            <div class="form-group">
                <label for="numeroTarjeta">Número de Tarjeta:</label>
                <input type="text" class="form-control" id="numeroTarjeta" name="numeroTarjeta"  >
            </div>
            <div class="form-group">
                <label for="nombreTitular">Nombre del Titular:</label>
                <input type="text" class="form-control" id="nombreTitular" name="nombreTitular"  >
            </div>
            <div class="form-group">
                <label for="fechaExpiracion">Fecha de Expiración:</label>
                <input type="text" class="form-control" id="fechaExpiracion" name="fechaExpiracion"  >
            </div>
            <div class="form-group">
                <label for="codigoSeguridad">Código de Seguridad:</label>
                <input type="text" class="form-control" id="codigoSeguridad" name="codigoSeguridad"  >
            </div>
        </div>
        <input type="hidden" id="codigo" name="codigo" value="<%= usuario.getCodigo() %>">
        <div class="row">
            <div class="col-sm-6">
                <button type="submit" class="btn btn-primary">Continuar</button>
            </div>
            <div class="col-sm-6">
                <a href="carrito.jsp" class="btn btn-primary">Cancelar </a>
            </div>
        </div>
       
        
    </form>
</div>

</div>
<% } %>
</div>
</div>
<script>
function mostrarDatosTarjeta() {
    document.getElementById("datosTarjeta").style.display = "block";
    document.getElementById("numeroTarjeta").setAttribute("required", "required");
    document.getElementById("nombreTitular").setAttribute("required", "required");
    document.getElementById("fechaExpiracion").setAttribute("required", "required");
    document.getElementById("codigoSeguridad").setAttribute("required", "required");
}

function ocultarDatosTarjeta() {
    document.getElementById("datosTarjeta").style.display = "none";
    document.getElementById("numeroTarjeta").removeAttribute("required");
    document.getElementById("nombreTitular").removeAttribute("required");
    document.getElementById("fechaExpiracion").removeAttribute("required");
    document.getElementById("codigoSeguridad").removeAttribute("required");
}
</script>
    <script src="js/carrito.js"></script>
    
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.4/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>
