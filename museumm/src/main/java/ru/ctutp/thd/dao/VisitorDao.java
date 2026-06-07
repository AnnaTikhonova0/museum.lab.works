package ru.ctutp.thd.dao;

import ru.ctutp.thd.db.ConnectionManager;
import ru.ctutp.thd.model.Visitor;

import java.sql.*;
import java.util.Optional;

public class VisitorDao {

    // Поиск посетителя по имени (аналог email)
    public Optional<Visitor> findByName(String name) throws SQLException {
        String sql = "SELECT id_visitor, name, language_code, id_device FROM museum.visitors WHERE name = ?";
        try (Connection conn = ConnectionManager.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, name);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    int deviceId = rs.getInt("id_device");
                    Visitor visitor = new Visitor(
                            rs.getInt("id_visitor"),
                            rs.getString("name"),
                            rs.getString("language_code"),
                            rs.wasNull() ? null : deviceId
                    );
                    return Optional.of(visitor);
                }
            }
        }
        return Optional.empty();
    }
}