package ru.ctutp.thd.dao;

import ru.ctutp.thd.db.ConnectionManager;
import ru.ctutp.thd.model.Language;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

public class LanguageDao {

    // CREATE
    public void insert(Language lang) throws SQLException {
        String sql = "INSERT INTO museum.languages (code, name) VALUES (?, ?)";
        try (Connection conn = ConnectionManager.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, lang.getCode());
            ps.setString(2, lang.getName());
            ps.executeUpdate();
        }
    }

    // READ all
    public List<Language> findAll() throws SQLException {
        String sql = "SELECT code, name FROM museum.languages ORDER BY code";
        List<Language> list = new ArrayList<>();
        try (Connection conn = ConnectionManager.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                list.add(new Language(rs.getString("code"), rs.getString("name")));
            }
        }
        return list;
    }

    // READ by code
    public Optional<Language> findByCode(String code) throws SQLException {
        String sql = "SELECT code, name FROM museum.languages WHERE code = ?";
        try (Connection conn = ConnectionManager.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, code);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return Optional.of(new Language(rs.getString("code"), rs.getString("name")));
                }
            }
        }
        return Optional.empty();
    }

    // UPDATE
    public void update(Language lang) throws SQLException {
        String sql = "UPDATE museum.languages SET name = ? WHERE code = ?";
        try (Connection conn = ConnectionManager.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, lang.getName());
            ps.setString(2, lang.getCode());
            ps.executeUpdate();
        }
    }

    // DELETE
    public boolean delete(String code) throws SQLException {
        String sql = "DELETE FROM museum.languages WHERE code = ?";
        try (Connection conn = ConnectionManager.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, code);
            return ps.executeUpdate() > 0;
        }
    }
}