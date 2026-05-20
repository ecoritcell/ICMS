<%@page import="org.apache.jasper.tagplugins.jstl.core.Import"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@page import="application.*" %>
<%@page import="java.io.File" %>

 <% String complainId = request.getParameter("complainId");%>
 <% String fileDirectory = AppConfig.getUploadImageDirectory();%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link rel="stylesheet" href="detail.css">
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.0/jquery.min.js"></script>
<title>Insert title here</title>
</head>
<body>
  <div id="wrapperDiv">
          
          <div id="mainDiv" style="">
          
              <div id="detailDiv" style="width: 100%;" hidden="true">
              
                 <div id="complainDetailDiv">
                  
                     <p style="margin-bottom: 5px" class="heading">COMPLAIN DETAILS</p>
                  <table id="detailTable" style="width: 100%" >
                    <tr>
                        <td id="complainId">Complain Id</td>
                        <td id="complainIdVal"></td>
                        <td id="userId">User Id</td>
	                    <td id="userIdVal"></td>
                        <td id="name">Name</td>
	                    <td id="nameVal"> </td>	                    
                        <td id="division">Division</td>
                    	<td id="divisionVal"></td>
                    	<td id="document" style="text-align: center;">Attachment</td>
                    	
                    </tr>
	                <tr>
	                    <td id="section">Section</td>
                    	<td id="sectionVal"></td>	                
	                    <td id="mobile">Mobile</td>
	                    <td id="mobileVal"> </td>
	                    <td id="email-id">Email-id</td>
	                    <td id="email-id-val"> </td>
	                    <td id="submitted-on">Submitted-On</td>
	                    <td id="submitted-on-val"> </td>
	                    <td id="document-val" style="text-align: center;"> <a href=""></a> </td>
               		</tr>                      
                </table>   
                </div>
                
                
                <div id="remarksDiv">
                
                    <p style="margin-bottom: 5px;margin-top: 5px;" class="heading">REMARKS</p>
                    <div id="remarksTblDiv"style="">
                    	<table id="remarksTable" >
       					</table>
                    </div>
                	
                
                </div>                  
               
                <div style="width: 100%;padding: 10px">
                <p style="margin-bottom: 5px" class="heading" >ENTER REMARKS:</p>
                <textarea name="" id="remarksTextArea"  rows="7" style="background-color:#CACFD2;width: 40%;border-radius: 10px; resize: none;padding: 10px"></textarea>    
                </div>
                
                <div style="width: 100%;padding: 10px" id="radioDiv" hidden="true">
                    <input type="radio" id="Forward" name="status" value="Forward" checked onchange="radioValueChanged(this)">
                    <label for="Forward">Forward</label> &nbsp;&nbsp;&nbsp;
                    <input type="radio" id="Close" name="status" value="Close" onchange="radioValueChanged(this)">
                    <label for="Close">Resolve</label> 
                </div>
                
                <div id="forwardDiv" style="width: 100%;padding: 10px">
                    <select name="" id="forwardIds" style="height: 40px;width: 300px;border: 1px gray solid;border-radius: 5px;padding: 10px;">
                        <option value="-1" selected>---Select---</option>
                    </select>
                    <button id="btnForward" onclick="btnForwardCliCked()">Forward</button>
                </div>
                <div id="closeDiv" style="width: 100%;padding: 10px;" hidden="true">                    
                    <button id="btnClose" onclick="btnCloseCliCked()">RESOLVE</button>
                </div>
          </div>
          
    
          </div>
                     
       </div>
       
 <script type="text/javascript">
    
    $(document).ready(function(){
    	
    	var compId ="<%=complainId%>"; 
    	
    	if(compId.length > 0){
    		
    		 $.post("ComplainServlet",{operation:"select",complainId:compId}, function(response, status) {
			     
 				 $("#detailDiv").show();
 				/*  $("#remarksDiv").show(); */
 				var currentUserLevel = '<%=session.getAttribute("userLevel")%>';
 				if(currentUserLevel == "1"){
 					$("#radioDiv").show();
 				}
 				else{
 					$("#radioDiv").hide();
 				}
 					
 					
 				if (jQuery.isEmptyObject(response)){
 					
 			       console.log("Unable to fetch data");
 			    }
 				else {
 					
 					$.each(response, function(index,item){
 						 						 
 				        	var complainId = item.complainId;
 				        	/* var unitCode = item.unitCode; */
 				        	var unitDesc = item.unitDesc;
 				        	/* var sectionCode = item.sectionCode; */
 				        	var sectionDesc = item.sectionDesc;
 				        	var userId = item.userId;
 				        	var userName = item.userName;
 				        	var mobileNumer = item.mobileNumber;
 				        	var emailId = item.emailId;
 				        	var receivedOn = item.receivedOn;
 				        	var fileName = item.fileName;
 				        /* 	 var remarks = item.remarks; */
 				        	/*var status = item.complainStatus;
 				        	var currentlyWith = item.currentlyWith; */
 				        				        	
 				            $("#complainIdVal").text(complainId);
 				            $("#divisionVal").text(unitDesc);
 				            $("#sectionVal").text(sectionDesc);
 				            $("#userIdVal").text(userId);
 				           $("#nameVal").text(userName);
 				            $("#mobileVal").text(mobileNumer);
 			 	            $("#email-id-val").text(emailId);
 				         	$("#submitted-on-val").text(receivedOn);
 				         	
 				         	if(fileName.length > 0){
 				         		
 				         		var fileSeparator = "/";
 				         		var filedirectory ="<%=fileDirectory%>";
 				         		var filepath = "."+fileSeparator + filedirectory + fileSeparator + fileName;
 				         		/* filepath = filepath + "/"+fileName;
 				         		console.log("File path: " +filepath); */
	 				           	var extension = fileName.split('.').pop();
	 				           	extension = extension.toLowerCase();
	 				           	var anchorHtml = "";
	 				           	if(extension == "pdf"){
	 				           	anchorHtml = "<a href='" +filepath + "' target='_blank'> <img alt='' src='./Images/icon-pdf.png'> </a> ";
	 				           	
	 				           	/* $("#document-val").html("pdf") ; */
	 				         	}
	 				         	else{
	 				         		
	 				         		anchorHtml = "<a href='" +filepath + "' target='_blank'> <img alt='' src='./Images/icon-image.png'> </a> ";
	 				         		/* anchorHtml = "<a href='openFile.jsp' target='_blank'> <img alt='' src='./Images/icon-image.png'> </a> "; */
	 				         		/* $("#document-val").html ("<a href='' target='_blank'> <img alt='' src='./Images/icon-image.png'> </a>"); */
	 				         		/* $("#document-val").html("Image"); */
	 				         	}
	 				           	
	 				          /*  console.log("extension :" +anchorHtml); */
	 				           $("#document-val").html(anchorHtml);
 				         	}
 				         	else{
 				         		$("#document-val").html("No Document Attached.");
 				         	}
 				         	
 				          /*  $("#remarksVal").text(remarks); */
 				            
 				            /* $("#mobileNoVal").text(status);
 				            $("#currentlyWith").text(currentlyWith);
 				            $("#remarks").text(remarks);  */
 				            
 				        })
 				}
 				 
 				
 			    }) 
 			    
 			    
 			   $.post("LoginUserServlet",{operation:"getAllUserListExceptCurrentUser"}, function(response, status) {
 				     
 				  $("#forwardIds option[value != -1]").remove();
			        var $select = $("#forwardIds");
			        $.each(response, function(index,item){
			        	var text = item.userName+" : " + item.userId;
			        	var value = item.userId;
			            $("<option>").val(value).text(text).appendTo($select);	        	
			        })		
 					
 			 })
 			 
 			 $.post("MovementServlet",{operation:"getAllMovementForComplainId",complainId:compId}, function(response, status) {
 				     
 				var $remarksTableBody = $("#remarksTable");
 				$.each(response, function(index,item){
 					
 					
 					
 		            var tableRow = "<tr>" +
 		            				"<td>"+
 		            				"<p class='rowData'>" +"From User:&nbsp"+ item.fromUserId +"&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp"+"   To User:&nbsp"+ item.toUserId +"&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp"+"  On:&nbsp" + item.lastUpdatedOn+"</p>" +
 		            				"<p>"+ item.remarks +"</p>" +
 		            				"</td>" +
 		            				"</tr>";
 		            /* console.log(tableRow); */
 		            $remarksTableBody.append(tableRow);
 		        })	
 					
 			 })
			
		}
		else {
			
			console.log("Complain Id is : "+compId);
		}
    	
	})
	
	function btnForwardCliCked(){
    	
    	var remarks =  $("#remarksTextArea").val().trim();
    	if(remarks.length > 0){
    		
    		var forwardToUserId = $("#forwardIds").val();
        	if(forwardToUserId == "-1"){
        		alert("Select user Ids.");    		
        	}else{
        		
        		var compId ="<%=complainId%>"; 
        		var fromUserId = '<%=session.getAttribute("userId")%>';
        		$.post("MovementServlet",{operation:"insert",complainId:compId,fromUserId:fromUserId,toUserId:forwardToUserId,remarks:remarks,status:"2"}, function(response, status) {
				     
   				  if(response != "-1"){
   					alert("Case successfully forwarded to : "+ forwardToUserId);  
   					var bodyIframe = window.top.document.getElementById("bodyIframe");
   			 	 	bodyIframe.src = "allComplaint.jsp";
   				}else {
   					
   					alert("Erroe occured please contact administrator.");  
   				}   				  
   					
   			 }) 
        		
        	}
        	
    	}else{
    		alert("Enter remarks.");
    	}
    	
    	
    		
    }
    	
    function radioValueChanged(radio){
    	if(radio.value == "Forward"){
    		 $("#forwardDiv").show();
			 $("#closeDiv").hide();
    	}
    	else{
    		 $("#forwardDiv").hide();
			 $("#closeDiv").show();
    	}
    		
    }
    
    function btnCloseCliCked(){
    	
    	var remarks =  $("#remarksTextArea").val().trim();
    	if(remarks.length > 0){
    		var compId ="<%=complainId%>"; 
    		var fromUserId = '<%=session.getAttribute("userId")%>';
    		var toUserId = $("#userIdVal").text();
    		$.post("MovementServlet",{operation:"insert",complainId:compId,fromUserId:fromUserId,toUserId:toUserId,remarks:remarks,status:"0"}, function(response, status) {
			     
				  if(response != "-1"){
					alert("Issue closed successfully.");  
					var bodyIframe = window.top.document.getElementById("bodyIframe");
			 	 	bodyIframe.src = "allComplaint.jsp";
				}else {
					
					alert("Erroe occured please contact administrator.");  
				}   
				  
    		})
    	}
    	else{
    		alert("Enter remarks.");
    	}
    }
    
</script>
</body>
</html>