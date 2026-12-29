<%@page language="java" contentType="text/html;charset=UTF-8" import="tienda.*" pageEncoding="UTF-8"%>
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
    <mi-cabecera></mi-cabecera>
	<%-- Utilizamos una variable en la sesión para informar de los mensajes de Error --%>
	<%
	String mensaje = (String)session.getAttribute("mensaje");

	if (mensaje != null) {
		%>
		<%-- Eliminamos el mensaje consumido --%>
		<%
			session.removeAttribute("mensaje");
		%>
		<script>
			alert("<%= mensaje %>");
		</script>
		<%
		}
		%>
	
		<%-- Si no hay usuario o el usuario no es válido --%>

	<%
	if ((session.getAttribute("usuario") == null) ||
	    ((Integer)session.getAttribute("usuario") <=0 ))
	{
	%>
	<%-- Mostramos el formulario para la introducción del usuario y la clave --%>

	<div class="container">
		<div class = "inicioses">
			<div class="row">
				<div class="col-md-6">
					<div class="form-container">
						<h2>ACCESO</h2>
						
						<form method="post" action="loginCarrito.html">
							<input type="hidden" name="url" value="./loginCarrito.jsp">
							<div class="form-group">
								<label for="username">Usuario:</label>
								<input type="text" id="username" name="usuario" class="form-control" required>
							</div>
							<div class="form-group">
								<label for="password">Contraseña:</label>
								<input type="password" id="password" name="clave" class="form-control" required>
							</div>
							
							<button type="submit" class="btn btn-primary">Iniciar sesión</button>
						</form>
						<div class="register-link">
							<p>¿Aún no tienes cuenta? <a href="registro.jsp">Regístrate</a></p>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
	<%
	} else {
	%>
		<%-- Si existe un usuario, se muestran las opciones del apartado del usuario --%>
		<%
		if ((session.getAttribute("usuario") != null) && ((Integer)session.getAttribute("usuario") > 0)) {
			response.sendRedirect("carrito.jsp");
		}
	%>
	<%
	}
	%>
    <mi-pie></mi-pie>
    <script src="js/carrito.js"></script>
    <script src="./js/mis-etiquetas.js"></script>
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.4/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>

</html>