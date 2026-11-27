package util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * Utility class responsible for creating and providing JDBC connections
 * to the Oracle Database XE instance used by QuizMaster Pro.
 *
 * Update the DB_URL, DB_USER and DB_PASSWORD constants below to match
 * your local Oracle XE configuration.
 */
public class DBConnection {

    // ==== UPDATE THESE VALUES TO MATCH YOUR ORACLE XE SETUP ====
    private static final String DB_DRIVER = "oracle.jdbc.driver.OracleDriver";
    private static final String DB_URL = "jdbc:oracle:thin:@localhost:1521:xe"; // service: xe (or use XEPDB1 as SID/service)
    private static final String DB_USER = "system";      // Oracle schema/user
    private static final String DB_PASSWORD = "manager";  // Oracle schema/password

    static {
        try {
            Class.forName(DB_DRIVER);
        } catch (ClassNotFoundException e) {
            System.err.println("Oracle JDBC Driver not found. Make sure ojdbc8.jar is in WEB-INF/lib.");
            e.printStackTrace();
        }
    }

    private DBConnection() {
        // prevent instantiation
    }

    /**
     * Returns a new JDBC Connection to the Oracle database.
     * Caller is responsible for closing the connection.
     */
    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
    }
}
