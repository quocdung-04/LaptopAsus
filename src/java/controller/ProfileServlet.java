package controller;

import model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        // Bảo vệ: chỉ cho phép khi đã login
        HttpSession session = req.getSession(false);
        User user = session != null ? (User) session.getAttribute("user") : null;
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp?returnUrl=/profile");
            return;
        }
        // Forward sang profile.jsp
        req.setAttribute("user", user);
        req.getRequestDispatcher("/views/profile.jsp")
           .forward(req, resp);
    }
}
