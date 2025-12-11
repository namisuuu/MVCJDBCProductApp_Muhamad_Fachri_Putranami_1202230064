package models;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class Product {

    private int id;
    private String name;
    private String category;
    private double price;
    private int stock;
    private String description;

    // === Constructors ===
    public Product() {}

    public Product(int id, String name, String category, double price, int stock, String description) {
        this.id = id;
        this.name = name;
        this.category = category;
        this.price = price;
        this.stock = stock;
        this.description = description;
    }

    // === Getters & Setters ===
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }

    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }

    public int getStock() { return stock; }
    public void setStock(int stock) { this.stock = stock; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    // === Convert ResultSet → Product ===
    public static Product toModel(ResultSet rs) throws SQLException {
        Product p = new Product();
        p.setId(rs.getInt("id"));
        p.setName(rs.getString("name"));
        p.setCategory(rs.getString("category"));
        p.setPrice(rs.getDouble("price"));
        p.setStock(rs.getInt("stock"));
        p.setDescription(rs.getString("description"));
        return p;
    }

    // === GET all ===
    public static List<Product> get(DBConnection db) throws SQLException {
        String sql = "SELECT id, name, category, price, stock, description FROM products ORDER BY id";

        try (Connection conn = db.connect();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            List<Product> list = new ArrayList<>();
            while (rs.next()) list.add(toModel(rs));
            return list;
        }
    }

    // === FIND by ID ===
    public static Product find(DBConnection db, int id) throws SQLException {
        String sql = "SELECT id, name, category, price, stock, description FROM products WHERE id=" + id;

        try (Connection conn = db.connect();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            return rs.next() ? toModel(rs) : null;
        }
    }

    // === INSERT ===
    public static Product insert(DBConnection db, Product p) throws SQLException {

        String name = esc(p.getName());
        String category = esc(p.getCategory());
        String desc = esc(p.getDescription());

        String sql = "INSERT INTO products(name, category, price, stock, description) VALUES (" +
                "'" + name + "', '" + category + "', " + p.getPrice() + ", " + p.getStock() + ", " +
                (desc == null ? "NULL" : "'" + desc + "'") +
                ")";

        try (Connection conn = db.connect();
             Statement stmt = conn.createStatement()) {

            conn.setAutoCommit(false);
            stmt.executeUpdate(sql);

            // Ambil ID terakhir (SQLite)
            try (ResultSet rs = stmt.executeQuery("SELECT last_insert_rowid() AS id")) {
                if (rs.next()) p.setId(rs.getInt("id"));
            }

            conn.commit();
            return p;

        } catch (SQLException e) {
            throw e;
        }
    }

    // === UPDATE ===
    public static boolean update(DBConnection db, Product p) throws SQLException {

        String name = esc(p.getName());
        String category = esc(p.getCategory());
        String desc = esc(p.getDescription());

        String sql = "UPDATE products SET " +
                "name='" + name + "', " +
                "category='" + category + "', " +
                "price=" + p.getPrice() + ", " +
                "stock=" + p.getStock() + ", " +
                "description=" + (desc == null ? "NULL" : "'" + desc + "'") +
                " WHERE id=" + p.getId();

        try (Connection conn = db.connect();
             Statement stmt = conn.createStatement()) {

            conn.setAutoCommit(false);
            int affected = stmt.executeUpdate(sql);
            conn.commit();

            return affected > 0;
        }
    }

    // === DELETE ===
    public static boolean delete(DBConnection db, int id) throws SQLException {
        String sql = "DELETE FROM products WHERE id=" + id;

        try (Connection conn = db.connect();
             Statement stmt = conn.createStatement()) {

            conn.setAutoCommit(false);
            int affected = stmt.executeUpdate(sql);
            conn.commit();

            return affected > 0;
        }
    }

    // === Escape helper ===
    private static String esc(String s) {
        if (s == null) return null;
        return s.replace("'", "''");
    }

    // === Convert row to List<Object> ===
    public static List<Object> toRow(ResultSet rs, int columnCount) throws SQLException {
        List<Object> row = new ArrayList<>(columnCount);
        for (int i = 1; i <= columnCount; i++) {
            row.add(rs.getObject(i));
        }
        return row;
    }

    public static List<List<Object>> query(DBConnection db, String sql) throws SQLException {
        try (Connection conn = db.connect();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            List<List<Object>> rows = new ArrayList<>();
            int col = rs.getMetaData().getColumnCount();

            while (rs.next()) rows.add(toRow(rs, col));
            return rows;
        }
    }

    // === Convert query → List<Product> ===
    public static List<Product> queryToModels(DBConnection db, String sql) throws SQLException {
        try (Connection conn = db.connect();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            List<Product> list = new ArrayList<>();
            while (rs.next()) list.add(toModel(rs));
            return list;
        }
    }

}
