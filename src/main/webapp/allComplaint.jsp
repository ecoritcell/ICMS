<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
 <meta name="viewport" content="width=device-width, initial-scale=1">
 <link rel="stylesheet" href="./css/application.css">
 <link rel="stylesheet" href="./css/allComplaint.css">
    <title>all complaint</title>
    <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.0/jquery.min.js"></script> 
</head>
<body>

<div id="wrapperDiv" >
<div id="preloader" hidden="true"></div>

<div id="childDiv" >
<!-- <div id="headerDiv" hidden="true">
<button type="button" id="btnUser" class="active" disabled>FROM USER</button>
<button type="button" id="btnDealer">FROM DEALER</button>
</div> -->

<p id="titlePara">ALL COMPLAINTS</p>

<div id="complaintDiv"  >
<table id="userTable">
<!-- <thead> -->
<tr>
<!-- <th width="10%">COMPLAIN ID</th>
<th width="10%">USER NAME</th>
<th width="10%">USER ID</th>
<th width="10%">DIVISION</th>
<th width="10%">SECTION</th>
<th width="43%">REMARKS</th>
<th width="7%">STATUS</th> -->
<th >COMPLAIN ID</th>
<th >USER NAME</th>
<th >USER ID</th>
<th >DIVISION</th>
<th >SECTION</th>
<th >REMARKS</th>
<th >RECEIVED ON</th>
<th >FORWARDED ON</th>
<th >STATUS</th>
</tr>
<!-- </thead> -->

<tbody id="userTableBody">

</tbody>


</table>
</div>

</div>

</div>

<script type="text/javascript">

function loadDataWithStatus()
{
	$("#preloader").show();
	var currentUserId = '<%=session.getAttribute("userId")%>';
	$.post("ComplainServlet",{operation:"selectbyCurrentlyWith",currentlyWith:currentUserId},function(response, status) {
		$("#preloader").hide();
        var $userTable = $("#userTableBody");
        //$userTable.find("tr:gt(0)").remove();
        $userTable.find("tr").remove();
        
        if(response.length == 0){
        	console.log("data is not there" );
        	
        	var tableRow = "<tr  > <td colspan='9' class='noRecord'> No Complaint Received!!</td></tr>";

			$userTable.append(tableRow);        	
        }
        
        	
        $.each(response, function(index,item){
        	
        	var color = "orange";
        	if(item.complainStatus == "PENDING")
        		color = "red";
        		
        	 var receivedon = item.receivedOn.slice(0, 10);	   
        	 var updateon = item.updatedOn.slice(0, 10);	   
            var tableRow = "<tr>" +
            				"<td>" + "<a href='detail.jsp?complainId="+ item.complainId+"'>"+item.complainId +"</a>"+ "</td>" +
            				"<td>" + item.userName + "</td>" +
            				"<td>" + item.userId + "</td>" +
            				"<td>" + item.unitDesc + "</td>" +
            				"<td>" + item.sectionDesc + "</td>" +
            				"<td>" + item.remarks + "</td>" +
            				"<td>" + receivedon + "</td>" +
            				"<td>" + updateon + "</td>" +
            				"<td style='font-size: 16px;font-weight: bold;color:"+color+"'>" + item.complainStatus + "</td>" +
            				"</tr>";

            $userTable.append(tableRow);
        })
    })  
	
}


$(document).ready(function(){

	
	loadDataWithStatus();
	
	<%-- var currentUserLevel = '<%=session.getAttribute("userLevel")%>';
	if(currentUserLevel == "1"){
		$("#headerDiv").show();
		loadDataWithStatus("1");
	}
		
	else{
		$("#headerDiv").hide();
		loadDataWithStatus("2");
	}
		
	
	$("#btnUser").click(function () {
		$("#btnDealer").prop("disabled", false);
		$("#btnDealer").removeClass("active");
		this.className = "active";
		$("#btnUser").prop("disabled", true);
		loadDataWithStatus("1");

		 
	})
	
	$("#btnDealer").click(function () {
		
		$("#btnUser").prop("disabled", false);
		$("#btnUser").removeClass("active");
		this.className = "active";
		$("#btnDealer").prop("disabled", true);
		loadDataWithStatus("2");
		 
	}) --%>
	
})

</script>


</body>


</html>