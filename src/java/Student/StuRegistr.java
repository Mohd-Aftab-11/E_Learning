package Student;

import DB.DbConnection;
import com.oreilly.servlet.multipart.FilePart;
import com.oreilly.servlet.multipart.MultipartParser;
import com.oreilly.servlet.multipart.ParamPart;
import com.oreilly.servlet.multipart.Part;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class StuRegistr extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        String[] value = new String[17];
        File f = null;
        
        try {
            // Debug: Log start of processing
            System.out.println("Starting multipart processing...");
            
            MultipartParser mps = new MultipartParser(request, 5 * 1024 * 1024);
            Part part;
            int i = 0;
            
            while ((part = mps.readNextPart()) != null) {
                String name = part.getName();
                System.out.println("Processing part: " + name);
                
                if (part.isParam()) {
                    ParamPart paramPart = (ParamPart) part;
                    value[i] = paramPart.getStringValue();
                    System.out.println("Param " + i + ": " + value[i]);
                    i++;
                } else if (part.isFile()) {
                    FilePart filePart = (FilePart) part;
                    String fileName = filePart.getFileName();
                    System.out.println("File upload detected: " + fileName);
                    
                    if (fileName != null && !fileName.isEmpty()) {
                        // Create a temporary file in a proper location
                        String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
                        File uploadDir = new File(uploadPath);
                        if (!uploadDir.exists()) uploadDir.mkdir();
                        
                        f = new File(uploadPath + File.separator + fileName);
                        filePart.writeTo(f);
                        System.out.println("File saved to: " + f.getAbsolutePath());
                    }
                }
            }

            // Debug: Check if we got all parameters
            if (i < 16) {
                throw new ServletException("Not all form parameters were received. Expected 16, got " + i);
            }

            // Database operations
            DbConnection db = new DbConnection();
            try (FileInputStream fis = new FileInputStream(f)) {
                // First insert into stu_mstr
                db.pstmt = db.con.prepareStatement(
                    "INSERT INTO stu_mstr(enrol_date,sname,f_name,d_o_b,clas,College,city,state,country,mob,course,photo,email) " +
                    "VALUES(CURDATE(),?,?,?,?,?,?,?,?,?,?,?,?)");
                
                // Set parameters (note: array indexes should match your form fields)
                db.pstmt.setString(1, value[0]);  // sname
                db.pstmt.setString(2, value[1]);  // f_name
                db.pstmt.setString(3, value[2]);  // d_o_b
                db.pstmt.setString(4, value[3]);  // clas
                db.pstmt.setString(5, value[4]);  // College
                db.pstmt.setString(6, value[5]);  // city
                db.pstmt.setString(7, value[6]);  // state
                db.pstmt.setString(8, value[7]);  // country
                db.pstmt.setString(9, value[8]);  // mob
                db.pstmt.setString(10, value[9]); // course
                db.pstmt.setBinaryStream(11, fis, (int)f.length());
                db.pstmt.setString(12, value[10]); // email
                
                int j = db.pstmt.executeUpdate();
                System.out.println("stu_mstr insert affected " + j + " rows");

                if (j > 0) {
                    String lastInsertId = null;
                    db.rst = db.stmt.executeQuery("SELECT LAST_INSERT_ID()");
                    if (db.rst.next()) {
                        lastInsertId = db.rst.getString(1);
                        System.out.println("Last insert ID: " + lastInsertId);
                    }

                    // Insert into stu_login
                    db.pstmt = db.con.prepareStatement(
                        "INSERT INTO stu_login(enrol_no,user_id,pswd,hint_question,hint_answr) " +
                        "VALUES (?,?,?,?,?)");
                    db.pstmt.setString(1, lastInsertId);
                    db.pstmt.setString(2, value[11]); // user_id
                    db.pstmt.setString(3, value[12]); // pswd
                    db.pstmt.setString(4, value[14]); // hint_question
                    db.pstmt.setString(5, value[15]); // hint_answr
                    
                    j = db.pstmt.executeUpdate();
                    System.out.println("stu_login insert affected " + j + " rows");

                    if (j > 0) {
                        // Insert into stu_fee
                        db.pstmt = db.con.prepareStatement(
                            "INSERT INTO stu_fee(enrol_no,c_code) VALUES (?,?)");
                        db.pstmt.setString(1, lastInsertId);
                        db.pstmt.setString(2, value[9]); // course code
                        
                        j = db.pstmt.executeUpdate();
                        System.out.println("stu_fee insert affected " + j + " rows");

                        if (j > 0) {
                            // Redirect on success
                            response.sendRedirect("./stuCompltRegist.jsp?lastiInsertId=" + lastInsertId);
                            return;
                        }
                    }
                }
                
                // If we get here, something failed
                response.sendRedirect("./stuFailRegist.jsp");
            }
        } catch (Exception e) {
            // Log the full error
            e.printStackTrace();
            System.err.println("Error in StuRegistr: " + e.getMessage());
            
            // Show error to user
            response.setContentType("text/html");
            out.println("<html><body>");
            out.println("<h2>Registration Error</h2>");
            out.println("<p>An error occurred during registration: " + e.getMessage() + "</p>");
            out.println("<p>Please try again or contact support.</p>");
            out.println("</body></html>");
        } finally {
            // Clean up file if it exists
            if (f != null && f.exists()) {
                if (!f.delete()) {
                    System.err.println("Warning: Could not delete temporary file " + f.getAbsolutePath());
                }
            }
            if (out != null) {
                out.close();
            }
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Student Registration Servlet";
    }
}