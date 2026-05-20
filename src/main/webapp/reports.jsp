<%@page import="javax.swing.text.Document"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
 <meta name="viewport" content="width=device-width, initial-scale=1">
 <link rel="stylesheet" href="reports.css">
 <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.0/jquery.min.js"></script> 
<title>Date Wise Report</title>
</head>
<body style=" ">

<div id="wrppaerDiv" >
		<div id="mainDiv">
			<div id="childDiv" style="">
				
				<!-- <div id="typesOfReportDiv">
					<p style="margin-bottom: 10px;font-weight: bold;">SELECT TYPE OF REPORT</p>				
					<select name="typesOfReport" id="typesOfReportSelect"
						class="inputClass" onchange="typeOfReportChanged(this)">
						<option value="-1" selected>--SELECT--</option>
						<option value="1" >Date Wise</option>
						<option value="2" >User Wise</option>
					</select>
				</div> -->

				<div id="dateWiseReportDiv" class="divDesign" >
						<div class="textOnInput">
							<label for="fromDate">From Date <span style="color: red">*</span></label> 
							<input type="date" id="fromDate" name="fromDate" class="inputClass dateField">
						</div>
						
						<div class="textOnInput">
							<label for="toDate">To Date <span style="color: red">*</span></label> 
							<input type="date" id="toDate" name="toDate" class="inputClass dateField"> 
						</div>
						
						<!-- <div class="textOnInput">
							<label for="userIDs">User</label>
						 	<select name="userIDs" id="userIDs" class="inputClass">
								<option value="-1" selected>--SELECT--</option>
							</select> 
						</div> -->

						<div class="textOnInput">
							<label for="Division">Division/HQ</label>
							<select name="Division" id="Division" class="inputClass">
								<option value="-1" selected>--SELECT--</option>
							</select>
						</div>
						
						<input type="button" id="goBtn" value="SUBMIT" onclick="submitClicked(this)" class="inputButtonDesign">
						
					<!-- <form id="dateWiseReportForm" action="#">
					
						
						
						
						
						<label for="userSelectOption">User</label>
						 <select name="userSelectOption" id="userSelectOption" class="inputClass">
							<option value="-1" selected>--SELECT--</option>
						</select> 
						<label for="userSelectOption">User</label>
						 <select name="sectionSelectOption" id="userSelectOption" class="inputClass">
							<option value="-1" selected>--SELECT--</option>
						</select> 
						<input type="button" id="goBtn" value="SUBMIT" onclick="dateWiseClicked(this)" class="inputButtonDesign">
					</form> -->
				</div>
				
			</div>

			<div id="detailDiv" style="" hidden="true">
			
			<table id="tableReport">
				<tr>
					<th>NO. COMPLAINTS RECEIVED</th>
					<th>NO. COMPLAINTS PENDING</th>
					<th>NO. COMPLAINTS IN PROGRESS</th>
					<th>NO. COMPLAINTS RESOLVED</th>
				 </tr>
				 
			</table>
			<br/>
			<br/>
			<br/>
			<a href="#" onclick = "downloadClicked(this)">			
				<input type="button" id="printBtn" value="DOWNLOAD" class="inputButtonDesign"> 
			</a>
			</div>
		</div>	  
</div>
	
<script type="text/javascript">


$(document).ready(function(){
	
	var today = new Date().toJSON().split('T')[0];
	var date = $('.dateField');
	date.attr('max', today);	
	
	/* $.post("LoginUserServlet",{operation:"getAllActiveUserList"}, function(response, status) {
	     
		$("#userIDs option[value != -1]").remove();
	      var $select = $("#userIDs");
	      $.each(response, function(index,item){
	      	var text = item.userName+" : " + item.userId;
	      	var value = item.userId;
	          $("<option>").val(value).text(text).appendTo($select);	        	
	      })		
				
	}) */
	
	$.post("DivisionServlet",function(response, status) {
	        
			$("#Division option[value != -1]").remove();
	        var $select = $("#Division");
	        $.each(response, function(index,item){
	            $("<option>").val(item.unitCode).text(item.unitDesc).appendTo($select);	        	
	        })
	    })
})


function submitClicked(ele){
	
	var fromDate = $("#fromDate").val().trim();
	var toDate = $("#toDate").val().trim();
	/* var userId = $("#userIDs").val(); */
	var division = $("#Division").val();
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
		else{
		
			let date1 = new Date(fromDate);
			let date2 = new Date(toDate);

			if (date1 > date2) {
				
			  alert("To Date must be greater than or equal to From Date");
			  
			} else {
			  
				$.post("ComplainServlet",{operation:"dateWiseReport",fromDate:fromDate, toDate:toDate, division:division}, function(response, status) {			  
					 
					 $("#detailDiv").show();
					 	var $userTable = $("#tableReport");
				        $userTable.find("tr:gt(0)").remove();
				        $.each(response, function(index,item){
				        				        		
				            var tableRow = "<tr>" +
				            				"<td>" + "<a href='#' id='-1' onclick='anchorClicked(this)'>"+item.totalComplainReceived +"</a>"+ "</td>" +
				            				"<td>" + "<a href='#' id='1' onclick='anchorClicked(this)'>"+item.totalComplainPending +"</a>"+ "</td>" +
				            				"<td>" + "<a href='#' id='2' onclick='anchorClicked(this)'>"+item.totalComplainInProgress +"</a>"+ "</td>" +
				            				"<td>" + "<a href='#' id='0' onclick='anchorClicked(this)'>"+item.totalComplainResolved +"</a>"+ "</td>" +			            			
				            				"</tr>";
				            $userTable.append(tableRow);
				        })				
				  }) 
			}
			 				    
		}
}

/* function userWiseClicked(ele){
	alert("as");
} */

function anchorClicked(ele)
{
		var aid = $(ele).prop('id');
		var avalue = $(ele).text();
		if (avalue != "0") {
			
			var fromDate = $("#fromDate").val().trim();
			var toDate = $("#toDate").val().trim();						
			var division = $("#Division").val();
			var divisionName = $("#Division :selected").text();
			
			var reportWindow_Width = 800;
			var reportWindow_Height = 700;
			
			/* window.open("https://www.w3schools.com", "_blank", "toolbar=yes,scrollbars=yes,resizable=yes,top=500,left=500,width=400,height=400"); */
			
			window.open("Generate Report", "Report",  "toolbar=yes,scrollbars=yes,resizable=yes,top=0,left=500,width=" + reportWindow_Width + ", height = " + reportWindow_Height);

		    //Hidden Form
		    var form = document.createElement("form");
		    form.setAttribute("method", "post");
		    form.setAttribute("action", "generatePDF.jsp");
		    form.setAttribute("target", "Report");

		    //Hidden Field
		    var hiddenField1 = document.createElement("input");
		    var hiddenField2 = document.createElement("input");
		    var hiddenField3 = document.createElement("input");
		    var hiddenField4 = document.createElement("input");
		    var hiddenField5 = document.createElement("input");

		    //From Date
		    hiddenField1.setAttribute("type", "hidden");
		    hiddenField1.setAttribute("id", "fromDate");
		    hiddenField1.setAttribute("name", "fromDate");
		    hiddenField1.setAttribute("value", fromDate);

		    //To Date
		    hiddenField2.setAttribute("type", "hidden");
		    hiddenField2.setAttribute("id", "toDate");
		    hiddenField2.setAttribute("name", "toDate");
		    hiddenField2.setAttribute("value", toDate);
		    
		    //Division/HQ
		    hiddenField3.setAttribute("type", "hidden");
		    hiddenField3.setAttribute("id", "division");
		    hiddenField3.setAttribute("name", "division");
		    hiddenField3.setAttribute("value", division);
		    
		  		    
		  	//Complaint Status
		    hiddenField4.setAttribute("type", "hidden");
		    hiddenField4.setAttribute("id", "complainStatus");
		    hiddenField4.setAttribute("name", "complainStatus");
		    hiddenField4.setAttribute("value", aid);
		    
		    //Division/HQ/NAME
		    hiddenField5.setAttribute("type", "hidden");
		    hiddenField5.setAttribute("id", "divisionName");
		    hiddenField5.setAttribute("name", "divisionName");
		    hiddenField5.setAttribute("value", divisionName);

		    form.appendChild(hiddenField1);
		    form.appendChild(hiddenField2);
		    form.appendChild(hiddenField3);
		    form.appendChild(hiddenField4);
		    form.appendChild(hiddenField5);

		    document.body.appendChild(form);
		    form.submit();

		}
		else{
			
			alert("Value is zero");
		}

		
}

function downloadClicked(ele)
{
	var fromDate = $("#fromDate").val().trim();
	var toDate = $("#toDate").val().trim();
	var unitCode = $("#Division").val();
	var unitDesc = $("#Division :selected").text();
	ele.href='GeneratePdfServlet?operation=insert&fromDate=' + fromDate +'&toDate='+toDate + '&unitCode='+unitCode +'&unitDesc='+unitDesc;
	return true;
}

/* function typeOfReportChanged(ele) {

		$("#detailDiv").hide();
		var selVal = $(ele).val();
		if (selVal == "1") {

			$("#dateWiseReportDiv").show();
			$("#dateWiseReportForm").show();

			$("#userWiseReportDiv").hide();
			$("#userWiseReportForm").hide();

		} else if (selVal == "2") {

			$("#dateWiseReportDiv").hide();
			$("#dateWiseReportForm").hide();

			$("#userWiseReportDiv").show();
			$("#userWiseReportForm").show();
		} else {

			$("#dateWiseReportDiv").hide();
			$("#dateWiseReportForm").hide();

			$("#userWiseReportDiv").hide();
			$("#userWiseReportForm").hide();
		}
} */
</script>


</body>
</html>