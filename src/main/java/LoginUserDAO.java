

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Types;
import java.util.ArrayList;

public class LoginUserDAO {

	 public ArrayList<LoginUserDO> validateUser(String userName,String password) throws SQLException {
		 ArrayList<LoginUserDO> listLoginUser = new ArrayList<>();
	         
	        System.out.println("LoginUserDAO called");
			Connection con = DBConnect.getConnection();
			if(con != null)
			{
				System.out.println("Database connection successful");
				CallableStatement cstmt = null;
				ResultSet rs = null;
				try {
					
					cstmt = con.prepareCall("{call validateUser(?,?)}");
					cstmt.setString(1, userName);
					cstmt.setString(2, password);
					rs = cstmt.executeQuery();
					if(rs != null)
					{
						while (rs.next()) {
							int id = rs.getInt("ID");
			                String userId = rs.getString("USER_ID");
			                String uName = rs.getString("USER_NAME");
			                String userDesig = rs.getString("USER_DESIG");
			                String userMobile = rs.getString("USER_MOBILE");
			                int userLevel = rs.getInt("USER_LEVEL");
			                String userPass = rs.getString("USER_PASSWORD");			                
			                LoginUserDO loginDO = new LoginUserDO();
			                loginDO.id = id;
			                loginDO.userId = userId;
			                loginDO.userName = uName;
			                loginDO.userDesig = userDesig;
			                loginDO.userMobile = userMobile;
			                loginDO.userLevel = userLevel;
			                loginDO.userPassword = userPass;
			                listLoginUser.add(loginDO);
						}
					}
					
				}catch (SQLException e){
					
					System.out.println("Error in preparedstatement");
					e.printStackTrace();
				}
				finally {
					
					try { if (rs != null) rs.close(); } catch (Exception e) {};
				    try { if (cstmt != null) cstmt.close(); } catch (Exception e) {};				
				}
			}
			else {
				System.out.println("error in database connection");
			}		  
	         
	        return listLoginUser;
	    }
	 
	 
	 public ArrayList<LoginUserDO> getAllUserListExceptCurrentUser(String currentUserId) throws SQLException {
		 ArrayList<LoginUserDO> listLoginUser = new ArrayList<>();
	         
	        System.out.println("LoginUserDAO called");
			Connection con = DBConnect.getConnection();
			if(con != null)
			{
				System.out.println("Database connection successful");
				CallableStatement cstmt = null;
				ResultSet rs = null;
				try {
					
					cstmt = con.prepareCall("{call getAllLoginUserExceptCurrentUser(?)}");
					cstmt.setString(1, currentUserId);
					rs = cstmt.executeQuery();
					if(rs != null)
					{
						while (rs.next()) {
							int id = rs.getInt("ID");
			                String userId = rs.getString("USER_ID");
			                String uName = rs.getString("USER_NAME");
//			                String userDesig = rs.getString("USER_DESIG");
//			                String userMobile = rs.getString("USER_MOBILE");
//			                int userLevel = rs.getInt("USER_LEVEL");
//			                String userPass = rs.getString("USER_PASSWORD");			                
			                LoginUserDO loginDO = new LoginUserDO();
			                loginDO.id = id;
			                loginDO.userId = userId;
			                loginDO.userName = uName;
//			                loginDO.userDesig = userDesig;
//			                loginDO.userMobile = userMobile;
//			                loginDO.userLevel = userLevel;
//			                loginDO.userPassword = userPass;
			                listLoginUser.add(loginDO);
						}
					}
					
				}catch (SQLException e){
					
					System.out.println("Error in preparedstatement");
					e.printStackTrace();
				}
				finally {
					
					try { if (rs != null) rs.close(); } catch (Exception e) {};
				    try { if (cstmt != null) cstmt.close(); } catch (Exception e) {};				
				}
			}
			else {
				System.out.println("error in database connection");
			}		  
	         
	        return listLoginUser;
	    }
	 public ArrayList<LoginUserDO> getAllActiveUserList() throws SQLException {
		 ArrayList<LoginUserDO> listLoginUser = new ArrayList<>();
	         
	        System.out.println("LoginUserDAO getAllUserList called");
			Connection con = DBConnect.getConnection();
			if(con != null)
			{
				System.out.println("Database connection successful");
				CallableStatement cstmt = null;
				ResultSet rs = null;
				try {
					
					cstmt = con.prepareCall("{call getAllActiveLoginUser()}");
					rs = cstmt.executeQuery();
					if(rs != null)
					{
						while (rs.next()) {
							int id = rs.getInt("ID");
			                String userId = rs.getString("USER_ID");
			                String uName = rs.getString("USER_NAME");
//			                String userDesig = rs.getString("USER_DESIG");
//			                String userMobile = rs.getString("USER_MOBILE");
//			                String userEmailId = rs.getString("USER_EMAIL");
//			                int userLevel = rs.getInt("USER_LEVEL");
//			                String userPass = rs.getString("USER_PASSWORD");			                
			                LoginUserDO loginDO = new LoginUserDO();
			                loginDO.id = id;
			                loginDO.userId = userId;
			                loginDO.userName = uName;
//			                loginDO.userDesig = userDesig;
//			                loginDO.userMobile = userMobile;
//			                loginDO.userEmail = userEmailId;
//			                loginDO.userLevel = userLevel;
//			                loginDO.userPassword = userPass;
			                listLoginUser.add(loginDO);
						}
					}
					
				}catch (SQLException e){
					
					System.out.println("Error in preparedstatement");
					e.printStackTrace();
				}
				finally {
					
					try { if (rs != null) rs.close(); } catch (Exception e) {};
				    try { if (cstmt != null) cstmt.close(); } catch (Exception e) {};				
				}
			}
			else {
				System.out.println("error in database connection");
			}		  
	         
	        return listLoginUser;
	    }
	 public ArrayList<LoginUserDO> getAllActiveDeactiveUserExceptCurrentUser(String strUserId) throws SQLException {
		 ArrayList<LoginUserDO> listLoginUser = new ArrayList<>();
	         
	        System.out.println("LoginUserDAO getAllActiveDeactiveUserExceptCurrentUser called");
			Connection con = DBConnect.getConnection();
			if(con != null)
			{
				System.out.println("Database connection successful");
				CallableStatement cstmt = null;
				ResultSet rs = null;
				try {
					
					cstmt = con.prepareCall("{call getAllActiveDeactiveUserExceptCurrentUser(?)}");
					cstmt.setString(1, strUserId);
					rs = cstmt.executeQuery();
					if(rs != null)
					{
						while (rs.next()) {
							int id = rs.getInt("ID");
			                String userId = rs.getString("USER_ID");
			                String uName = rs.getString("USER_NAME");
//			                String userDesig = rs.getString("USER_DESIG");
//			                String userMobile = rs.getString("USER_MOBILE");
//			                String userEmailId = rs.getString("USER_EMAIL");
//			                int userLevel = rs.getInt("USER_LEVEL");
//			                String userPass = rs.getString("USER_PASSWORD");			                
			                LoginUserDO loginDO = new LoginUserDO();
			                loginDO.id = id;
			                loginDO.userId = userId;
			                loginDO.userName = uName;
//			                loginDO.userDesig = userDesig;
//			                loginDO.userMobile = userMobile;
//			                loginDO.userEmail = userEmailId;
//			                loginDO.userLevel = userLevel;
//			                loginDO.userPassword = userPass;
			                listLoginUser.add(loginDO);
						}
					}
					
				}catch (SQLException e){
					
					System.out.println("Error in preparedstatement");
					e.printStackTrace();
				}
				finally {
					
					try { if (rs != null) rs.close(); } catch (Exception e) {};
				    try { if (cstmt != null) cstmt.close(); } catch (Exception e) {};				
				}
			}
			else {
				System.out.println("error in database connection");
			}		  
	         
	        return listLoginUser;
	    }
	 public ArrayList<LoginUserDO> getUserDetails(String strUserId) throws SQLException {
		 
		 ArrayList<LoginUserDO> listLoginUser = new ArrayList<>();
	         
	        System.out.println("LoginUserDAO getUserDetails called");
			Connection con = DBConnect.getConnection();
			if(con != null)
			{
				System.out.println("Database connection successful");
				CallableStatement cstmt = null;
				ResultSet rs = null;
				try {
					
					cstmt = con.prepareCall("{call getLoginUserDetails(?)}");
					cstmt.setString(1, strUserId);
					rs = cstmt.executeQuery();
					if(rs != null)
					{
						while (rs.next()) {
							int id = rs.getInt("ID");
			                String userId = rs.getString("USER_ID");
			                String uName = rs.getString("USER_NAME");
			                String userDesig = rs.getString("USER_DESIG");
			                String userMobile = rs.getString("USER_MOBILE");
			                String userEmailId = rs.getString("USER_EMAIL");
			                int isUserActive = rs.getInt("USER_ACTIVE");
//			                int userLevel = rs.getInt("USER_LEVEL");
//			                String userPass = rs.getString("USER_PASSWORD");			                
			                LoginUserDO loginDO = new LoginUserDO();
			                loginDO.id = id;
			                loginDO.userId = userId;
			                loginDO.userName = uName;
			                loginDO.userDesig = userDesig;
			                loginDO.userMobile = userMobile;
			                loginDO.userEmail = userEmailId;
			                loginDO.isUserActive = isUserActive;
//			                loginDO.userLevel = userLevel;
//			                loginDO.userPassword = userPass;
			                listLoginUser.add(loginDO);
						}
					}
					
				}catch (SQLException e){
					
					System.out.println("Error in preparedstatement");
					e.printStackTrace();
				}
				finally {
					
					try { if (rs != null) rs.close(); } catch (Exception e) {};
				    try { if (cstmt != null) cstmt.close(); } catch (Exception e) {};				
				}
			}
			else {
				System.out.println("error in database connection");
			}		  
	         
	        return listLoginUser;
	    }
	 
	 public int addNewUser(String userName,String userDesig,String userId, String userMobile,String userEmail, String userPassword) throws SQLException {
	        
	        System.out.println("LoginUserDAO addNewUser Called"); 
			Connection con = DBConnect.getConnection();
			int loginId = -1;
			if(con != null)
			{
				System.out.println("Database connection successful");
				CallableStatement cstmt = null;			
				try {
					
					cstmt = con.prepareCall("{call insertNewLoginUser(?,?,?,?,?,?,?)}");
					cstmt.setString(1, userId);
					cstmt.setString(2, userName);
					cstmt.setString(3, userDesig);
					cstmt.setString(4, userMobile);
					cstmt.setString(5, userPassword);
					cstmt.setString(6, userEmail);
					cstmt.registerOutParameter(7, Types.INTEGER);
					cstmt.executeUpdate();
					loginId = cstmt.getInt(7);
					 System.out.println("New Login id: "+ loginId );				
					
				}catch (SQLException e){
					
					System.out.println("Error in preparedstatement");
					e.printStackTrace();
				}
				finally {
					
				    try { if (cstmt != null) cstmt.close(); } catch (Exception e) {};				
				}
			}
			else {
				System.out.println("error in database connection");
			}		  
	         
	        return loginId;
	    }
	 	public int updateUserDetails(String userId,String userName,String userDesig,String userEmail, String userMobile) throws SQLException {
	        
	        System.out.println("LoginUserDAO updateUserDetails Called"); 
			Connection con = DBConnect.getConnection();
			int noOfRecordsUpdated = -1;
			if(con != null)
			{
				System.out.println("Database connection successful");
				CallableStatement cstmt = null;			
				try {
					
					cstmt = con.prepareCall("{call updateUserDetails(?,?,?,?,?,?)}");
					cstmt.setString(1, userId);
					cstmt.setString(2, userName);
					cstmt.setString(3, userDesig);
					cstmt.setString(4, userEmail);
					cstmt.setString(5, userMobile);
					cstmt.registerOutParameter(6, Types.INTEGER);
					cstmt.executeUpdate();
					noOfRecordsUpdated = cstmt.getInt(6);
					 System.out.println("No. of records updated: "+ noOfRecordsUpdated );				
					
				}catch (SQLException e){
					
					System.out.println("Error in preparedstatement");
					e.printStackTrace();
				}
				finally {
					
				    try { if (cstmt != null) cstmt.close(); } catch (Exception e) {};				
				}
			}
			else {
				System.out.println("error in database connection");
			}		  
	         
	        return noOfRecordsUpdated;
	    }
	 	public int changeUserStatus(String userId,int status) throws SQLException {
	        
	        System.out.println("LoginUserDAO changeUserStatus Called"); 
			Connection con = DBConnect.getConnection();
			int noOfRecordsUpdated = -1;
			if(con != null)
			{
				System.out.println("Database connection successful");
				CallableStatement cstmt = null;			
				try {
					
					cstmt = con.prepareCall("{call updateUserStatus(?,?,?)}");
					cstmt.setString(1, userId);
					cstmt.setInt(2, status);
					cstmt.registerOutParameter(3, Types.INTEGER);
					cstmt.executeUpdate();
					noOfRecordsUpdated = cstmt.getInt(3);
					 System.out.println("No. of records updated: "+ noOfRecordsUpdated );				
					
				}catch (SQLException e){
					
					System.out.println("Error in preparedstatement");
					e.printStackTrace();
				}
				finally {
					
				    try { if (cstmt != null) cstmt.close(); } catch (Exception e) {};				
				}
			}
			else {
				System.out.println("error in database connection");
			}		  
	         
	        return noOfRecordsUpdated;
	    }
	 	
	 	public int updatePassword(String userId,String oldPassword, String newPassword) throws SQLException {
	        
	        System.out.println("LoginUserDAO updatePassword Called"); 
			Connection con = DBConnect.getConnection();
			int noOfRecordsUpdated = -1;
			if(con != null)
			{
				System.out.println("Database connection successful");
				CallableStatement cstmt = null;			
				try {
					
					cstmt = con.prepareCall("{call changeUserPassword(?,?,?,?)}");
					cstmt.setString(1, userId);
					cstmt.setString(2, oldPassword);
					cstmt.setString(3, newPassword);
					cstmt.registerOutParameter(4, Types.INTEGER);
					cstmt.executeUpdate();
					noOfRecordsUpdated = cstmt.getInt(4);
					 System.out.println("No. of records updated: "+ noOfRecordsUpdated );				
					
				}catch (SQLException e){
					
					System.out.println("Error in preparedstatement");
					e.printStackTrace();
				}
				finally {
					
				    try { if (cstmt != null) cstmt.close(); } catch (Exception e) {};				
				}
			}
			else {
				System.out.println("error in database connection");
			}		  
	         
	        return noOfRecordsUpdated;
	    }
	
	    
	 	 public String checkAndResetUserPassword(String userid,String emailId) throws SQLException {
	        
	        System.out.println("LoginUserDAO checkUserDetailForForgotPassword Called"); 
			/* ArrayList<LoginUserDO> listLoginUser = new ArrayList<>(); */
			Connection con = DBConnect.getConnection();
			String userName = "";
			if(con != null)
			{
				System.out.println("Database connection successful");
				CallableStatement cstmt = null;			
				/* ResultSet rs = null; */
				try {
					
					cstmt = con.prepareCall("{call checkAndResetUserPassword(?,?,?)}");
					cstmt.setString(1, userid);
					cstmt.setString(2, emailId);
					cstmt.registerOutParameter(3, Types.VARCHAR);
					cstmt.executeQuery();
					userName = cstmt.getString(3);
					/*
					 * if(rs != null) { while (rs.next()) { int id = rs.getInt("ID"); String userId
					 * = rs.getString("USER_ID"); String uName = rs.getString("USER_NAME"); String
					 * userDesig = rs.getString("USER_DESIG"); String userMobile =
					 * rs.getString("USER_MOBILE"); String userEmailId = rs.getString("USER_EMAIL");
					 * int isUserActive = rs.getInt("USER_ACTIVE");
					 * 
					 * LoginUserDO loginDO = new LoginUserDO(); loginDO.id = id; loginDO.userId =
					 * userId; loginDO.userName = uName; loginDO.userDesig = userDesig;
					 * loginDO.userMobile = userMobile; loginDO.userEmail = userEmailId;
					 * loginDO.isUserActive = isUserActive;
					 * 
					 * listLoginUser.add(loginDO); } }
					 */
					
				}catch (SQLException e){
					
					System.out.println("Error in preparedstatement");
					e.printStackTrace();
				}
				finally {
					
				    try { if (cstmt != null) cstmt.close(); } catch (Exception e) {};				
				}
			}
			else {
				System.out.println("error in database connection");
			}		  
	         
	        return userName;
	    }
}
