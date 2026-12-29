<%@ page language="java" contentType="text/html; charset=UTF-8" import="java.util.List,tienda.*" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
  <link rel="stylesheet" href="./bootstrap/css/bootstrap.min.css">
  <script src="./bootstrap/js/bootstrap.min.js"></script>
  <link rel="stylesheet" href="./css/estilos.css" type="text/css">
  <title>Información del usuario</title>
  <link rel="icon" type="image/ico" href="./img/icono.jpg" sizes="64x64">
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
</head>
<body>
  <%
  int codigoUsuario = (Integer) session.getAttribute("usuario");
  UsuarioBD usuario = AccesoBD.getInstance().obtenerUsuarioBDcodigo(codigoUsuario);
   %>
  <mi-cabecera></mi-cabecera>
  <div class="container">
    <div class = "infousu">
    <div class="row">
      <div class="col-md-6 offset-md-3">
        <div class="Titulo">
          <h2>PERFIL DE USUARIO</h2>
        </div>
        <form id="userForm"  >
          <input type="hidden" id="codigo" name="codigo" value="<%= usuario.getCodigo() %>">

        
          <div class="form-group">
            <label for="username">Nombre de Usuario</label>
            <p class="form-control-static"><%= usuario.getUsuario() %></p>
          </div>

          <div class="form-group">
            <label for="nombre">Nombre</label>
            <p class="form-control-static"><%= usuario.getNombre() %></p>
          </div>

          <div class="form-group">
            <label for="clave">Contraseña</label>
            <input type="password" class="form-control" id="clave" name="clave" value="<%=usuario.getClave()%>" readonly>
          </div>
          <div class="form-group">
            <label for="direccion">Dirección</label>
            <p class="form-control-static"><%= usuario.getDireccion() %></p>
          </div>

          <div class="form-group">
            <label for="telefono">Teléfono</label>
            <p class="form-control-static"><%= usuario.getTelefono() %></p>
          </div>

          <div class="form-group">
            <label for="email">Código Postal</label>
            <p class="form-control-static"><%= usuario.getCP() %></p>
          </div>
          <div class="form-group">
            <label for="email">Correo Electrónico</label>
            <p class="form-control-static"><%= usuario.getCorreo() %></p>
          </div>
          
           
         
          <a href="mostrarPedidos.html" class="btn btn-primary">Ver pedidos</a>
          <a href="logout" class="btn btn-primary">Cerrar Sesión</a>
          <a href="modificarusuario.jsp?usuario=<%=usuario.getUsuario()%>" class="btn btn-primary">Editar usuario</a>
        
        </form>
      </div>
    </div>
    </div>
  </div>

<mi-pie></mi-pie>

  <mi-pie></mi-pie>
  <script src="./js/mis-etiquetas.js"></script>
  <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.4/dist/umd/popper.min.js"></script>
  <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>
