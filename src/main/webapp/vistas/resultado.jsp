<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Resultado</title>
</head>
<body>
  <h2>Resultado del intento</h2>

  <!-- ❌ ERROR 1: No se obtienen nunca los atributos del servlet -->
   <!-- ❌ ERROR 2: No se castean los atributos, solo se crean listas vacías -->
  <%
    List<String> intentos = new ArrayList<>();
    List<String> resultados = new ArrayList<>();
  %>

  <!-- ❌ ERROR 3: Siempre muestra las listas vacías -->
  <p>Intentos realizados: <%= intentos.size() %></p>
  <p>Último resultado: <%= resultados %></p>

  <!-- ❌ ERROR 4: Bucle for sin contenido útil -->
  <ul>
    <%
      for (int i = 0; i < intentos.size(); i++) {
    %>
        <li>??? - ???</li>
    <%
      }
    %>
  </ul>

  <!-- ❌ ERROR 5: Link incorrecto -->
  <a href="index.jsp">Volver a intentar</a>
</body>
</html>
