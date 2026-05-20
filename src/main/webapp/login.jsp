<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.0/jquery.min.js"></script>
<!-- <script type="text/javascript" src="./js/jquery.min.js"></script>  -->
<link rel="stylesheet" href="./css/login.css">
<link rel="stylesheet" href="./css/loader.css">
<title>Login</title>
</head>
<body>

<div id="wrapperDiv">    
    <div id="loginDiv">
       <div id="childDiv">
       <form action=""  style="text-align: center;">	
       		<p id="loginPara">LOGIN</p>
           <input id="userNameTxt" type="text" placeholder="Enter Username" class="textf" >
           <input id="passwordTxt" type="password" placeholder="Enter Password" class="textf" >
           <input type="button" value="SUBMIT" id="btnLogin" onclick="loginClicked()">
       </form>

		 <a href="forgotPassword.jsp" target="_blank" style="text-align: center; margin-top: 20px;"> <span style="text-align: center; text-decoration: underline;">Forgot Password</span> </a>
           
       </div>
        
    </div>
    
</div>

<script type="text/javascript">

function loginClicked()
{
	let userName =  document.getElementById("userNameTxt").value.trim();
	let password =  document.getElementById("passwordTxt").value.trim();
	if(userName.length==0){
		alert("Enter User Name");
	}
	else if(password.length==0){
		alert("Enter Password");
	}
	else{
		
		$("#btnLogin").text('');
		$("#btnLogin").addClass("loader");
		$.post("LoginUserServlet",{operation:"validateUser", userName:userName,userPassword:password}, function(response, status) {
		     
			$("#btnLogin").text("SUBMIT");
			$("#btnLogin").removeClass("loader"); 
			
			if (response == "login failed"){
				alert("Invalid UserId OR Password");
		    }else if(response == "login successful"){
		    	
		    	console.log("login successful");
		    	window.top.location.reload(true);
		    	/* var bodyIframe = window.top.document.getElementById("bodyIframe");
		    	bodyIframe.src="welcome.jsp";
		    	
		    	var headerIframe = window.top.document.getElementById("headerIframe");
		    	headerIframe.src="header.jsp";
		    	
		    	var navIframe = window.top.document.getElementById("navIframe");
		    	navIframe.src="navigation.jsp"; */
		    }			
			
		  }) 
	}
	
} 

</script>

</body>
</html>