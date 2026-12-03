
package bembos.config;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Conexion {

    private static final String URL =
        "jdbc:mysql://localhost:3306/bembos_db?useSSL=false&serverTimezone=America/Lima&allowPublicKeyRetrieval=true";

    private static final String USUARIO = "root";

  
    private static final String CLAVE = "";

    public static Connection getConnection() throws SQLException {

        try {
           
            Class.forName("com.mysql.cj.jdbc.Driver");

            return DriverManager.getConnection(URL, USUARIO, CLAVE);

        } catch (ClassNotFoundException e) {
            throw new SQLException(
                "No se encontró el controlador MySQL JDBC.", e
            );
        }
    }
}
