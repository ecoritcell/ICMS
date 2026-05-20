<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
		<meta charset="UTF-8">
        <meta name="description" content="An interactive getting started guide for Brackets.">
         <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.0/jquery.min.js"></script>
         <!--  <script src="./js/jquery.min.js"></script> -->
        <link rel="stylesheet" href="navigation.css">
		<title>Insert title here</title>
</head>
<body>
	<input type="button" value="" id="btnClearSelection" onclick="removeActive()" hidden="true"> 
<nav>
  <ul>
    <li id="home"><a class="active" href="#" onclick="homeClicked(this)"><img alt="" src="./Icon/home_icon.png" > Home</a></li>
    <li id="inbox" hidden="true" ><a href="#" onclick="inboxClicked(this)"><img alt="" src="./Icon/inbox_icon.png" > Inbox</a></li>
    <li id="addUser" hidden="true"><a href="#" onclick="addUserClicked(this)"><img alt="" src="./Icon/add_user_icon.png" > Add User</a></li>
    <li id="updateUser" hidden="true"><a href="#" onclick="updateUserClicked(this)"><img alt="" src="./Icon/update_user_icon.png" > Update User</a></li>
    <li id="activateDeactivateUser" hidden="true"><a href="#" onclick="activateDeactivateUserClicked(this)"><img alt="" src="./Icon/activate_deactivate_user_icon.png" > Activate/Deactivate User</a></li>
    <li id="changePassword" hidden="true"><a href="#" onclick="changePassword(this)"><img alt="" src="./Icon/change_password_icon.png" > Change Password</a></li>
    <li id="reports" hidden="true"><a href="#" onclick="reportsClicked(this)"><img alt="" src="./Icon/report_icon.png" > Reports</a></li>
    <li id="registerComplaint"><a href="#" onclick="registerComplainedClicked(this)"><img alt="" src="./Icon/register_complain_icon.png" > Register Your Complaint</a></li>
    <li id="checkStatus"><a href="#" onclick="checkStatusClicked(this)"><img alt="" src="./Icon/status_icon.png" > Check Status</a></li>
  </ul>
</nav>

</body>



 <script type="text/javascript">
 
 $(document).ready(function(){
	 
	 var bodyIframe = window.top.document.getElementById("bodyIframe");
 	 bodyIframe.src="welcome.jsp";
 	 
 	var username = '<%=session.getAttribute("userName")%>';
 	console.log("Navigation Page : "+username);
 	 if(username !="null"){
 		 
 		console.log("session exist");	 	
 		var currentUserLevel = '<%=session.getAttribute("userLevel")%>';
 		
 		//If admin
 		if(currentUserLevel == "1"){
 	 		document.getElementById("inbox").hidden =false;
 		 	document.getElementById("addUser").hidden =false;
 		 	document.getElementById("updateUser").hidden =false;
 	 		document.getElementById("activateDeactivateUser").hidden =false;
 		 	document.getElementById("changePassword").hidden =false;
 		 	document.getElementById("reports").hidden =false;
 		 	document.getElementById("registerComplaint").hidden =true;


 		}
 		else{
 			
 			document.getElementById("inbox").hidden =false;
 		 	document.getElementById("addUser").hidden =true;
 		 	document.getElementById("updateUser").hidden =true;
 	 		document.getElementById("activateDeactivateUser").hidden =true;
 		 	document.getElementById("changePassword").hidden =false;
 		 	document.getElementById("registerComplaint").hidden =true;
 		 	document.getElementById("reports").hidden =true;

 		} 		
 		
 	 }
 	 else {
 		 
 		console.log("session expired");
 		document.getElementById("inbox").hidden =true;
 		document.getElementById("addUser").hidden =true;
		document.getElementById("updateUser").hidden =true;
 	 	document.getElementById("activateDeactivateUser").hidden =true;
 		document.getElementById("changePassword").hidden =true;
 		document.getElementById("reports").hidden =true;
		document.getElementById("registerComplaint").hidden =false;
		

 	 }
	 
	  
 })
 
 	function homeClicked(ele){
	 	
	 	changeActive(ele);
		 var bodyIframe = window.top.document.getElementById("bodyIframe");
	 	 bodyIframe.src = "welcome.jsp";
	 	
	 }
	 
	 function inboxClicked(ele)
	 {
		 changeActive(ele);
		 var bodyIframe = window.top.document.getElementById("bodyIframe");
	 	 bodyIframe.src = "allComplaint.jsp"; 
	 }
	 function addUserClicked(ele)
	 {
		 changeActive(ele);
		 var bodyIframe = window.top.document.getElementById("bodyIframe");
	 	 bodyIframe.src = "addUser.jsp"; 
	 }
	 function updateUserClicked(ele)
	 {
		 changeActive(ele);
		 var bodyIframe = window.top.document.getElementById("bodyIframe");
	 	 bodyIframe.src = "updateUser.jsp"; 
	 }
 	function activateDeactivateUserClicked(ele){
 		 changeActive(ele);
		 var bodyIframe = window.top.document.getElementById("bodyIframe");
	 	 bodyIframe.src = "activateUser.jsp"; 
	 }
	 function registerComplainedClicked(ele)
	 {
		 changeActive(ele);
		 var bodyIframe = window.top.document.getElementById("bodyIframe");
	 	 /* bodyIframe.src = "complaint.jsp"; */
		 bodyIframe.src = "registerNewComplaint.jsp";
	 }
	 function checkStatusClicked(ele)
	 {
		 changeActive(ele);
		 var bodyIframe = window.top.document.getElementById("bodyIframe");
	 	 bodyIframe.src = "status.jsp";
	 }
	 
	 function changeActive(ele){
		 $("a").removeClass("active");
		 $(ele).addClass("active");
	 }
	 
	 function removeActive()
	 {
		 $("a").removeClass("active");
	 }
	 
	 function changePassword(ele){
		 
		 changeActive(ele);
		 var bodyIframe = window.top.document.getElementById("bodyIframe");
	 	 bodyIframe.src = "changePassword.jsp";
	 }
	 
	function reportsClicked(ele){
		 
		 changeActive(ele);
		 var bodyIframe = window.top.document.getElementById("bodyIframe");
	 	 bodyIframe.src = "reports.jsp";
	 }
	 

 
 </script>
 
</html>