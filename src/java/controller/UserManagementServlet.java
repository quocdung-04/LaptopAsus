package controller;

import dal.UserDAO;
import model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/manageUsers")
public class UserManagementServlet extends HttpServlet {

    private final UserDAO dao = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        try {
            switch (action == null ? "list" : action) {
                case "new":
                    req.getRequestDispatcher("users.jsp").forward(req, resp);
                    break;
                case "edit":
                    int id = Integer.parseInt(req.getParameter("id"));
                    User u = dao.getUserByLoginId(action, action); // or add getById
                    // For simplicity, reuse search by id:
                    List<User> single = dao.searchByName("");
                    // better implement getById
                    req.setAttribute("user", u);
                    req.getRequestDispatcher("users.jsp").forward(req, resp);
                    break;
                case "promote":
                    int promoteId = Integer.parseInt(req.getParameter("id"));
                    User userToPromote = dao.getById(promoteId);
                    if (userToPromote != null) {
                        userToPromote.setRole("admin");
                        dao.update(userToPromote);
                    }
                    resp.sendRedirect(req.getContextPath() + "/manageUsers");
                    break;

                case "delete":
                    int delId = Integer.parseInt(req.getParameter("id"));
                    dao.delete(delId);
                    resp.sendRedirect(req.getContextPath() + "/manageUsers");
                    break;
                case "list":
                default:
                    String kw = req.getParameter("kw");
                    List<User> list = (kw != null && !kw.isBlank())
                            ? dao.searchByName(kw)
                            : dao.getAll();
                    req.setAttribute("users", list);
                    req.getRequestDispatcher("users.jsp").forward(req, resp);
                    break;
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String idStr = req.getParameter("userID");
        User u = new User();
        if (idStr != null && !idStr.isBlank()) {
            u.setUserID(Integer.parseInt(idStr));
        }
        u.setUsername(req.getParameter("username"));
        u.setEmail(req.getParameter("email"));
        u.setPassword(req.getParameter("password"));
        u.setFullName(req.getParameter("fullName"));
        u.setAddress(req.getParameter("address"));
        u.setPhone(req.getParameter("phone"));
        u.setRole(req.getParameter("role"));

        try {
            if (u.getUserID() > 0) {
                dao.update(u);
            } else {
                dao.insert(u);
            }
            resp.sendRedirect(req.getContextPath() + "/manageUsers");
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}
