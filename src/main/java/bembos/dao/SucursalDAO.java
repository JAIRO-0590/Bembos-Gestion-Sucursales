package bembos.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import bembos.config.Conexion;
import bembos.model.Sucursal;

public class SucursalDAO {

  
    public boolean registrar(Sucursal s) {
        String sql = "INSERT INTO sucursal "
            + "(nombre, region, provincia, distrito, direccion, gerente, dni_gerente, estado) "
            + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection cn = Conexion.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setString(1, s.getNombre());
            ps.setString(2, s.getRegion());
            ps.setString(3, s.getProvincia());
            ps.setString(4, s.getDistrito());
            ps.setString(5, s.getDireccion());
            ps.setString(6, s.getGerente());
            ps.setString(7, s.getDniGerente());
            ps.setBoolean(8, s.isEstado());

            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    
    public List<Sucursal> listar() {
        List<Sucursal> lista = new ArrayList<>();
        String sql = "SELECT * FROM sucursal ORDER BY id_sucursal DESC";

        try (Connection cn = Conexion.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Sucursal s = new Sucursal();
                s.setIdSucursal(rs.getInt("id_sucursal"));
                s.setNombre(rs.getString("nombre"));
                s.setRegion(rs.getString("region"));
                s.setProvincia(rs.getString("provincia"));
                s.setDistrito(rs.getString("distrito"));
                s.setDireccion(rs.getString("direccion"));
                Timestamp fecha = rs.getTimestamp("fecha_registro");
                if (fecha != null) s.setFechaRegistro(fecha.toLocalDateTime());
                s.setGerente(rs.getString("gerente"));
                s.setDniGerente(rs.getString("dni_gerente"));
                s.setEstado(rs.getBoolean("estado"));
                lista.add(s);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }
}
