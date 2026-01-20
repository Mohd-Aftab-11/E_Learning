package DB;

import java.io.IOException;
import java.io.InputStream;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class ImgDisp extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        try {
            DbConnection dbcon1 = new DbConnection();
           String enroll=request.getParameter("enroll").trim();
         System.out.println("hhhhhhhhhh......."+enroll);
            String strQuery =  "SELECT photo FROM stu_mstr WHERE enrol_no='"+enroll+"'";

            dbcon1.rst= dbcon1.stmt.executeQuery(strQuery);
            //System.out.println("hhhhhhhhhh.......");
            String imgLen = "";
            // System.out.println(imgLen);
            if (dbcon1.rst.next()) {
                imgLen = dbcon1.rst.getString(1);
                // System.out.println(imgLen);
            }
            dbcon1.rst = dbcon1.stmt.executeQuery(strQuery);
            if (dbcon1.rst.next()) {
                int len = imgLen.length();
                // System.out.println(len);
                byte[] rb = new byte[len];
                // System.out.println(rb);
                InputStream readImg = dbcon1.rst.getBinaryStream(1);
                int index = readImg.read(rb, 0, len);
                //System.out.println(index);
                dbcon1.rst.close();
                response.reset();
                response.getOutputStream().write(rb, 0, len);
                response.getOutputStream().flush();
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            out.close();
        }
    }
}