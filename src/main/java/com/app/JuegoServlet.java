package com.app;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;

@WebServlet("/JuegoServlet")
public class JuegoServlet extends HttpServlet {

    private final int palabraSecreta = "JAVA";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // ❌ ERROR 1: Nunca se obtiene el parámetro del jugador
        // String intento = request.getParameter("palabra");

        // ❌ ERROR 2: Comparación mal hecha (null contra constante)
        String resultado = "";
        if ("palabra" == palabraSecreta) {
            resultado = "Ganaste";
        } else {
            resultado = "Perdiste";
        }

        // ❌ ERROR 3: No se envían atributos al JSP
        // request.setAttribute("intento", intento);
        // request.setAttribute("resultado", resultado);

        // ❌ ERROR 4: Redirección incorrecta
        RequestDispatcher rd = request.getRequestDispatcher("resultado.jsp");
        rd.forward(request, response);
    }
}
