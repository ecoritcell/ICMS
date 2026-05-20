<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
		<meta charset="UTF-8">
         <meta name="viewport" content="width=device-width, initial-scale=1">
 		<script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.0/jquery.min.js"></script>
        <link rel="stylesheet" href="header.css">
		<title>Insert title here</title>
</head>
<body>
<div id="wrapperDiv" >
           
            <div id="leftDiv">
                <img src="./Images/IR_logo.png" class="imageDesign" alt="NO IMAGE">
                <!-- <p style="margin-top: 5px">Indian Railway</p> -->
                <p style="">Indian Railway</p>
            </div>
            
            
            <div id="titleDiv" class="childDiv">
             <p id="titlePara" class="heading">IPAS <br/>COMPLAINT MANAGEMENT SYSTEM</p>               
           
            </div>
            
            
            <div id="loginDiv">
               <p id="loginPara" style="text-align: center; margin-bottom: 10px;">Logged in as<br/>sdf</p>
                <button id="loginBtn" onclick="loginLogoutClicked()">Login</button>             
            </div>
            
            
            <div id="rightDiv" class="childDiv">
                <img src="./Images/IR_logo.png" class="imageDesign" alt="NO IMAGE">
                <p style="">Developed By IT Centre</p>
            </div>
        </div>
        
  <script type="text/javascript">
    
    $(document).ready(function(){
    	
    	 var username = '<%=session.getAttribute("userName")%>';
    	 var userid = '<%=session.getAttribute("userId")%>';
    	 if(username != "null"){
    		 console.log(username);
    		 $("#loginBtn").text("Logout");	 
    		 /* $("#loginPara").text("Logged in as:" +userid ); */
    		 var html = "Logged in as<br/>" + userid;
    		/*  $("#loginPara").text("Logged in as:" +userid ); */
    		 $("#loginPara").html(html);
    		 $("#loginPara").show();
    	 }
    	 else {
    		 
    		 $("#loginBtn").text("Login");
    		 $("#loginPara").text("");
    		 $("#loginPara").hide();
    		 
    	 }
    	 
    })
    
    function loginLogoutClicked(){
    	
    	var username = '<%=session.getAttribute("userName")%>';
   	 	if(username != "null"){
   	 		
   	 	$.post("LogoutUserServlet", function(response, status) {
		     
			console.log("LogoutUserServlet response came");		
			window.top.location.reload(true);
			
		  }) 
   	 		
   	 	}else{
   	 		
   	 		var bodyIframe = window.top.document.getElementById("bodyIframe");
    		bodyIframe.src="login.jsp";
    		
    		var navIframe = window.top.document.getElementById("navIframe");
    		var btnClear = navIframe.contentWindow.document.getElementById("btnClearSelection");
    		btnClear.click();
    		
    		
   	 	}
    	
    }
    
    </script>
</body>
</html>