package ru.ctutp.thd.dao;

import ru.ctutp.thd.db.ConnectionManager;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class QuestPassingDao {

    public void registerQuestPassing(int visitorId, int questId, String answers) throws SQLException {
        String checkSql = "SELECT COUNT(*) FROM museum.quest_passing WHERE id_visitor = ? AND id_quest = ?";
        String insertSql = "INSERT INTO museum.quest_passing (id_visitor, id_quest, passing_date, answers) VALUES (?, ?, NOW(), ?)";

        try (Connection conn = ConnectionManager.getConnection()) {
            conn.setAutoCommit(false);

            // Проверяем, не проходил ли уже
            try (PreparedStatement ps = conn.prepareStatement(checkSql)) {
                ps.setInt(1, visitorId);
                ps.setInt(2, questId);
                try (ResultSet rs = ps.executeQuery()) {
                    rs.next();
                    if (rs.getInt(1) > 0) {
                        conn.rollback();
                        throw new SQLException("Посетитель уже проходил этот квест!");
                    }
                }
            }

            // Вставляем
            try (PreparedStatement ps = conn.prepareStatement(insertSql)) {
                ps.setInt(1, visitorId);
                ps.setInt(2, questId);
                ps.setString(3, answers);
                ps.executeUpdate();
            }

            conn.commit();
            System.out.println("Прохождение квеста зарегистрировано!");
        }
    }
}