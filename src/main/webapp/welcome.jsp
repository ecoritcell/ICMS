<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
 <meta name="viewport" content="width=device-width, initial-scale=1">
 <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.0/jquery.min.js"></script> 
<title>Insert title here</title>
<style type="text/css">
.titleDesign{

font-size: 35px;
color: #D3E0EA;
font-weight: bold;
font-style: italic;
text-shadow: 0px 0px 5px black;
animation: fadeIn 2.5s linear forwards;
}
@keyframes fadeIn {
    0% {
        opacity: 0
    }

    100% {
        opacity: 1;
    }
}
</style>
</head>
<body>

	<div id="wrapperDiv">
	
	<div id="childDiv" style="text-align: center;">
	
	
	<img alt="" src="./Images/G20_logo.png" style="height: 300px;width: 300px;">
		<p id="welcomePara" class="titleDesign">WELCOME <br/>TO <br/>IPAS COMPLAINT MANAGEMENT SYSTEM</p>
	</div>
	</div>
	
</body>

<script type="text/javascript">

$(document).ready(function(){
	
	
	 var username = '<%=session.getAttribute("userName")%>';
	 if(username != "null"){
		 console.log(username);
		 $("#welcomePara").html("WELCOME " + username +"<br/> TO <br/> IPAS COMPLAIN MANAGEMENT SYSTEM");	 
	 }
	 else {
		 
		 $("#welcomePara").html("WELCOME <br/>TO <br/>IPAS COMPLAIN MANAGEMENT SYSTEM");
	 }
	 
})

</script>

</html>