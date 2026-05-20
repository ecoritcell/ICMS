

import java.io.File;
import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Types;
import java.util.ArrayList;
import java.util.List;
public class ComplainDAO {

	
	public int registerNewComplain(int unitCode,String unitDesc,String secCode, String secName,String userId, String userName,String userMobile,String userEmail, String remarks, String fileName, String filePath) throws SQLException {
        
        System.out.println("ComplainDAO Called"); 
		Connection con = DBConnect.getConnection();
		int complainId = -1;
		if(con != null)
		{
			System.out.println("Database connection successful");
			CallableStatement cstmt = null;			
			try {
				
				cstmt = con.prepareCall("{call insertNewComplain(?,?,?,?,?,?,?,?,?,?,?)}");
				cstmt.setInt(1, unitCode);
				cstmt.setString(2, unitDesc);
				cstmt.setString(3, secCode);
				cstmt.setString(4, secName);
				cstmt.setString(5, userId);
				cstmt.setString(6, userName);
				cstmt.setString(7, userMobile);
				cstmt.setString(8, userEmail);
				cstmt.setString(9, remarks);
				cstmt.setString(10, fileName);
				cstmt.registerOutParameter(11, Types.INTEGER);
				cstmt.executeUpdate();
				complainId = cstmt.getInt(11);
				 System.out.println("New Complain ID: "+complainId );				
				
			}catch (SQLException e){
				
				if(filePath.length() > 0) {
					  File file = new File(filePath) ;
						// check if the file  present or not
						if( file.exists()) {
							file.delete() ;
							System.out.println("File Deleted");
						}
				  }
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
         
        return complainId;
    }
	
	public List<ComplainDO> getComplainByComplainId(int compId) {
		
		System.out.println("getComplainByComplainId called");
		List<ComplainDO> listComplain = new ArrayList<>();
		Connection con = DBConnect.getConnection();
		if(con != null)
		{
			
			CallableStatement cstmt = null;			
			ResultSet rs = null;
			try {				
				cstmt = con.prepareCall("{call getComplainByComplainId(?)}");
				cstmt.setInt(1, compId);
				rs = cstmt.executeQuery();
				if(rs != null)
				{
					while (rs.next()) {
						int comId = rs.getInt("COMPLAIN_ID");
						String unitCode = rs.getString("UNIT_CODE");
		                String unitDesc = rs.getString("UNIT_DESC");
		                String secCode = rs.getString("SECTION_CODE");
		                String secDesc = rs.getString("SECTION_DESC");
		                String userId = rs.getString("USER_ID");
		                String userName = rs.getString("USER_NAME");
		                String userMobile = rs.getString("USER_MOBILE");
		                String userEmail = rs.getString("USER_EMAIL");
		                String receivedOn = rs.getString("RECEIVED_ON");
		                String updatedOn = rs.getString("LAST_UPDATED_ON");
		                String remarks = rs.getString("COMPLAIN_DESC");
		                String fileName = rs.getString("FILE_NAME");
		                if(fileName == null)
		                	fileName = "";
		                int status = rs.getInt("STATUS");
		                String currentlyWith = rs.getString("CURRENTLY_WITH");
		                
						/*
						 * int loginID = rs.getInt("LOGIN_ID"); String loginUserId =
						 * rs.getString("LOGIN_USER_ID"); String loginUserName =
						 * rs.getString("LOGIN_USER_NAME"); String loginUserDesig =
						 * rs.getString("LOGIN_USER_DESIG");
						 */
		                
		                ComplainDO complain = new ComplainDO() ;
		                complain.complainId = comId;
		                complain.unitCode = unitCode;
		                complain.unitDesc = unitDesc;
		                complain.sectionCode = secCode;
		                complain.sectionDesc = secDesc;
		                complain.userId = userId;
		                complain.userName = userName;
		                complain.mobileNumber = userMobile;
		                complain.emailId = userEmail;
		                complain.receivedOn = receivedOn;
		                complain.updatedOn = updatedOn;
		                complain.remarks = remarks;
		                complain.fileName = fileName;
		                complain.setComplainStatus(status);	
		                 complain.currentlyWith = currentlyWith;
		                 
//		                complain.setCurrentlyWitUserDO(loginID, loginUserId, loginUserName, loginUserDesig, "","");
		                listComplain.add(complain);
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
		
		return listComplain;
	}
	
	
public List<ComplainDO> getComplainByCurrentlyWith(String  currWith) {
		
		System.out.println("getComplainByCurrentlyWith called");
		List<ComplainDO> listComplain = new ArrayList<>();
		Connection con = DBConnect.getConnection();
		if(con != null)
		{
			
			CallableStatement cstmt = null;			
			ResultSet rs = null;
			try {				
				cstmt = con.prepareCall("{call getComplainByCurrentlyWith(?)}");
				cstmt.setString(1, currWith);
				rs = cstmt.executeQuery();
				if(rs != null)
				{
					while (rs.next()) {
						int comId = rs.getInt("COMPLAIN_ID");
						String unitCode = rs.getString("UNIT_CODE");
		                String unitDesc = rs.getString("UNIT_DESC");
		                String secCode = rs.getString("SECTION_CODE");
		                String secDesc = rs.getString("SECTION_DESC");
		                String userId = rs.getString("USER_ID");
		                String userName = rs.getString("USER_NAME");
		                String remarks = rs.getString("COMPLAIN_DESC");
		                String userMobile = rs.getString("USER_MOBILE");
		                String userEmail = rs.getString("USER_EMAIL");
		                String receivedOn = rs.getString("RECEIVED_ON");
		                String updatedOn = rs.getString("LAST_UPDATED_ON");
		                int status = rs.getInt("STATUS");
						String currentlyWith = rs.getString("CURRENTLY_WITH");
		                
						/*
						 * int loginID = rs.getInt("LOGIN_ID"); String loginUserId =
						 * rs.getString("LOGIN_USER_ID"); String loginUserName =
						 * rs.getString("LOGIN_USER_NAME"); String loginUserDesig =
						 * rs.getString("LOGIN_USER_DESIG");
						 */
		                
		                ComplainDO complain = new ComplainDO() ;
		                complain.complainId = comId;
		                complain.unitCode = unitCode;
		                complain.unitDesc = unitDesc;
		                complain.sectionCode = secCode;
		                complain.sectionDesc = secDesc;
		                complain.userId = userId;
		                complain.userName = userName;
		                complain.remarks = remarks;
		                complain.mobileNumber = userMobile;
		                complain.emailId = userEmail;
		                complain.receivedOn = receivedOn;
		                complain.updatedOn = updatedOn;
		                complain.setComplainStatus(status);
						 complain.currentlyWith = currentlyWith; 
						/* complain.setCurrentlyWitUserDO(0, currWith, "", "", "",""); */
		                listComplain.add(complain);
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
		
		return listComplain;
	}

public List<ReportDO> getDateWiseReport(String  fromDate, String toDate,int divCode) {

	System.out.println("getDateWiseReport called");
	List<ReportDO> listReport = new ArrayList<>();
	Connection con = DBConnect.getConnection();
	if(con != null)
	{
		CallableStatement cstmt = null;			
		ResultSet rs = null;
		try {				
			cstmt = con.prepareCall("{call dateWiseReport(?,?,?)}");
			cstmt.setString(1, fromDate);
			cstmt.setString(2, toDate);
			cstmt.setInt(3, divCode);
			rs = cstmt.executeQuery();
			if(rs != null)
			{
				while (rs.next()) {
					
					int totalCases = rs.getInt("TOTAL");
					int pendingCases = rs.getInt("PENDING");
					int inProgressCases = rs.getInt("INPROGRESS");
					int resolvedCases = rs.getInt("RESOLVED");

					ReportDO report = new ReportDO() ;
					report.totalComplainReceived = totalCases;
					report.totalComplainPending = pendingCases;
					report.totalComplainInProgress = inProgressCases;
					report.totalComplainResolved = resolvedCases;
					report.unitCode = divCode;
					report.fromDate = fromDate;
					report.toDate = toDate;
					listReport.add(report);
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

	return listReport;
}


public List<ComplainDO> getDateWiseComplainReport(String  fromDate, String toDate,int divCode, int complainStatus) {
	
	System.out.println("getComplainByCurrentlyWith called");
	List<ComplainDO> listComplain = new ArrayList<>();
	Connection con = DBConnect.getConnection();
	if(con != null)
	{
		
		CallableStatement cstmt = null;			
		ResultSet rs = null;
		try {				
			cstmt = con.prepareCall("{call getDateWiseComplainReport(?,?,?,?)}");
			cstmt.setString(1, fromDate);
			cstmt.setString(2, toDate);
			cstmt.setInt(3, divCode);
			cstmt.setInt(4, complainStatus);			
			rs = cstmt.executeQuery();
			if(rs != null)
			{
				while (rs.next()) {
					int comId = rs.getInt("COMPLAIN_ID");
					String unitCode = rs.getString("UNIT_CODE");
	                String unitDesc = rs.getString("UNIT_DESC");
	                String secCode = rs.getString("SECTION_CODE");
	                String secDesc = rs.getString("SECTION_DESC");
	                String userId = rs.getString("USER_ID");
	                String userName = rs.getString("USER_NAME");
	                String remarks = rs.getString("COMPLAIN_DESC");
	                String userMobile = rs.getString("USER_MOBILE");
	                String userEmail = rs.getString("USER_EMAIL");
	                String receivedOn = rs.getString("RECEIVED_ON");
	                String updatedOn = rs.getString("LAST_UPDATED_ON");
	                int status = rs.getInt("STATUS");
					String currentlyWith = rs.getString("CURRENTLY_WITH"); 
	                
					/*
					 * int loginID = rs.getInt("LOGIN_ID"); String loginUserId =
					 * rs.getString("LOGIN_USER_ID"); String loginUserName =
					 * rs.getString("LOGIN_USER_NAME"); String loginUserDesig =
					 * rs.getString("LOGIN_USER_DESIG");
					 */
	                
	                ComplainDO complain = new ComplainDO() ;
	                complain.complainId = comId;
	                complain.unitCode = unitCode;
	                complain.unitDesc = unitDesc;
	                complain.sectionCode = secCode;
	                complain.sectionDesc = secDesc;
	                complain.userId = userId;
	                complain.userName = userName;
	                complain.remarks = remarks;
	                complain.mobileNumber = userMobile;
	                complain.emailId = userEmail;
	                complain.receivedOn = receivedOn;
	                complain.updatedOn = updatedOn;
	                complain.setComplainStatus(status);	
					complain.currentlyWith = currentlyWith;
					 
					/* complain.setCurrentlyWitUserDO(0, currentlyWith, "", "", "",""); */
	                listComplain.add(complain);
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
	
	return listComplain;
}

public List<ComplainDO> getComplainByUserIdAndDateBetween(String  fromDate, String toDate,String userid) {
	
	System.out.println("getComplainByUserIdAndDateBetween called");
	List<ComplainDO> listComplain = new ArrayList<>();
	Connection con = DBConnect.getConnection();
	if(con != null)
	{
		
		CallableStatement cstmt = null;			
		ResultSet rs = null;
		try {				
			cstmt = con.prepareCall("{call getComplainByUserIdAndDateBetween(?,?,?)}");
			cstmt.setString(1, userid);		
			cstmt.setString(2, fromDate);
			cstmt.setString(3, toDate);
							
			rs = cstmt.executeQuery();
			if(rs != null)
			{
				while (rs.next()) {
					int comId = rs.getInt("COMPLAIN_ID");
					String unitCode = rs.getString("UNIT_CODE");
	                String unitDesc = rs.getString("UNIT_DESC");
	                String secCode = rs.getString("SECTION_CODE");
	                String secDesc = rs.getString("SECTION_DESC");
	                String userId = rs.getString("USER_ID");
	                String userName = rs.getString("USER_NAME");
	                String remarks = rs.getString("COMPLAIN_DESC");
	                String userMobile = rs.getString("USER_MOBILE");
	                String userEmail = rs.getString("USER_EMAIL");
	                String receivedOn = rs.getString("RECEIVED_ON");
	                String updatedOn = rs.getString("LAST_UPDATED_ON");
	                int status = rs.getInt("STATUS");
					String currentlyWith = rs.getString("CURRENTLY_WITH"); 
	                
					/*
					 * int loginID = rs.getInt("LOGIN_ID"); String loginUserId =
					 * rs.getString("LOGIN_USER_ID"); String loginUserName =
					 * rs.getString("LOGIN_USER_NAME"); String loginUserDesig =
					 * rs.getString("LOGIN_USER_DESIG");
					 */
	                
	                ComplainDO complain = new ComplainDO() ;
	                complain.complainId = comId;
	                complain.unitCode = unitCode;
	                complain.unitDesc = unitDesc;
	                complain.sectionCode = secCode;
	                complain.sectionDesc = secDesc;
	                complain.userId = userId;
	                complain.userName = userName;
	                complain.remarks = remarks;
	                complain.mobileNumber = userMobile;
	                complain.emailId = userEmail;
	                complain.receivedOn = receivedOn;
	                complain.updatedOn = updatedOn;
	                complain.setComplainStatus(status);	
					complain.currentlyWith = currentlyWith;
					 
					/* complain.setCurrentlyWitUserDO(0, currentlyWith, "", "", "",""); */
	                listComplain.add(complain);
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
	
	return listComplain;
}


}
