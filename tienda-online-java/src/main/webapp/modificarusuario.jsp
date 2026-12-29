<%@ page language="java" contentType="text/html; charset=UTF-8" import="java.util.List,tienda.*" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
  <link rel="stylesheet" href="./bootstrap/css/bootstrap.min.css">
  <script src="./bootstrap/js/bootstrap.min.js"></script>
  <link rel="stylesheet" href="./css/estilos.css" type="text/css">
  <title>Modificar Usuario</title>
  <link rel="icon" type="image/ico" href="./img/icono.jpg" sizes="64x64">
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
</head>
<body>
  <mi-cabecera></mi-cabecera>
  <div class="container">
    <div class="row">
      <div class="col-md-6 offset-md-3">
        <div class="Titulo">
          <h2>MODIFICAR USUARIO</h2>
        </div>
        <form action="modificarmostrarUsuario.html" method="post">
          <%
            String nombreUsuario = request.getParameter("usuario");
            
            AccesoBD accesoBD = AccesoBD.getInstance();
            UsuarioBD usuario = accesoBD.obtenerUsuarioBD(nombreUsuario);
          
            if (usuario != null) {
          %>
           
          <div class="form-group">
            <label for="nombre">Nombre</label>
            <input type="text" class="form-control" id="nombre" name="nombre" value="<%= usuario.getNombre() %>">
          </div>
          <div class="form-group">
            <label for="clave">Contraseña</label>
            <input type="text" class="form-control" id="clave" name="clave" value="<%= usuario.getClave() %>">
          </div>
          <div class="form-group">
            <label for="direccion">Dirección</label>
            <input type="text" class="form-control" id="direccion" name="direccion" value="<%= usuario.getDireccion() %>">
          </div>
            <div class="form-group">
                <label for="telefono">Teléfono</label>
                <input type="text" class="form-control" id="telefono" name="telefono" value="<%= usuario.getTelefono() %>">
            </div>
            <div class="form-group">
                <label for="correo">Email</label>
                <input type="email" class="form-control" id="email" name="correo" value="<%= usuario.getCorreo() %>">
            </div>
            <div class="form-group">
                <label for="cp">Código Postal</label>
                <input type="text" class="form-control" id="cp" name="CP" value="<%= usuario.getCP() %>">
            </div>


          <input type="hidden" id="url" name="url" value="infousuario.jsp">
         
          <input type="hidden" id="codigo" name="codigo" value="<%= usuario.getCodigo() %>">
          <input type="hidden" id="usuario" name="usuario" value="<%= usuario.getUsuario() %>">
          
          <div class="row">
            <div class="col-sm-6">
                <button type="submit" class="btn btn-primary">Guardar Cambios</button>
            </div>
            <div class="col-sm-6">
                <a href="infousuario.jsp" class="btn btn-primary">Cancelar </a>
            </div>
        </div>
          <%
            } else {
          %>
          <p>Error: No se encontró el usuario</p>
          <%
            }
          %>
        </form>
      </div>
    </div>
  </div>
  <mi-pie></mi-pie>
  <script src="./js/mis-etiquetas.js"></script>
  <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.4/dist/umd/popper.min.js"></script>
  <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>
