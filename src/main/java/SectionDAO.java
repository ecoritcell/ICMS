
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class SectionDAO {

	public List<SectionDO> getAllSection() throws SQLException{
		
		List<SectionDO> listSection = new ArrayList<>();
        
        System.out.println("SectionDAO called");
		Connection con = DBConnect.getConnection();
		if(con != null)
		{
			System.out.println("Database connection successful");
			CallableStatement cstmt = null;
			ResultSet rs = null;
			try {
				
				cstmt = con.prepareCall("{call getAllSection()}");
				rs = cstmt.executeQuery();
				if(rs != null)
				{
					while (rs.next()) {
						int secId = rs.getInt("SECTION_ID");
		                String secCode = rs.getString("SECTIONCODE");		                
		                String secShortDesc = rs.getString("SECTIONSHORTDESC");
		                String secDesc = rs.getString("SECTIONDESC");
		                SectionDO section = new SectionDO(secId, secCode, secShortDesc, secDesc);
		                listSection.add(section);
		                System.out.println("===========================" );
		                System.out.println("Section ID: "+secId);
				        System.out.println("Division Name: "+secCode);
				        System.out.println("Division ID: "+secShortDesc);
				        System.out.println();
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
         
        return listSection;
    }
	
}
