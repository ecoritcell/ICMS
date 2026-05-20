

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class UserDAO {

	 public List<UserDO> getUserByDivisionBySection(int divId,String sectionCode) throws SQLException {
	        List<UserDO> listUser = new ArrayList<>();
	         
	        System.out.println("UserDAO called");
			Connection con = DBConnect.getConnection();
			if(con != null)
			{
				System.out.println("Database connection successful");
				CallableStatement cstmt = null;
				ResultSet rs = null;
				try {
					
					cstmt = con.prepareCall("{call getUserByDivisionBySection(?,?)}");
					cstmt.setInt(1, divId);
					cstmt.setString(2, sectionCode);
					rs = cstmt.executeQuery();
					if(rs != null)
					{
						while (rs.next()) {
							int uId = rs.getInt("ID");
							int divCode = rs.getInt("DIVISIONCODE");
			                String secCode = rs.getString("SECTIONCODE");
			                String userId = rs.getString("USER_ID");
			                UserDO user = new UserDO(uId, divCode, secCode, userId);
			                listUser.add(user);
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
	         
	        return listUser;
	    }
}
