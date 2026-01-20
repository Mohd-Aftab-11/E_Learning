package admin;

import DB.DbConnection;
import java.io.IOException;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class AddAppointment extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String date = request.getParameter("date");
        String time = request.getParameter("time");
        DbConnection db = null;
        try {
            db = new DbConnection();

            String sql = "INSERT INTO appointments(date, time) VALUES (?, ?)";
            PreparedStatement ps = db.con.prepareStatement(sql);
            ps.setString(1, date);
            ps.setString(2, time);

            ps.executeUpdate();

            response.sendRedirect("Calender.jsp?msg=success");

        } catch (Exception e) {
            // VERY IMPORTANT: show error on browser during testing
            response.getWriter().println("Error: " + e);
        }
    }
}