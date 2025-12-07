

<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<link rel="stylesheet" type="text/css"	href="<%=request.getContextPath()%>/resources/client/css/style.css" />
<script	src="<%=request.getContextPath()%>/resources/client/js/modernizr.custom.63321.js"></script>
<script src="<%=request.getContextPath()%>/resources/client/js/jquery-latest.min.js"></script>
<!-- MenuMaker Plugin -->
<script src="<%=request.getContextPath()%>/resources/client/js//menumaker.min.js"></script>

<style>
.navbar {
	height: 92px;
	background: white;
}

.grounfboder {
	width: 100%;
	background:	url("<%=request.getContextPath()%>/resources/client/images/tit.gif") repeat-x;
	height: 1px;
	box-shadow: 0 1px 4px rgba(0, 0, 0, 0.34);
}
footer {
	clear: both;
	background: -moz-linear-gradient(#007b9b, #043745);
	background: -ms-linear-gradient(#007b9b, #043745);
	background: -o-linear-gradient(#007b9b, #043745);
	background: -webkit-gradient(linear, 0 0, 0 100%, from(#007b9b),
		to(#043745));
	background: -webkit-linear-gradient(#007b9b, #043745);
	background: linear-gradient(#007b9b, #043745);
	height: 2em;
	bottom: 0;
	position: absolute;
	width: 100%;
}

footer p, strong {
	color: #fff;
	font-size: 11px !important;
	line-height: normal !important;
	text-decoration: none;
	font-family: " Arial", Helvetica Neue, Helvetica, sans-serif;
	font-weight: normal !important;
	margin-top: 3px;
	text-align: center;
}
</style>


<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Registration</title>
</head>
<body>
<br>
<br>
<br>
<br>
<br>
<br>
<br>
<br>
<br>
<br>
<br>
<br>
<h2 style="color: green"><center>Thank you! We will contact you soon with additional information.</center></h2>
<br>
<br>
<br>
<br>
<br>
<br>
<br>
<br>
<br>
<br>
<br>
<br>
 <footer id="footerinner" style="height: 1.8em;
padding: 4px;
position: relative;
float: left;
width: 100%;">
   <p>
      <strong style="font-weight: bold; margin-top: 7px;"> © Ariel Ventures, LLC. All rights reserved</strong>
   </p>
</footer>
</body>
<script>
	var pathName = location.pathname;
	var pagname = pathName.substring(pathName.lastIndexOf('/')+1);
	history.pushState(null, null, pagname);
    window.addEventListener('popstate', function(event) {
    history.pushState(null, null, pagname);
    }); 
	
window.onload = function () { Clear(); }
function Clear() {          
    var historyLength=history.length;
    if (historyLength > 0) history.go(-historyLength);
}
$(document).ready(function() {
	setTimeout(function() {
		  window.location.href = "arieleventcenters.html";
		}, 10000);
});
</script>
</html>