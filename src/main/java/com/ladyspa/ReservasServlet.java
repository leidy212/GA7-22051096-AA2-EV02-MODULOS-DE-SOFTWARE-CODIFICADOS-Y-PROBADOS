package com.ladyspa;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.*;

public class ReservasServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ReservaDAO reservaDAO = new ReservaDAO();
        UsuarioDAO usuarioDAO = new UsuarioDAO();
        List<Reserva> reservas = reservaDAO.obtenerTodas();
        List<String> reservasInfo = new ArrayList<>();
        for (Reserva r : reservas) {
            Usuario u = usuarioDAO.obtenerPorId(r.usuarioId);
            String nombre = (u != null) ? u.nombre : "Desconocido";
            reservasInfo.add(r.fecha + " - " + r.hora + " - " + nombre + " - " + r.servicio);
        }
        request.setAttribute("reservasInfo", reservasInfo);
        request.getRequestDispatcher("/jsp/agendar.jsp").forward(request, response);
    }
}
