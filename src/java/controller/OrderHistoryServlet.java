package controller;

import dal.OrderHistoryDAO;
import model.OrderHistoryEntry;
import model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/ordersHistory")
public class OrderHistoryServlet extends HttpServlet {
    private final OrderHistoryDAO historyDAO = new OrderHistoryDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        User user = session != null ? (User) session.getAttribute("user") : null;
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp?returnUrl=/ordersHistory");
            return;
        }

        try {
            List<OrderHistoryEntry> history = historyDAO.getHistoryByUsername(user.getUsername());
            req.setAttribute("orders", history);
            // Forward tới JSP ở gốc, không phải /views/
            req.getRequestDispatcher("/ordersHistory.jsp")
               .forward(req, resp);
        } catch (Exception e) {
            throw new ServletException("Không lấy được lịch sử mua hàng", e);
        }
    }
}
