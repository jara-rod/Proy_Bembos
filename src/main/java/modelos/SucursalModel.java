
package modelos;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import database.MysqlConexion;
import entidades.Sucursal;
import interfaces.SucursalInterface;

public class SucursalModel implements SucursalInterface {

    @Override
    public int registrar(Sucursal sucursal) {

        int resultado = 0;

        String sql = "INSERT INTO sucursal "
                + "(nombre, region, provincia, distrito, "
                + "direccion, fecha_registro, gerente, "
                + "dni_gerente, estado) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = MysqlConexion.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, sucursal.getNombre());
            ps.setString(2, sucursal.getRegion());
            ps.setString(3, sucursal.getProvincia());
            ps.setString(4, sucursal.getDistrito());
            ps.setString(5, sucursal.getDireccion());
            ps.setDate(6, sucursal.getFechaRegistro());
            ps.setString(7, sucursal.getGerente());
            ps.setString(8, sucursal.getDniGerente());
            ps.setBoolean(9, sucursal.isEstado());

            resultado = ps.executeUpdate();

        } catch (Exception e) {
            System.out.println("Error al registrar: " 
                    + e.getMessage());
        }

        return resultado;
    }

    @Override
    public List<Sucursal> listar() {

        List<Sucursal> lista = new ArrayList<>();

        String sql = "SELECT * FROM sucursal "
                + "ORDER BY id_sucursal DESC";

        try (Connection con = MysqlConexion.getConexion();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Sucursal sucursal = new Sucursal();

                sucursal.setIdSucursal(
                        rs.getInt("id_sucursal"));
                sucursal.setNombre(
                        rs.getString("nombre"));
                sucursal.setRegion(
                        rs.getString("region"));
                sucursal.setProvincia(
                        rs.getString("provincia"));
                sucursal.setDistrito(
                        rs.getString("distrito"));
                sucursal.setDireccion(
                        rs.getString("direccion"));
                sucursal.setFechaRegistro(
                        rs.getDate("fecha_registro"));
                sucursal.setGerente(
                        rs.getString("gerente"));
                sucursal.setDniGerente(
                        rs.getString("dni_gerente"));
                sucursal.setEstado(
                        rs.getBoolean("estado"));

                lista.add(sucursal);
            }

        } catch (Exception e) {
            throw new IllegalStateException(
                    "Error al listar sucursales", e);
        }

        return lista;
    }
}
