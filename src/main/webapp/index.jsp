<%@page import="org.apache.jasper.tagplugins.jstl.core.Import"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="stylesheet" href="./css/index.css">
<title>ICMS</title>
<link rel="stylesheet" href="index.css">
</head>
<body style="background-color:  #9D9D9D;">
        
        <div id="headerDiv" style="height: 12vh;">
            <iframe id="headerIframe" src="header.jsp" scrolling="no" style="height: 100%;width: 100%;overflow: hidden"></iframe>
        </div>
        
        <div id="mainDiv" style="height: 84vh; display: flex">
            
            <div id="navDiv" style="width: 15%; background-color: white; ">
               <iframe id="navIframe" src="navigation.jsp" style="height: 100%;width: 100%;"></iframe>

            </div>
            <div id="bodyDiv" style="width: 85%; border: 2px solid darkgray;">
                <iframe id="bodyIframe" src="" style="height: 100%;width: 100%;" ></iframe>
            </div>
        </div>
        
        <div id="footerDiv" style="height: 4vh; width: 100%;background-color:#65647C; display:flex;justify-content: center;align-items:center;">
        
        	<p style="color: white;font-weight: bold;font-size: 20px;">
        	© DESIGNED, DEVELOPED AND MAINTAINED BY IT CENTRE/ECoR/BBS</p>
            
        </div>
                    
        <script type="text/javascript">
        
        </script>
        
        
    </body>
</html>