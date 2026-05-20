

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.google.gson.Gson;

//import main.java.UserDAO;
//import main.java.UserDO;

/**
 * Servlet implementation class UserServlet
 */
@WebServlet("/UserServlet")
public class UserServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UserServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		System.out.println("User Servelt called");
		UserDAO userDAO = new UserDAO();		
		 try {
			 
			 int divCode = Integer.parseInt(request.getParameter("divisionCode"));
			  String secCode = request.getParameter("sectionCode"); 
			  
	            List<UserDO> listUser = userDAO.getUserByDivisionBySection(divCode, secCode);
	            String json = new Gson().toJson(listUser);	     
	            System.out.println("Json : " + json);
	            response.setContentType("application/json");
	            response.setCharacterEncoding("UTF-8");
	            response.getWriter().write(json);
	 	 
	        } catch (Exception e) {
	        	System.out.println("Excepetion occured in DivisionServlet");
	            e.printStackTrace();
	            throw new ServletException(e);
	        }			
	}

}
