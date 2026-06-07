package ru.ctutp.thd.dao;

import ru.ctutp.thd.db.ConnectionManager;
import ru.ctutp.thd.model.DigitalTwin;

import java.sql.*;
import java.util.List;

public class DigitalTwinDao {

    // Batch-вставка нескольких двойников
    public int[] batchInsert(List<DigitalTwin> twins) throws SQLException {
        String sql = "INSERT INTO museum.digital_twins (content_type, file_link, id_exhibit, language_code) VALUES (?, ?, ?, ?)";
        try (Connection conn = ConnectionManager.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            conn.setAutoCommit(false);
            for (DigitalTwin twin : twins) {
                ps.setString(1, twin.getContentType());
                ps.setString(2, twin.getFileLink());
                if (twin.getExhibitId() == null) {
                    ps.setNull(3, Types.INTEGER);
                } else {
                    ps.setInt(3, twin.getExhibitId());
                }
                ps.setString(4, twin.getLanguageCode());
                ps.addBatch();
            }
            int[] result = ps.executeBatch();
            conn.commit();
            return result;
        }
    }
}