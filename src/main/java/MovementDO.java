
public class MovementDO {

	public int id;
	public int complainId;
	public String fromUserId;
	public String toUserId;
	public String remarks;
	public String lastUpdatedOn;
	
	public MovementDO() {
		super();
	}
	
	public MovementDO(int mId, int compId,String fromUserId, String toUserId, String remarks, String lastUpdatedString) {
		super();
		
		this.id=mId;
		this.complainId = compId;
		this.fromUserId = fromUserId;
		this.toUserId = toUserId;
		this.remarks = remarks;
		this.lastUpdatedOn = lastUpdatedString;
				
	}
}
