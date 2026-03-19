package servlet;

import dao.UserDAO;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.User;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    /**
     *
     * @param request
     * @param response
     * @throws ServletException
     * @throws IOException
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

       UserDAO dao = new UserDAO();
User user = dao.loginUser(email, password);

if (user != null) {

    HttpSession session = request.getSession();
    session.setAttribute("currentUser", user);

    response.sendRedirect("home.jsp");

} else {
    response.getWriter().println("Invalid Email or Password");
}
    }
}