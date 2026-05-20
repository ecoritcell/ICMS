
public class ComplainDO {

	int complainId;
	String unitCode;
	String unitDesc;
	String sectionCode;
	String sectionDesc;
	String userId;
	String userName;
	String remarks;
	private String complainStatus = "UNKNOWN";
	String receivedOn;
	String updatedOn;
	String mobileNumber;
	String emailId;
	String currentlyWith;
	String fileName;
	/* private LoginUserDO currentlyWitUserDO; */
	
	public ComplainDO() {
		// TODO Auto-generated constructor stub
	}
	
	public ComplainDO(int comId,String unitCode, String unitDesc, String sectionCode, String sectionDesc, String userId, String userName, String rem, String mobileNo,String emailId, int status) {
		// TODO Auto-generated constructor stub
		this.complainId = comId;
		this.unitCode = unitCode;
		this.unitDesc = unitDesc;
		this.sectionCode = sectionCode;
		this.sectionDesc = sectionDesc;
		this.userId = userId;
		this.userName = userName;
		this.remarks = rem;		
		this.mobileNumber = mobileNo;
		this.emailId = emailId;
		setComplainStatus(status);
	}
	
	public void  setComplainStatus(int status)
	{
		if(status == 0)
			this.complainStatus = "RESOLVED";
		else if(status == 1)
			this.complainStatus = "PENDING";
		else if(status == 2)
			this.complainStatus = "UNDER PROCESS";
		else
			this.complainStatus = "UNKNOWN";
			
	}
	
	public String getComplainStatus()
	{
		return this.complainStatus;
	}
	
	
	/*
	 * public void setCurrentlyWitUserDO (int id,String userId,String
	 * userName,String userDesig, String userMobile,String userEmail) {
	 * this.currentlyWitUserDO = new LoginUserDO(); this.currentlyWitUserDO.id = id;
	 * this.currentlyWitUserDO.userId = userId; this.currentlyWitUserDO.userName =
	 * userName; this.currentlyWitUserDO.userDesig = userDesig;
	 * this.currentlyWitUserDO.userMobile = userMobile;
	 * this.currentlyWitUserDO.userEmail = userEmail;
	 * 
	 * }
	 * 
	 * public LoginUserDO getCurrentlyWitUserDO() { return this.currentlyWitUserDO;
	 * }
	 */
}
