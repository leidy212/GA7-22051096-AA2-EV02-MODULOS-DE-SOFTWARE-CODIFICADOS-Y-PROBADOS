package com.ladyspa;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class RegistroServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String nombre = request.getParameter("nombre");
        String email = request.getParameter("email");
        String telefono = request.getParameter("telefono");
        String password = request.getParameter("password");
        
        try {
            Usuario usuario = new Usuario();
            usuario.nombre = nombre;
            usuario.email = email;
            usuario.telefono = telefono;
            usuario.password = password;
            
            UsuarioDAO dao = new UsuarioDAO();
            boolean exito = dao.registrar(usuario);
            if (exito) {
                request.setAttribute("mensaje", "¡Registro exitoso! Ya puedes iniciar sesión.");
                request.getRequestDispatcher("/jsp/login.jsp").forward(request, response);
            } else {
                request.setAttribute("error", "Error en el registro. El email ya existe o hay un problema de conexión.");
                request.getRequestDispatcher("/jsp/registro.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error de conexión a la base de datos");
            request.getRequestDispatcher("/jsp/registro.jsp").forward(request, response);
        }
    }
}
