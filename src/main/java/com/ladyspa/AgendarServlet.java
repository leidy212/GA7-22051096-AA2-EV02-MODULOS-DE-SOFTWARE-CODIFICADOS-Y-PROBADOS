package com.ladyspa;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class AgendarServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String nombre = request.getParameter("nombre");
        String email = request.getParameter("email");
        String servicio = request.getParameter("servicio");
        String fecha = request.getParameter("fecha");
        String hora = request.getParameter("hora");
        
        try {
            UsuarioDAO usuarioDAO = new UsuarioDAO();
            Usuario usuario = usuarioDAO.buscarPorEmail(email);
            
            if (usuario == null) {
                request.setAttribute("error", "Usuario no registrado. Por favor, regístrese primero.");
                request.getRequestDispatcher("/jsp/agendar.jsp").forward(request, response);
                return;
            }
            
            Reserva reserva = new Reserva();
            reserva.usuarioId = usuario.id;
            reserva.servicio = servicio;
            reserva.fecha = fecha;
            reserva.hora = hora;
            
            ReservaDAO reservaDAO = new ReservaDAO();
            boolean exito = reservaDAO.reservar(reserva);
            
            if (exito) {
                request.setAttribute("mensaje", "¡Cita agendada exitosamente para " + fecha + " a las " + hora + "!");
            } else {
                request.setAttribute("error", "Error al agendar cita. Verifique la fecha y hora.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error de conexión a la base de datos");
        }
        
        request.getRequestDispatcher("/jsp/agendar.jsp").forward(request, response);
    }
}
