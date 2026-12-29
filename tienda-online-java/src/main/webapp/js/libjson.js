function invokeScript(divid) {
	var scriptObj = divid.getElementsByTagName("SCRIPT");
	var len = scriptObj.length;
	for (var i = 0; i < len; i++) {
		var scriptText = scriptObj[i].text;
		var scriptFile = scriptObj[i].src
		var scriptTag = document.createElement("SCRIPT");
		if ((scriptFile != null) && (scriptFile != "")) {
			scriptTag.src = scriptFile;
		}
		scriptTag.text = scriptText;
		if (!document.getElementsByTagName("HEAD")[0]) {
			document.createElement("HEAD").appendChild(scriptTag)
		}
		else {
			document.getElementsByTagName("HEAD")[0].appendChild(scriptTag);
		}
	}
}

function nuevaConexion() {
	var xmlhttp = false;
	try {
		xmlhttp = new ActiveXObject("Msxml2.XMLHTTP");
	}
	catch (e) {
		try {
			xmlhttp = new ActiveXObject("Microsoft.XMLHTTP");
		}
		catch (E) {
			xmlhttp = false;
		}
	}
	if (!xmlhttp && typeof XMLHttpRequest != 'undefined') {
		xmlhttp = new XMLHttpRequest();
	}
	return xmlhttp;
}

 

function EnviarCarrito(url, capa, valores) {
    console.log("JSON enviado al servidor:", JSON.stringify(valores));
    var contenido = document.getElementById(capa);
	if (!contenido) {
        console.error("El elemento con el id '" + capa + "' no fue encontrado.");
        return;
    }
    conexion = nuevaConexion();
    conexion.open("POST", url, true);
    conexion.onreadystatechange = function () {
        if ((conexion.readyState == 4) && (conexion.status == 200)) {
            // Manejar la respuesta del servidor
            var responseText = conexion.responseText;
            if (responseText.trim() === "success") {
                // Redirigir a la página de resguardo si la respuesta es 'success'
                window.location.href = "/resguardo.jsp";
            } else {
                // Manejar otros casos de respuesta del servidor si es necesario
                contenido.innerHTML = responseText;
                invokeScript(document.getElementById(capa));
            }
        }
    }
    conexion.setRequestHeader('Content-Type', 'application/json; charset=utf-8');
    conexion.send(JSON.stringify(valores));
}
