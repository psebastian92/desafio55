<%@ page contentType="text/html; charset=UTF-8" language="java"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Adivina la palabra</title>
<!-- ❌ ERROR 1: No se vincula CSS -->
</head>
<body>
	<h2>¿Cuál es la palabra secreta?</h2>

	<!-- ❌ ERROR 2: Mal action, no apunta al sitio correcto-->
	<form action="Juego" method="get">

		<label>Ingrese la palabra secreta: </label>
		<!-- ❌ ERROR 3: Input no guarda la palabra escrita por usuario -->
		<input type="text">

		<button type="submit">Probar</button>
	</form>
</body>
</html>
