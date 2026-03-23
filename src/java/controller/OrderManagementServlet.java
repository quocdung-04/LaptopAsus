package controller;

import dal.OrderDAO;
import dal.OrderDetailDAO;
import dal.OrderInfoDAO;
import model.Order;
import model.OrderDetail;
import model.OrderInfo;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/manageOrders")
public class OrderManagementServlet extends HttpServlet {
    private final OrderDAO      orderDao  = new OrderDAO();
    private final OrderDetailDAO detailDao = new OrderDetailDAO();
    private final OrderInfoDAO   infoDao   = new OrderInfoDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        try {
            if (action == null || action.equals("list")) {
                // Danh sách đơn
                List<Order> orders = orderDao.getAllOrders();
                req.setAttribute("orders", orders);
                req.getRequestDispatcher("/manageOrders.jsp")
                   .forward(req, resp);

            } else if (action.equals("view")) {
                // Chi tiết đơn
                int id = Integer.parseInt(req.getParameter("id"));
                Order o = orderDao.getOrderById(id);
                List<OrderDetail> details = detailDao.getOrderDetailsByOrderId(id);
                OrderInfo info = infoDao.getByOrderId(id);

                req.setAttribute("order", o);
                req.setAttribute("details", details);
                req.setAttribute("info", info);
                req.getRequestDispatcher("/orderDetails.jsp")
                   .forward(req, resp);
            }
        } catch (SQLException e) {
            throw new ServletException("Lỗi khi xử lý đơn hàng", e);
        }
    }
}
