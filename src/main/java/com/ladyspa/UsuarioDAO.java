package com.ladyspa;

import java.sql.*;
import java.util.*;

public class UsuarioDAO {
    public boolean registrar(Usuario usuario) {
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "INSERT INTO usuarios (nombre, email, telefono, password) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, usuario.nombre);
            ps.setString(2, usuario.email);
            ps.setString(3, usuario.telefono);
            ps.setString(4, usuario.password);
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            System.out.println("Error al registrar: " + e.getMessage());
            return false;
        }
    }

    public Usuario login(String email, String password) {
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM usuarios WHERE email=? AND password=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, email);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Usuario u = new Usuario();
                u.id = rs.getInt("id");
                u.nombre = rs.getString("nombre");
                u.email = rs.getString("email");
                u.telefono = rs.getString("telefono");
                u.password = rs.getString("password");
                return u;
            }
        } catch (SQLException e) {
            System.out.println("Error en login: " + e.getMessage());
        }
        return null;
    }

    public Usuario obtenerPorId(int id) {
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM usuarios WHERE id=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Usuario u = new Usuario();
                u.id = rs.getInt("id");
                u.nombre = rs.getString("nombre");
                u.email = rs.getString("email");
                u.telefono = rs.getString("telefono");
                u.password = rs.getString("password");
                return u;
            }
        } catch (SQLException e) {
            System.out.println("Error al obtener usuario por id: " + e.getMessage());
        }
        return null;
    }

    public Usuario buscarPorEmail(String email) {
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM usuarios WHERE email=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Usuario u = new Usuario();
                u.id = rs.getInt("id");
                u.nombre = rs.getString("nombre");
                u.email = rs.getString("email");
                u.telefono = rs.getString("telefono");
                u.password = rs.getString("password");
                return u;
            }
        } catch (SQLException e) {
            System.out.println("Error al buscar usuario por email: " + e.getMessage());
        }
        return null;
    }

    public List<Usuario> obtenerTodos() {
        List<Usuario> lista = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM usuarios";
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Usuario u = new Usuario();
                u.id = rs.getInt("id");
                u.nombre = rs.getString("nombre");
                u.email = rs.getString("email");
                u.telefono = rs.getString("telefono");
                u.password = rs.getString("password");
                lista.add(u);
            }
        } catch (SQLException e) {
            System.out.println("Error al obtener usuarios: " + e.getMessage());
        }
        return lista;
    }
}
