package bembos.config;

import java.sql.Connection;

public class PruebaConexion {

    public static void main(String[] args) {

        try {
            Connection cn = Conexion.getConnection();

            if (cn != null) {
                System.out.println("CONEXION EXITOSA");
                System.out.println("Java esta conectado con MySQL");

                cn.close();
            }

        } catch (Exception e) {

            System.out.println("ERROR DE CONEXION");
            e.printStackTrace();

        }
    }
}