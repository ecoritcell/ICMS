<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<% String fromDate = request.getParameter("fromDate");%>
<% String toDate = request.getParameter("toDate");%>
<% String division = request.getParameter("division");%>
<% String divisionName = request.getParameter("divisionName");%>
<% String complainStatus = request.getParameter("complainStatus");%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Report</title>
 <meta name="viewport" content="width=device-width, initial-scale=1">
 <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.0/jquery.min.js"></script> 
 <link rel="stylesheet" href="generatePDF.css">
</head>
<body>

	<div>
		<div>
			<p id="title" style="text-align: center;font-weight: bold; font-size: 20px"></p>
		</div>
		<div>
		<table id="tableReport" style="table-layout: auto;width: 100%">
		</table>
		
		<input type="button" id="printBtn" value="PRINT" onclick="printClicked(this)" class="inputButtonDesign">		
		</div>
		
	</div>

</body>

<script type="text/javascript">

var fromDate ="<%=fromDate%>";
var toDate ="<%=toDate%>";
var division ="<%=division%>";
var divisiontext ="<%=divisionName%>";
var complainStatus ="<%=complainStatus%>";

var headingText ="";
if(complainStatus == "0"){
	headingText = "RESOLVED COMPLAINT DETAILS (From:"+ fromDate+ " To:"+toDate+")";		
}
else if(complainStatus == "1"){
	headingText = "PENDING COMPLAINT DETAILS (From:"+ fromDate+ " To:"+toDate+")";
}
else if(complainStatus == "2"){
	headingText = "UNDER PROCESS COMPLAINT DETAILS (From:"+ fromDate+ " To:"+toDate+")";
}
else{
	headingText = "COMPLAINT DETAILS (From:"+ fromDate+ " To:"+toDate+")";
}

if(division !="-1")
	headingText = "<u>"+headingText +"</u>"+ "<br/> <u>For "+divisiontext + "</u>";
else
	headingText = "<u>" + headingText + "</u>";
		

$("#title").html(headingText);

$(document).ready(function(){
		
	$.post("ComplainServlet",{operation:"getDateWiseComplainReport",fromDate:fromDate, toDate:toDate,division:division,complainStatus:complainStatus}, function(response, status) {			  
		 
		 	var $userTable = $("#tableReport");
	        /* $userTable.remove();	   */      
	        
	        if(complainStatus == "1" || complainStatus == "2"){
	        	var tableRow = "<tr>" +
				"<th>Sl No.</th>" +
				"<th>Complain Id</th>"+
				"<th>Complain Desc.</th>"+
				"<th width='100px'>Receiven On</th>"+
				"<th>Status</th>"+
				"<th>Currently With</th>"+
				"<th>No. Of Days</th>"+
				"</tr>";
				$userTable.append(tableRow);
	        }
	        else if(complainStatus == "-1"){
	        	
	        	var tableRow = "<tr>" +
				"<th>Sl No.</th>" +
				"<th>Complain Id</th>"+
				"<th>Complain Desc.</th>"+
				"<th width='100px'>Receiven On</th>"+
				"<th>Status</th>"+
				"</tr>";
				$userTable.append(tableRow);
	        }	
			else if(complainStatus == "0"){
	        	
	        	var tableRow = "<tr>" +
				"<th>Sl No.</th>" +
				"<th>Complain Id</th>"+
				"<th>Complain Desc.</th>"+
				"<th width='100px'>Receiven On</th>"+
				"<th width='100px'>Resolved On</th>"+
				"<th>Status</th>"+
				"</tr>";
				$userTable.append(tableRow);
	        }	
	        
			var count = 1;
			
			var currentDate = new Date().toJSON().slice(0, 10);
	   		 var date1 = new Date(currentDate);

	        $.each(response, function(index,item){

	       		 var receivedon = item.receivedOn.slice(0, 10);	        	

	        	 if(complainStatus == "1" || complainStatus == "2"){
	        	 
	        		 var date2 = new Date(receivedon);
	        		 var diffDays = Math.ceil((date1.getTime() - date2.getTime()) / (1000 * 60 * 60 * 24));
	        		 
	 	            var tableRow = "<tr>" +
    				"<td>" +count + "</td>" +
    				"<td>" +item.complainId + "</td>" +
    				"<td>" +item.remarks +"</td>" +
    				"<td>" +receivedon +"</td>" +
    				"<td>" +item.complainStatus+ "</td>" +
    				"<td>" +item.currentlyWith+ "</td>" +
    				"<td>" +diffDays+ "</td>" +
    				"</tr>";
				    $userTable.append(tableRow);

	        	 }
	        	 else if(complainStatus == "-1"){
	        		 
	        		 var tableRow = "<tr>" +
	    				"<td>" +count + "</td>" +
	    				"<td>" +item.complainId + "</td>" +
	    				"<td>" +item.remarks +"</td>" +
	    				"<td>" +receivedon +"</td>" +
	    				"<td>" +item.complainStatus+ "</td>" +
	    				"</tr>";
					    $userTable.append(tableRow);
	        		 
	        	 }
 				else if(complainStatus == "0"){
	        		 
 		       		var updatedon = item.updatedOn.slice(0, 10);	        	

	        		 var tableRow = "<tr>" +
	    				"<td>" +count + "</td>" +
	    				"<td>" +item.complainId + "</td>" +
	    				"<td>" +item.remarks +"</td>" +
	    				"<td>" +receivedon +"</td>" +
	    				"<td>" +updatedon +"</td>" +
	    				"<td>" +item.complainStatus+ "</td>" +
	    				"</tr>";
					    $userTable.append(tableRow);
	        		 
	        	 }
	            count +=1;
	        })				
	  })
    
})

function printClicked(ele){
	
	window.print();
}

</script>

</html>