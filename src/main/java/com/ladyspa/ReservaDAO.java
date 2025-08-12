package com.ladyspa;

import java.sql.*;
import java.util.*;

public class ReservaDAO {
    public boolean reservar(Reserva reserva) {
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "INSERT INTO reservas (usuario_id, servicio, fecha, hora) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, reserva.usuarioId);
            ps.setString(2, reserva.servicio);
            ps.setString(3, reserva.fecha);
            ps.setString(4, reserva.hora);
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            System.out.println("Error al reservar: " + e.getMessage());
            return false;
        }
    }

    public List<Reserva> obtenerTodas() {
        List<Reserva> lista = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM reservas";
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Reserva r = new Reserva();
                r.id = rs.getInt("id");
                r.usuarioId = rs.getInt("usuario_id");
                r.servicio = rs.getString("servicio");
                r.fecha = rs.getString("fecha");
                r.hora = rs.getString("hora");
                lista.add(r);
            }
        } catch (SQLException e) {
            System.out.println("Error al obtener reservas: " + e.getMessage());
        }
        return lista;
    }
}
