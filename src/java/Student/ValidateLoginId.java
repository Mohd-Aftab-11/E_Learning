package Student;

import DB.DbConnection;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class ValidateLoginId extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        try {
            String usrlogin = request.getParameter("usrlogin").trim();
            System.out.println(usrlogin);
            DbConnection dc = new DbConnection();
            dc.rst = dc.stmt.executeQuery("SELECT  enrol_no FROM stu_login WHERE user_id='" + usrlogin + "' and approval=1");
            if (dc.rst.next()) {
                out.print("0");
            } else {
                out.print("1");
            }
        } catch (Exception e) {
            System.out.println(e);
        } finally {
            out.close();
        }
    }
}