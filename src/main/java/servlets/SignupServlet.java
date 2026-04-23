package servlets;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;

import com.mongodb.client.MongoDatabase;
import com.mongodb.client.MongoCollection;
import org.bson.Document;
import util.MongoDBConnection;

@WebServlet("/SignupServlet")
public class SignupServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println("SignupServlet Called");

        // 1. Capture all parameters from the updated registration form
        String username = request.getParameter("new_user");
        String password = request.getParameter("new_pass");
        String email = request.getParameter("new_email");
        String phone = request.getParameter("new_phone");

        // 2. MongoDB Logic: Save the data
        MongoDatabase db = MongoDBConnection.getDatabase();
        MongoCollection<Document> collection = db.getCollection("users");

        Document user = new Document("username", username)
                .append("password", password)
                .append("email", email)
                .append("phone", phone);

        collection.insertOne(user);

        // 3. Session Logic: Store details so the Dashboard can display them immediately
        HttpSession session = request.getSession();
        session.setAttribute("saved_user", username);
        session.setAttribute("saved_email", email);
        session.setAttribute("saved_phone", phone);
        session.setAttribute("user_logged_in", true);

        // 4. Redirect to the Advanced User Dashboard
        response.sendRedirect("login.jsp");
    }
}