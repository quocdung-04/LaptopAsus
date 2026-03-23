package dal;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.Product;

public class ProductDAO extends DBContext {
    private static final String SQL_INSERT =
        "INSERT INTO Products (ProductName, Description, Price, Stock, ImageUrl, Brand, CreatedAt) " +
        "VALUES (?, ?, ?, ?, ?, ?, ?)";
    private static final String SQL_UPDATE =
        "UPDATE Products SET ProductName = ?, Description = ?, Price = ?, Stock = ?, ImageUrl = ?, Brand = ?, CreatedAt = ? " +
        "WHERE ProductID = ?";
    private static final String SQL_DELETE = "DELETE FROM Products WHERE ProductID = ?";
    private static final String SQL_SEARCH_BY_NAME =
        "SELECT * FROM Products WHERE ProductName LIKE ?";

    public List<Product> getAllProducts() throws SQLException {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT * FROM Products";
        try (PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(mapProduct(rs));
            }
        }
        return list;
    }

    public Product getProductById(int id) throws SQLException {
        String sql = "SELECT * FROM Products WHERE ProductID = ?";
        try (PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapProduct(rs);
                }
            }
        }
        return null;
    }

    public List<Product> searchByName(String keyword) throws SQLException {
        List<Product> list = new ArrayList<>();
        try (PreparedStatement ps = c.prepareStatement(SQL_SEARCH_BY_NAME)) {
            ps.setString(1, "%" + keyword + "%");
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapProduct(rs));
                }
            }
        }
        return list;
    }

    public boolean insertProduct(Product p) throws SQLException {
        try (PreparedStatement ps = c.prepareStatement(SQL_INSERT)) {
            ps.setString(1, p.getProductName());
            ps.setString(2, p.getDescription());
            ps.setDouble(3, p.getPrice());
            ps.setInt(4, p.getStock());
            ps.setString(5, p.getImageUrl());
            ps.setString(6, p.getBrand());
            ps.setTimestamp(7, new Timestamp(p.getCreatedAt().getTime()));
            return ps.executeUpdate() > 0;
        }
    }

    public boolean updateProduct(Product p) throws SQLException {
        try (PreparedStatement ps = c.prepareStatement(SQL_UPDATE)) {
            ps.setString(1, p.getProductName());
            ps.setString(2, p.getDescription());
            ps.setDouble(3, p.getPrice());
            ps.setInt(4, p.getStock());
            ps.setString(5, p.getImageUrl());
            ps.setString(6, p.getBrand());
            ps.setTimestamp(7, new Timestamp(p.getCreatedAt().getTime()));
            ps.setInt(8, p.getProductID());
            return ps.executeUpdate() > 0;
        }
    }

    public boolean deleteProduct(int id) throws SQLException {
        try (PreparedStatement ps = c.prepareStatement(SQL_DELETE)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }

    private Product mapProduct(ResultSet rs) throws SQLException {
        return new Product(
            rs.getInt("ProductID"),
            rs.getString("ProductName"),
            rs.getString("Description"),
            rs.getDouble("Price"),
            rs.getInt("Stock"),
            rs.getString("ImageUrl"),
            rs.getString("Brand"),
            rs.getTimestamp("CreatedAt")
        );
    }
}
