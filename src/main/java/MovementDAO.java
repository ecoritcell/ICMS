

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Types;
import java.util.ArrayList;
import java.util.List;

public class MovementDAO {


public int insertFirstMovement(int complainId,String fromUserId,String toUserId,String remarks) throws SQLException {
        
        System.out.println("MovementDAO Called"); 
		Connection con = DBConnect.getConnection();
		int movementId = -1;
		if(con != null)
		{
			System.out.println("Database connection successful");
			CallableStatement cstmt = null;			
			try {
				
				cstmt = con.prepareCall("{call insertFirstMovement(?,?,?,?,?)}");
				cstmt.setInt(1, complainId);
				cstmt.setString(2, fromUserId);
				cstmt.setString(3, toUserId);
				cstmt.setString(4, remarks);
				cstmt.registerOutParameter(5, Types.INTEGER);
				cstmt.executeUpdate();
				movementId = cstmt.getInt(5);
				 System.out.println("New Movement ID: "+movementId );				
				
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
         
        return movementId;
    }

	public int insertNewMovement(int complainId,String fromUserId,String toUserId,String remarks, int status) throws SQLException {
        
        System.out.println("MovementDAO Called"); 
		Connection con = DBConnect.getConnection();
		int movementId = -1;
		if(con != null)
		{
			System.out.println("Database connection successful");
			CallableStatement cstmt = null;			
			try {
				
				cstmt = con.prepareCall("{call insertNewMovement(?,?,?,?,?,?)}");
				cstmt.setInt(1, complainId);
				cstmt.setString(2, fromUserId);
				cstmt.setString(3, toUserId);
				cstmt.setString(4, remarks);
				cstmt.setInt(5, status);
				cstmt.registerOutParameter(6, Types.INTEGER);
				cstmt.executeUpdate();
				movementId = cstmt.getInt(6);
				 System.out.println("New Movement ID: "+movementId );				
				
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
         
        return movementId;
    }
	
	
	
	public List<MovementDO> getAllMovementsForComplainId(int complainId) throws SQLException {
        List<MovementDO> listMovement = new ArrayList<>();
         
        System.out.println("MovementDAO called");
		Connection con = DBConnect.getConnection();
		if(con != null)
		{
			System.out.println("Database connection successful");
			CallableStatement cstmt = null;
			ResultSet rs = null;
			try {
				
				cstmt = con.prepareCall("{call getAllMovementsForComplainId(?)}");
				cstmt.setInt(1, complainId);
				rs = cstmt.executeQuery();
				if(rs != null)
				{
					while (rs.next()) {
						int id = rs.getInt("ID");
						int compId = rs.getInt("COMPLAIN_ID");
		                String fromUserId = rs.getString("FROM_USER_ID");
		                String toUserId = rs.getString("TO_USER_ID");
		                String remarks = rs.getString("REMARKS");
		                String lastUpdatedOn = rs.getString("LAST_UPDATED_ON");
		                MovementDO movement = new MovementDO(id, compId, fromUserId, toUserId, remarks, lastUpdatedOn);
		                listMovement.add(movement);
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
         
        return listMovement;
    }
}
