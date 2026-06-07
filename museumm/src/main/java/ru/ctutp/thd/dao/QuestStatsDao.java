package ru.ctutp.thd.dao;

import ru.ctutp.thd.db.ConnectionManager;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;

public class QuestStatsDao {

    public void printQuestStatistics() throws Exception {
        String sql = """
            SELECT q.title, COUNT(qp.id_quest) AS cnt
            FROM museum.quests q
            LEFT JOIN museum.quest_passing qp ON q.id_quest = qp.id_quest
            GROUP BY q.id_quest, q.title
            ORDER BY cnt DESC
        """;
        try (Connection conn = ConnectionManager.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            System.out.println("Статистика по квестам:");
            while (rs.next()) {
                System.out.println("  " + rs.getString("title") + " -> " + rs.getInt("cnt") + " прохождений");
            }
        }
    }
}