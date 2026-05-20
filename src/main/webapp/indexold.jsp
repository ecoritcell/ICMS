<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
     <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>IPS</title>
    <link rel="stylesheet" href="./css/index.css">
    <script type="text/javascript" src="./js/jquery.min.js"></script> 
</head>
<body>
   <div id="wrapper-div">
      <div id="header-div" class="cearfix">
         
         <div id="logo-div" style="text-align: left; float: left;width: 15%;height: 150px; position: relative">
          <img src="./Images/IR_logo.png" style="padding-left: 50px" alt="NA" >
          <h2 style="padding-left: 10px">East Coast Railway</h2>   
         </div>
          
          <div style="width: 70%; float: left">
              <h2 id="header-title" style="">IPS</h2>    
          </div>
          
          <div id="itcentrelogo-div" style="padding-right:10px; padding-top: 10px; text-align: center; float: right; width: 15%; height: 150px">
          <h2>Developed By IT Centre</h2>   
          <img src="./Images/itcentre_logo.png" alt="NA">
         </div>
         
          
      </div>
      
      <div id="navwrapper-div" class="clearfix">
         
          <div id="sidenav-div">
            <h2 id="sidenav-home"> <a id="" href="#">HOME</a>   </h2>
            <ul>                
                <li>
                 <a href="complaint.jsp" target="main-iframe">Complaint</a>   
                </li>
                <li>
                 <a href="status.jsp" target="main-iframe">Status</a>   
                </li>
                <li>
                 <a href="allComplaint.jsp" target="main-iframe">All Complaints</a>   
                </li>
                <li>
                 <a href="login.jsp" target="main-iframe">Login</a>   
                </li>
            </ul>
         </div>
         
          <div id="main-div">
            <iframe id="main-iframe" name="main-iframe" src="welcome.jsp" title=""></iframe>
         </div>
         
      </div>
      
       
   </div>
   
  
   
    
</body>
</html>