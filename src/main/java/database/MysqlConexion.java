
package database;

import java.sql.Connection;
import java.sql.DriverManager;

public class MysqlConexion {

    public static Connection getConexion() {

        Connection con = null;

        try {
            Class.forName("org.mariadb.jdbc.Driver");

            con = DriverManager.getConnection(
                "jdbc:mariadb://localhost:3306/bd_bembos",
                "root",
                ""
            );

        } catch (Exception e) {
            System.out.println("Error de conexion: " + e.getMessage());
        }

        return con;
    }
}
