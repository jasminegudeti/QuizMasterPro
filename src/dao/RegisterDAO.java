package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import model.User;
import util.DBConnection;

/**
 * Data Access Object responsible for user registration related database
 * operations (duplicate-email checks and inserting new users).
 */
public class RegisterDAO {

    /**
     * Checks whether a user with the given email already exists.
     */
    public boolean isEmailExists(String email) {
        String sql = "SELECT ID FROM USERS WHERE EMAIL = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Inserts a new user record into the USERS table.
     *
     * @return true if the insert succeeded.
     */
    public boolean registerUser(User user) {
        String sql = "INSERT INTO USERS (ID, NAME, EMAIL, PASSWORD) VALUES (USERS_SEQ.NEXTVAL, ?, ?, ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, user.getName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPassword());

            int rows = ps.executeUpdate();
            return rows > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
