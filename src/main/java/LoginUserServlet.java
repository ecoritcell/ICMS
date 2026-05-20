

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.google.gson.Gson;

import application.SendMail;

//import main.java.LoginUserDAO;
//import main.java.LoginUserDO;
/**
 * Servlet implementation class LoginUserServlet
 */
@WebServlet("/LoginUserServlet")
public class LoginUserServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		System.out.println("LoginUserServlet called");
		String operation = request.getParameter("operation");
		System.out.println("operation " + operation);
		if(operation.equals("validateUser")) {
			
			LoginUserDAO loginUserDAO = new LoginUserDAO();		
			 try {
				 
				 String userName = request.getParameter("userName");
				 String userPassword = request.getParameter("userPassword"); 
				  
		            ArrayList<LoginUserDO> listLoginUser = loginUserDAO.validateUser(userName, userPassword);
		            if(listLoginUser.isEmpty())
		            {
		            	response.setContentType("text/plain");
						response.getWriter().write("login failed");

		            }
		            else {
		            	
						  LoginUserDO loginuserDo = listLoginUser.get(0); 
						  HttpSession oldSession = request.getSession(false); 
						  if (oldSession != null)
							  oldSession.invalidate(); 
						  //generate a new session 
						  HttpSession newSession = request.getSession(true); 
						  newSession.setMaxInactiveInterval(10*60);					  
						  newSession.setAttribute("userId", loginuserDo.userId);
						  newSession.setAttribute("userLevel", loginuserDo.userLevel);
						  newSession.setAttribute("userName", loginuserDo.userName);
						  
							
							/*
							 * RequestDispatcher dispatcher = request.getRequestDispatcher("/index.jsp");
							 * dispatcher.forward(request, response);
							 */
							 						
							  response.setContentType("text/plain");
							  response.getWriter().write("login successful");
							 
							 
		            }
		           
		 	 
		        } catch (Exception e) {
		        	System.out.println("Excepetion occured in DivisionServlet");
		            e.printStackTrace();
		            throw new ServletException(e);
		        }		
		}
		else if(operation.equals("getAllUserListExceptCurrentUser")) {
			
			
			try {
				 
				 String currentUserId ="";
				  HttpSession oldSession = request.getSession(false); 
				  if(oldSession != null)
				  {
					  currentUserId = (String)oldSession.getAttribute("userId") ;
					  if(currentUserId.length()>0)
					  {
						  LoginUserDAO loginUserDAO = new LoginUserDAO();
						  ArrayList<LoginUserDO> listLoginUser = loginUserDAO.getAllUserListExceptCurrentUser(currentUserId);
						  String json = new Gson().toJson(listLoginUser);	     
				            System.out.println("Json : " + json);
				            response.setContentType("application/json");
				            response.setCharacterEncoding("UTF-8");
				            response.getWriter().write(json);
					  }
				  }
				  else {
					  
				  }
				 		            
		           
		 	 
		        } catch (Exception e) {
		        	System.out.println("Excepetion occured in DivisionServlet");
		            e.printStackTrace();
		            throw new ServletException(e);
		        }
			
		}
		else if(operation.equals("getAllActiveUserList")) {
			
			
			try {
					LoginUserDAO loginUserDAO = new LoginUserDAO();
					ArrayList<LoginUserDO> listLoginUser = loginUserDAO.getAllActiveUserList();
					String json = new Gson().toJson(listLoginUser);	     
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
		else if(operation.equals("getAllActiveDeactiveUserExceptCurrentUser")) {
			
			
			try {
					String userId = request.getParameter("userId");
					LoginUserDAO loginUserDAO = new LoginUserDAO();
					ArrayList<LoginUserDO> listLoginUser = loginUserDAO.getAllActiveDeactiveUserExceptCurrentUser(userId);
					String json = new Gson().toJson(listLoginUser);	     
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
		else if(operation.equals("getUserDetails")) {
			
			 String userId = request.getParameter("userId");
			
			try {
					LoginUserDAO loginUserDAO = new LoginUserDAO();
					ArrayList<LoginUserDO> listLoginUser = loginUserDAO.getUserDetails(userId);
					String json = new Gson().toJson(listLoginUser);	     
		            System.out.println("Json : " + json);
		            response.setContentType("application/json");
		            response.setCharacterEncoding("UTF-8");
		            response.getWriter().write(json);
		 	 
		        } catch (Exception e) {
		        	System.out.println("Excepetion occured in LoginUserServlet");
		            e.printStackTrace();
		            throw new ServletException(e);
		        }
			
		}
		else if(operation.equals("addNewuser")) {
			
			
			try {
				 
				  String userName = request.getParameter("userName"); 
				  String userDesig = request.getParameter("userDesig");
				  String userId = request.getParameter("userId"); 
				  String userMobile =  request.getParameter("userMobile");
				  String userEmail = request.getParameter("userEmail");
				  String userPassword = request.getParameter("userPassword");				  
				 
				  int loginId = -1;
				 
				 LoginUserDAO loginUserDAO = new LoginUserDAO();
				 loginId = loginUserDAO.addNewUser(userName, userDesig, userId, userMobile, userEmail, userPassword);
				 String strLoginId =Integer.toString(loginId); 
				 response.setContentType("text/plain");
				 response.getWriter().write(strLoginId);
		 	 
		        } catch (Exception e) {
		        	System.out.println("Excepetion occured in DivisionServlet");
		            e.printStackTrace();
		            throw new ServletException(e);
		        }
			
		}
		else if(operation.equals("updateUserDetails")) {
			
			
			try {
				 
				  String userName = request.getParameter("userName"); 
				  String userDesig = request.getParameter("userDesig");
				  String userId = request.getParameter("userId"); 
				  String userMobile =  request.getParameter("userMobile");
				  String userEmail = request.getParameter("userEmail");
				 
				  int numberOfRecords= -1;
				 
				 LoginUserDAO loginUserDAO = new LoginUserDAO();
				 numberOfRecords = loginUserDAO.updateUserDetails(userId, userName, userDesig, userEmail, userMobile);
				 String noRecordsUpdated =Integer.toString(numberOfRecords); 
				 response.setContentType("text/plain");
				 response.getWriter().write(noRecordsUpdated);
		 	 
		        } catch (Exception e) {
		        	System.out.println("Excepetion occured in DivisionServlet");
		            e.printStackTrace();
		            throw new ServletException(e);
		        }
			
		}
		else if(operation.equals("changeUserStatus")) {
			
			
			try {
				 
				  String userId = request.getParameter("userId"); 
				  int status =  Integer.parseInt(request.getParameter("status"));
				 
				  int numberOfRecords= -1;
				 
				 LoginUserDAO loginUserDAO = new LoginUserDAO();
				 numberOfRecords = loginUserDAO.changeUserStatus(userId,status);
				 String noRecordsUpdated =Integer.toString(numberOfRecords); 
				 response.setContentType("text/plain");
				 response.getWriter().write(noRecordsUpdated);
		 	 
		        } catch (Exception e) {
		        	System.out.println("Excepetion occured in DivisionServlet");
		            e.printStackTrace();
		            throw new ServletException(e);
		        }
			
		}
		else if(operation.equals("changePassword")) {
			
			
			try {
				 
				  String userId = request.getParameter("userId"); 
				  String oldPassword = request.getParameter("oldPassword"); 
				  String newPassword = request.getParameter("newPassword"); 
				 
				  int numberOfRecords= -1;
				 
				 LoginUserDAO loginUserDAO = new LoginUserDAO();
				 numberOfRecords = loginUserDAO.updatePassword(userId, oldPassword, newPassword);
				 String noRecordsUpdated =Integer.toString(numberOfRecords); 
				 response.setContentType("text/plain");
				 response.getWriter().write(noRecordsUpdated);
		 	 
		        } catch (Exception e) {
		        	System.out.println("Excepetion occured in DivisionServlet");
		            e.printStackTrace();
		            throw new ServletException(e);
		        }
			
		}
		else if(operation.equals("forgotPassword")) {
			
			System.out.println("forgotPassword");
			try {
				 
				  String userId = request.getParameter("userId"); 
				  String emailId = request.getParameter("emailId"); 
				 
				 LoginUserDAO loginUserDAO = new LoginUserDAO();
				 String userName  = loginUserDAO.checkAndResetUserPassword(userId, emailId);
				 String responseString = "-1";
				 if(userName != null && userName.length() > 0)
				 {
					 System.out.println("Password reset successfully.");
					 int mailStatus = SendMail.composeMail(emailId,userId,userName);
					 if(mailStatus == 1)
						 responseString = "1";
					 else
						 responseString = "2";						 
					 					 
				 }
				 else {
					 responseString = "0";
					 System.out.println("User validation failed.");
				 }
				 
				 response.setContentType("text/plain");
				 response.getWriter().write(responseString);
		 	 
		        } catch (Exception e) {
		        	System.out.println("Excepetion occured in DivisionServlet");
		            e.printStackTrace();
		            throw new ServletException(e);
		        }
			
		}
		
					
	}

}
