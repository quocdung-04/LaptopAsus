package dal;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.CartItem;
import model.Order;

public class OrderDAO extends DBContext {

    // ================= SQL Statements =================
    private static final String INSERT_ORDER = 
        "INSERT INTO Orders (UserID, OrderDate, TotalAmount, Status) " +
        "OUTPUT INSERTED.OrderID " +
        "VALUES (?, GETDATE(), ?, ?)";

    private static final String INSERT_ORDER_DETAIL = 
        "INSERT INTO OrderDetails (OrderID, ProductID, Quantity, UnitPrice) " +
        "VALUES (?, ?, ?, ?)";

    private static final String SELECT_BY_USER = 
        "SELECT OrderID, UserID, OrderDate, TotalAmount, Status " +
        "FROM Orders WHERE UserID = ? ORDER BY OrderDate DESC";

    private static final String SELECT_ALL = 
        "SELECT OrderID, UserID, OrderDate, TotalAmount, Status " +
        "FROM Orders ORDER BY OrderDate DESC";

    // ================= Mapping Helpers =================
    private Order mapOrder(ResultSet rs) throws SQLException {
        Order o = new Order();
        o.setOrderID(rs.getInt("OrderID"));
        o.setUserID(rs.getInt("UserID"));
        o.setOrderDate(rs.getTimestamp("OrderDate"));
        o.setTotalAmount(rs.getDouble("TotalAmount"));
        o.setStatus(rs.getString("Status"));
        return o;
    }

    // ================= Public Methods =================

    /**
     * Tạo mới một Order và các OrderDetails tương ứng.
     * Nếu thành công trả về orderId, ngược lại ném SQLException.
     */
    public int createOrder(int userId, List<CartItem> cartItems) throws SQLException {
        int orderId = -1;
        double total = cartItems.stream()
                                .mapToDouble(i -> i.getQuantity() * i.getProduct().getPrice())
                                .sum();

        // Bắt đầu transaction
        c.setAutoCommit(false);
        try (PreparedStatement psOrder = c.prepareStatement(INSERT_ORDER)) {
            psOrder.setInt(1, userId);
            psOrder.setDouble(2, total);
            psOrder.setString(3, "Pending");

            try (ResultSet rs = psOrder.executeQuery()) {
                if (rs.next()) {
                    orderId = rs.getInt(1);
                } else {
                    throw new SQLException("Không lấy được OrderID sau khi insert Orders.");
                }
            }
        }

        // Thêm chi tiết OrderDetails
        try (PreparedStatement psDetail = c.prepareStatement(INSERT_ORDER_DETAIL)) {
            for (CartItem item : cartItems) {
                psDetail.setInt(1, orderId);
                psDetail.setInt(2, item.getProduct().getProductID());
                psDetail.setInt(3, item.getQuantity());
                psDetail.setDouble(4, item.getProduct().getPrice());
                psDetail.addBatch();
            }
            psDetail.executeBatch();
        }

        c.commit();
        c.setAutoCommit(true);
        return orderId;
    }

    /**
     * Lấy danh sách Orders của một user.
     */
    public List<Order> getOrdersByUserId(int userId) {
        List<Order> list = new ArrayList<>();
        try (PreparedStatement ps = c.prepareStatement(SELECT_BY_USER)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapOrder(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    /**
     * Lấy toàn bộ Orders (dành cho admin).
     */
    public List<Order> getAllOrders() {
        List<Order> list = new ArrayList<>();
        try (PreparedStatement ps = c.prepareStatement(SELECT_ALL);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(mapOrder(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
    public Order getOrderById(int id) throws SQLException {
  String sql = "SELECT OrderID, UserID, OrderDate, TotalAmount, Status FROM Orders WHERE OrderID=?";
  try (PreparedStatement ps = c.prepareStatement(sql)) {
    ps.setInt(1, id);
    try (ResultSet rs = ps.executeQuery()) {
      if (rs.next()) return mapOrder(rs);
    }
  }
  return null;
}

}
