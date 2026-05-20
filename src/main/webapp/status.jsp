<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
 <meta name="viewport" content="width=device-width, initial-scale=1">
 <link rel="stylesheet" href="./css/status.css">
 <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.0/jquery.min.js"></script> 
<title>Insert title here</title>
</head>
<body style=" ">

<div id="wrppaerDiv" >

		

		<div id="mainDiv">

			<div id="complainDiv">			
			
				<div class="textOnInput">
					<label for="textComplainId">Enter Complain Id <span style="color: red">*</span></label>
					<input type="text" id="textComplainId" name="textComplainId" class="inputClass"> 
				</div>
						
				<input type="button" id="submitBtn" value="SUBMIT" class="inputButtonDesign">
				<!-- <div id="complainByIdDiv" style="">				
					<input type="text" id="complainIdTF" placeholder="Enter complain id">
					<input type="button" id="submitBtn" value="Submit" class="inputButtonDesign">
				</div> -->
				
				<div id="complainOrDiv" style="">
					<h2 style="color: gray;">OR</h2>
				</div>
				
				<div id="complainByUserId" style="display: flex; gap:10px;">
					<div class="textOnInput">
							<label for="fromDate">From Date <span style="color: red">*</span></label> 
							<input type="date" id="fromDate" name="fromDate" class="inputClass dateField">
						</div>
						
						<div class="textOnInput">
							<label for="toDate">To Date <span style="color: red">*</span></label> 
							<input type="date" id="toDate" name="toDate" class="inputClass dateField"> 
						</div>
						

						<div class="textOnInput">
							<label for="textUserId">Enter User Id <span style="color: red">*</span></label>
							<input type="text" id="textUserId" name="textUserId" class="inputClass"> 
						</div>
						
						<input type="button" id="complainByUserIdSubmit" value="SUBMIT" onclick="complainByUserIdSubmitClicked(this)" class="inputButtonDesign">
				</div>							
			</div>

			<div id="complaintDiv" hidden="true">
				<table id="complainTable">
					<tr>
						<th>COMPLAIN ID</th>
						<th>USER NAME</th>
						<th>USER ID</th>
						<th>DIVISION</th>
						<th>SECTION</th>
						<th>REMARKS</th>
						<th>STATUS</th>
					</tr>

					<tbody id="complainTableBody">

					</tbody>


				</table>
			</div>



			<!-- <div id="detailDiv">
			
				<div id="childDiv1" style="" class="childDiv1Class">
					<div class="subChildDiv">
						<table id="complainStausTable" hidden="true">
							<tr>
								<th colspan="2">COMPLAIN DETAILS</th>
							</tr>

							<tr>
								<td style="width: 25%">Complain Id</td>
								<td id="complainId" style="width: 75%" title="">Value</td>
							</tr>
							<tr>
								<td>Division Name</td>
								<td id="divName" title="">Value</td>
							</tr>
							<tr>
								<td>Section Name</td>
								<td id="secName" title="">Value</td>
							</tr>
							<tr>
								<td>User Details</td>
								<td id="userDetails" title="">Value</td>
							</tr>


							<tr>
								<td>Status</td>
								<td id="status" title="">Value</td>
							</tr>

							<tr>
								<td>Currently With</td>
								<td id="currentlyWith" title="">Value</td>
							</tr>

							<tr>
								<td>Remarks</td>
								<td id="remarks" title="">Value</td>
							</tr>

							<tr>
								<td>Movements</td>
								<td><a href="#" onclick="movementClicked()">Click here</a></td>
							</tr>
						</table>
					</div>
				</div>

				<div id="childDiv2" class="childDiv1Class">
					<div class="subChildDiv">
						<table id="movementTable" hidden="true">
							<tr>
								<th colspan="2">MOVEMENT DETAILS</th>
							</tr>
							<tbody id="movementTableBody"></tbody>
						</table>
					</div>

				</div>

			</div> -->
		</div>	  
</div>

	
<script type="text/javascript">
$(document).ready(function(){

	var today = new Date().toJSON().split('T')[0];
	var date = $('.dateField');
	date.attr('max', today);	
	
	$("#submitBtn").click(function () {
		
		/* var compld = $("#complainIdTF").val().trim(); */
		var compld = $("#textComplainId").val().trim();
		if(compld.length > 0){
			
			var url = "detailStatus.jsp?complainId=" +compld;
			window.open(url,"_blank");
		
			 /* $.post("ComplainServlet",{operation:"select",complainId:compld}, function(response, status) {
			     
				$("#movementTable").hide();
				
				if (jQuery.isEmptyObject(response))
			    {
					alert("enter valid complain id");
			       console.log("Empty Object");
			       $("#complainStausTable").hide();
			    }
				else {
				
					$.each(response, function(index,item){
						 
						 $("#complainStausTable").show();
						 
				        	var complainId = item.complainId;
				        	var unitCode = item.unitCode;
				        	var unitDesc = item.unitDesc;
				        	var sectionCode = item.sectionCode;
				        	var sectionDesc = item.sectionDesc;
				        
				        	var userDetails = item.userId + ", "+ item.userName + ", Mob:  " +item.mobileNumber + ", Email:  " +item.emailId;  
				        	
				        	var remarks = item.remarks;
				        	var status = item.complainStatus;
				        	var cucurrentlyWith = item.currentlyWith;

				        				        	
				            $("#complainId").text(complainId);
				            $("#divName").text(unitDesc);
				            $("#secName").text(sectionDesc);
				            $("#userDetails").text(userDetails);
				            $("#status").text(status);
				            $("#currentlyWith").text(cucurrentlyWith);
				            $("#remarks").text(remarks); 
				            
				        })
				}
				 
				
			    })  */
		}
		else {
			
			alert("Enter Complain Id");
		}
		 
	})
	
})

function complainByUserIdSubmitClicked(ele){
	
	var fromDate = $("#fromDate").val().trim();
	var toDate = $("#toDate").val().trim();
	/* var userId = $("#userIDs").val(); */
	var userId = $("#textUserId").val().trim();
	/* if(userId == "-1")
		userId = ""; */
/* 	if(division == "-1")
		division = 0;
 */	
	  	if (fromDate.length <= 0) {
			alert("Select from date."); 				  
		} 
	  	else if(toDate.length <= 0) {
			alert("Select to date");
		}
	  	else if(userId.length <= 0) {
			alert("Enter User Id");
		}
		else{
		
			let date1 = new Date(fromDate);
			let date2 = new Date(toDate);

			if (date1 > date2) {
				
			  alert("To Date must be greater than or equal to From Date");
			  
			} else {
			  
				$.post("ComplainServlet",{operation:"getComplainByUserIdAndDateBetween",fromDate:fromDate,toDate:toDate,userId:userId},function(response, status) {
			        
					$("#complaintDiv").show();
			        var $userTable = $("#complainTableBody");
			        //$userTable.find("tr:gt(0)").remove();
			        $userTable.find("tr").remove();
			        
			        if(response.length == 0){
			        	console.log("data is not there" );
			        	
			        	var tableRow = "<tr  > <td colspan='9' class='noRecord'> No Records Found!!</td></tr>";

						$userTable.append(tableRow);        	
			        }
			        
			        	
			        $.each(response, function(index,item){
			        	
			        	var color = "orange";
			        	if(item.complainStatus == "PENDING")
			        		color = "red";
			        	else if(item.complainStatus == "RESOLVED")
			        		color = "green";
			        		
			        	 var receivedon = item.receivedOn.slice(0, 10);	   
			        	 var updateon = item.updatedOn.slice(0, 10);	   
			            var tableRow = "<tr>" +
			            				"<td>" + "<a href='detailStatus.jsp?complainId="+ item.complainId+"'"+  "target='_blank'>"+item.complainId +"</a>"+ "</td>" +
			            				"<td>" + item.userName + "</td>" +
			            				"<td>" + item.userId + "</td>" +
			            				"<td>" + item.unitDesc + "</td>" +
			            				"<td>" + item.sectionDesc + "</td>" +
			            				"<td>" + item.remarks + "</td>" +
			            				"<td style='font-size: 16px;font-weight: bold;color:"+color+"'>" + item.complainStatus + "</td>" +
			            				"</tr>";

			            $userTable.append(tableRow);
			        })
			    }) 
			}
			 				    
		}	
}

/* function movementClicked(){
	
	
	var complainId =    $("#complainId").text().trim();
	if(complainId.length >0){
		
		$("#movementTable tr").slice(1).remove();			 

		$.post("MovementServlet",{operation:"getAllMovementForComplainId",complainId:complainId}, function(response, status) {
		     
			$("#movementTable").show();
			var $movementTable = $("#movementTable");
			$.each(response, function(index,item){
				
	            var tableRow = "<tr>" +
	            				"<td>"+
	            				"<p class='rowData'>" +"From User:&nbsp"+ item.fromUserId +"&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp"+"   To User:&nbsp"+ item.toUserId +"&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp"+"  On:&nbsp" + item.lastUpdatedOn+"</p>" +
	            				"<p>"+ item.remarks +"</p>" +
	            				"</td>" +
	            				"</tr>";
	            console.log(tableRow);
	            $movementTable.append(tableRow);
	        })	
				
		 })
	}
	 
} */

</script>


</body>
</html>