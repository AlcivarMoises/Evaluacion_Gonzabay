<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.*"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Pide la comida más sana a domicilio</title>
    <link rel="stylesheet" href="estilo.css">
</head>

<body>

<div class="container">

    <h2>Pide la comida más sana a domicilio</h2>

    <form method="post">

        <div class="grid">

            <!-- COMIDAS -->
            <div class="card">
                <img src="img/imagen4">
                <p>Hamburguesa vegetariana</p>
                <input type="number" name="hamburguesa" min="0" value="0">
            </div>

            <div class="card">
                <img src="img/imagen3">
                <p>Pasta al pesto</p>
                <input type="number" name="pasta" min="0" value="0">
            </div>

            <div class="card">
                <img src="img/imagen2">
                <p>Pizza caprese</p>
                <input type="number" name="pizza" min="0" value="0">
            </div>

            <div class="card">
                <img src="img/imagen1">
                <p>Quinoa con verdura</p>
                <input type="number" name="quinoa" min="0" value="0">
            </div>

            <!-- BEBIDAS -->
            <div class="card">
                <img src="img/imagen5">
                <p>Agua</p>
                <input type="number" name="agua" min="0" value="0">
            </div>

            <div class="card">
                <img src="img/imagen6">
                <p>Cerveza</p>
                <input type="number" name="cerveza" min="0" value="0">
            </div>

            <div class="card">
                <img src="img/imagen7">
                <p>Refresco</p>
                <input type="number" name="refresco" min="0" value="0">
            </div>

        </div>

        <button class="btn" type="submit">Hacer pedido</button>
    </form>

<%
    if ("POST".equalsIgnoreCase(request.getMethod())) {

        int quinoa = Integer.parseInt(request.getParameter("quinoa"));
        int pizza = Integer.parseInt(request.getParameter("pizza"));
        int pasta = Integer.parseInt(request.getParameter("pasta"));
        int hamburguesa = Integer.parseInt(request.getParameter("hamburguesa"));
        int agua = Integer.parseInt(request.getParameter("agua"));
        int cerveza = Integer.parseInt(request.getParameter("cerveza"));
        int refresco = Integer.parseInt(request.getParameter("refresco"));

        double total =
            quinoa * 6.95 +
            pizza * 5.50 +
            pasta * 4.90 +
            hamburguesa * 6.20 +
            agua * 1.00 +
            cerveza * 1.50 +
            refresco * 1.40;

        String resumen = "";
        if (hamburguesa > 0) resumen += "Hamburguesa x " + hamburguesa + "<br>";
        if (pasta > 0) resumen += "Pasta x " + pasta + "<br>";
        if (pizza > 0) resumen += "Pizza x " + pizza + "<br>";
        if (quinoa > 0) resumen += "Quinoa x " + quinoa + "<br>";
        if (agua > 0) resumen += "Agua x " + agua + "<br>";
        if (cerveza > 0) resumen += "Cerveza x " + cerveza + "<br>";
        if (refresco > 0) resumen += "Refresco x " + refresco + "<br>";

        resumen += "<strong>Total:</strong> " + String.format("%.2f", total) + " €";

        List<String> historial = (List<String>) session.getAttribute("historial");
        if (historial == null) historial = new ArrayList<>();
        historial.add(resumen);
        session.setAttribute("historial", historial);
%>

    <div class="resultado">
        <h3>Pedido actual</h3>
        <p><%= resumen %></p>
    </div>

<%
    }

    List<String> historial = (List<String>) session.getAttribute("historial");
    if (historial != null && !historial.isEmpty()) {
%>

    <div class="historial">
        <h3>Historial de pedidos</h3>
        <%
            int i = 1;
            for (String p : historial) {
        %>
            <p><strong>Pedido <%= i++ %>:</strong><br><%= p %></p>
            <hr>
        <%
            }
        %>
    </div>

<%
    }
%>

</div>

</body>
</html>
