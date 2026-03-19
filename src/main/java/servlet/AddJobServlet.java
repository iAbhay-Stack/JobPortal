
package servlet;

import dao.JobDAO;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Job;

/**
 *
 * @author Abhay Singh
 */
@WebServlet("/addJob")
public class AddJobServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Job job = new Job();
        job.setTitle(request.getParameter("title"));
        job.setDescription(request.getParameter("description"));
        job.setCompany(request.getParameter("company"));

        JobDAO dao = new JobDAO();
        boolean status = dao.addJob(job);

        HttpSession session = request.getSession();
if (session.getAttribute("admin") == null) {
    response.sendRedirect("adminLogin.jsp");
    return;
}
    }
}
