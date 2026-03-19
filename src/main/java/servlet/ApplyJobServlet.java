package servlet;

import dao.ApplicationDAO;
import model.User;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/applyJob")
public class ApplyJobServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int jobId = Integer.parseInt(request.getParameter("jobId"));

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("currentUser");

        int userId = user.getId();

        ApplicationDAO dao = new ApplicationDAO();
        boolean status = dao.applyJob(userId, jobId);

        if (status) {
            response.getWriter().println("Applied Successfully!");
        } else {
            response.getWriter().println("Error applying job");
        }
    }
}
