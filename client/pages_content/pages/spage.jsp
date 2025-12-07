<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib  prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ include file="noscript.jsp"%>
<c:set var="pathValue1" value="${pageContext.request.contextPath}" />
<c:set var="pathValue2" value="${requestScope['javax.servlet.forward.servlet_path']}" />
<html>
<head>

<meta http-equiv="x-ua-compatible"  content="IE=edge">
</head>



  
<script type="text/javascript" src="<%=request.getContextPath()%>/resources/js/jquery-1.10.2.min.js">

</script>

<link href="${pathValue1}/resources/css/participantRegForm.css" rel="stylesheet" type="text/css" media="all">
<script type="text/javascript"
	src="${pathValue1}/resources/js/jquery.blockUI.js"></script>
<script type="text/javascript"
	src="${pathValue1}/resources/js/jquery.alphanum.js"></script>
<script type="text/javascript"
	src="${pathValue1}/resources/js/jquery.autotab.min.js"></script>
<script type="text/javascript"
	src="${pathValue1}/resources/js/jquery.validate.js"></script>
<script type="text/javascript"
	src="${pathValue1}/resources/js/jquery.alphanum.js"></script>
<script type="text/javascript"
	src="${pathValue1}/resources/js/particpantRegFormAbw.js"></script> 


<style type="text/css">

.tbn	
{
	font-family: Arial, Helvetica, sans-serif; 
	font-size: 13px; 
	font-style: normal; 
	font-weight: bold;
	color: #ffffff;
	/* background-image: url(images/tab_back1.gif) */
}

</style>

	<div id="page" align="center">
	<br><br><br><br>
	${data}
	<br><br>
	</div>