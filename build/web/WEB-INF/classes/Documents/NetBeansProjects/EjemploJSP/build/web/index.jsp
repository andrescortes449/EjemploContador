<%-- 
    Document   : index
    Created on : 16/08/2025, 7:26:17 p. m.
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    // Recuperar el contador desde la sesión
    Integer contador = (Integer) session.getAttribute("contador");

    if (contador == null) {
        contador = 0; // inicializar
    }

    // Si el botón fue presionado, incrementar
    String accion = request.getParameter("accion");
    if ("sumar".equals(accion)) {
        contador++;
    }

    // Guardar el contador en sesión
    session.setAttribute("contador", contador);
%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Boton contador</title>
    </head>
    <body>
       <body>
    <h2>Botón contador en JSP</h2>
    <p>Valor actual del contador: <b><%= contador %></b></p>

    <form method="post">
        <button type="submit" name="accion" value="sumar">Incrementar contador</button>
    </form>
</body>
    </body>
</html>
