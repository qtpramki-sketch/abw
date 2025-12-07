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



  
<script type="text/javascript" src="<%=request.getContextPath()%>/resources/js/jquery-1.10.2.min.js"></script>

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
	src="${pathValue1}/resources/js/participantRegForm.js"></script> 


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
<c:choose>
<c:when test="${eventInfo.status eq 'Y'}">
<div id="wrapper">
	<div id="page">
	<br>
		<table width="100%" align="center">
			<tr align="center">
				<td><font
					size="4" face="Verdana" color="#107B0B" align="center">${eventInfo.eventTitle}</font> 
					<br /> <font size="2" face="Verdana" color="#E46D0A" align="center">
					<fmt:formatDate pattern="EEEE, MMMM dd, yyyy;" value="${eventInfo.eventStartDate}" /> TIME:  <fmt:formatDate pattern="hh:mm a" value="${eventInfo.eventStartDate}" />
					- <fmt:formatDate pattern="hh:mm a" value="${eventInfo.eventEndDate}" /> 
					<%-- <c:if test="${not empty eventInfo.instructions}"> - <fmt:formatDate pattern="hh:mm a" value="${eventInfo.eventEndDate}" /></c:if> --%>
				</font> <br /> <font size="2" face="Verdana" color="#E46D0A"
					align="center">LOCATION: ${eventInfo.eventLocation}</font></td>
			</tr>
		</table>






		<form:form modelAttribute="participants" method="post" name="registerEvents" cssClass="form-horizontal" id="regForm">
           
			<table width="100%" align="left">
			<input type="hidden" id="refresh" value="no">
			<input type="hidden" id="sponsorAmount" value="${sponsorAmount}"/>
			<input type="hidden" id="sponsorAmount1" value="${sponsorAmount1}"/>
			<input type="hidden" id="sponsorAmount2" value="${sponsorAmount2}"/>
			<input type="hidden" id="sponsorFlag" value="false"/>
			<input type="hidden" id="pathValue2" value="${pathValue2}">
				<tr>
					<td>
						<TABLE border="0" cellpadding="0" cellspacing="0" width="75%"
							align="center" height="20px">
							<TR height="22px">
								<TD colspan="2" class="title-nav1"><b><font
										color="#ffffff" face="Arial Narrow" size="2">&nbsp;
											Registration Information </font></b></TD>

							</TR>
							<!-- <tr height="10px">
								<td>&nbsp;</td>
							</tr> -->
							<tr>
								<td colspan="2" align="right"> <span class="required">*</span>
									- Mandatory </td>
							</tr>
                            <tr>
                            <td colspan="2">
                            <ul id="errorMessagesBox" style="list-style: none; text-align: left; padding-left: 35%;"></ul>
                            </td>
                            </tr> 
						</TABLE>
					</td>
				</tr>
			</table>

			 <div class="message_list">
				<div class="module_content">

					<div class="form-horizontal">

						<form:hidden path="pricePerAttendee" id="amt" value="${eventInfo.registrationAmount}" />
						<form:hidden path="totalPrice" id="totalAmt" value="${eventInfo.registrationAmount}" />
						
						<form:hidden path="eventId.eventId"  value="${eventInfo.eventId}" />
						<div id="mainUser">
						<div class="control-group">
							<label class="control-label" for="selectContent"> First
								Name<span class="required">*</span>
							</label>

							<div class="controls">
							<form:input path="firstName" id="firstname" maxlength="50" size="30" cssClass="fb" />
							</div>
						</div>
						<div class="control-group">
							<label class="control-label" for="selectContent"> Last
								Name <span class="required">*</span>
							</label>

							<div class="controls">
							<form:input path="lastName" id="lastname" maxlength="50" size="30" cssClass="fb" />
							</div>
						</div>

						<div class="control-group">
							<label class="control-label" for="selectContent"> Title</label>

							<div class="controls">
							<form:input path="title" id="title" maxlength="50" size="30" cssClass="fb" />
							</div>
						</div>

						<div class="control-group">
							<label class="control-label" for="selectContent">
								Organization <span id="ospan" class="required">*</span> 
							</label>

							<div class="controls">
							<form:input path="organization" id="organization" maxlength="50" size="30" cssClass="fb" />
							</div>
						</div>

						<div class="control-group">
							<label class="control-label" for="selectContent">Email <span
								class="required">*</span></label>
							<div class="controls">
							<form:input path="email" id="email" maxlength="50" size="30" cssClass="fb" />
							</div>
						</div>
						<div class="control-group">
							<label class="control-label" for="selectContent"> Phone <span
								class="required">*</span></label>

							<div class="controls">
							    <form:input path="phoneA" id="phone1" maxlength="3" cssClass="box four" />
								-
								<form:input path="phoneB" id="phone2" maxlength="3" cssClass="box four" />
								-
								<form:input path="phoneC" id="phone3" maxlength="4" cssClass="box four" />
							</div>
						</div>
						
					<div class="control-group" id="sponsorGroup">
							<label class="control-label" for="selectContent">Member Type <span class="required">*</span>
								</label>
							<div class="controls">
							<input	type="radio" value="2" name="tableSponsorId.tableSponsorId"	/>Person / $ 25<br>
							<input	type="radio" value="7" name="tableSponsorId.tableSponsorId"	/>Student / $10&nbsp;<b style="color: red">(will need to provide student ID)</b><br>
							<input type="radio" value="6"	name="tableSponsorId.tableSponsorId" />Guest / No charge
							<!-- <input type="radio" value="1" name="tableSponsorId.tableSponsorId"/>Table Sponsor $800 / (8 persons) --><br>
<!-- 							<input type="radio" value="6" name="tableSponsorId.tableSponsorId"/>Supporting Sponsor $1500 / (8 persons) 
 -->								
							</div>
							</div>
						</div>
						<div class="control-group" id="paymentGroup">
						
							<label class="control-label" for="selectContent">Select
								Payment Type <span class="required">*</span>
								</label>
							<div class="controls">
							<input type="radio" value="3"	name="paymentTypeId.paymentTypeId"	onclick="hideShow('0');" />Payment by Credit Card 
							<input type="radio" value="4"	name="paymentTypeId.paymentTypeId" 	onclick="hideShow('1');" />Payment by Check / Phone
							
							
							
							</div>
							
							</div>
							<table width="100%" border="0" cellspacing="0" cellpadding="0"	align="left" class="para">
								<tr>
									<td>&nbsp;
									<fmt:setLocale value="en_US" scope="session"/>
                                    <fmt:formatNumber value="${eventInfo.registrationAmount}" type="currency" var="amount"/> 
									</td>
									<td>
										<div id='div1' style="display: none;">
											<table width="100%" border="0" cellspacing="2"
												cellpadding="3">
												<tr class="checkInfo">
													<td width="3%">&nbsp;</td>
													<td width="80%" style="line-height: 25px;" align="center">PLEASE CALL (216)-577-2420  TO MAKE A PAYMENT BY CREDIT CARD OR SEND A CHECK for 
                                                        <span id="TotalToPaid1"><b>${amount}</b></span>
                                                         TO THE FOLLOWING ADDRESS
														<br />
														<b>Ariel International Center</b><br> ATTN: ${eventInfo.eventTitle}
														<br> 1163 East 40th Street, Suite 201,<br> Cleveland, OH 44114
													</b>
													</td>
												</tr>
												<tr class="cardInfo" style="text-align: center;">
													<td width="4%">&nbsp;</td>
													<td width="96%" style="line-height: 25px; ">
													<span id="perPrice"><strong>Price:
															${amount} per person</strong></span>
															
															</td>
												</tr>
												<tr>
													<td width="4%">&nbsp;</td>
													<td width="96%" style="line-height: 25px;" align="center"><strong>Attendee(s) Details</strong></td>
												</tr>
												<tr>
													<td width="4%">&nbsp;</td>
													<td align="center">
														<div id="payNowBut">
															<strong>Number of person(s)</strong><span class="star">*</span>
															
															 <form:select path="noAttendess" id="quantity" onchange="javascript: SwitchHiddenDiv(this.value)">
                                                                  <c:forEach var="i" begin="1" end="25">
                                                                      <form:option value="${i}" label="${i}" />
                                                                  </c:forEach>
                                                              </form:select>
															
															<span><b style="color: red"><span
																	id="TotalToPaid">Total Cost : ${amount}</span></b></span> <br> <br>
															<table id="id1" align="center" border="0">
																<thead>
																	<tr align="center">
																		<th>S.No</th>
																		<th>First Name<span	class="required">*</span></th>
																		<th>last Name<span class="required">*</span></th>
																		<th>Email</th>
																		<th>Phone</th>
																		<th>Name of the Organization</th>
																	</tr>
																</thead>
																<tbody>
																	 <tr >
																		<td>1</td>
																		<td><input type="text"
																			name="eventAttendeeDetailsList[0].firstName"
																			id="firstnameone0" value="" style="width: 100px" /></td>
																		<td><input type="text"
																			name="eventAttendeeDetailsList[0].lastName"
																			id="lastnameone0" value="" style="width: 100px" /></td>
																		<td><input type="text"
																			name="eventAttendeeDetailsList[0].email"
																			id="emailone0" value="" style="width: 170px" /></td>
																		<td><input type="text"
																			name="eventAttendeeDetailsList[0].phone"
																			id="phoneone0" value="" style="width: 100px" /></td>
																		<td><input type="text"
																			name="eventAttendeeDetailsList[0].organization"
																			id="organizationone0" value="" style="width: 130px" />
																	</tr> 
																</tbody>
															</table>
														</div>

													</td>
												</tr>
												<tr class="checkInfo">
													<td>&nbsp;</td>
													<td align="center">For any questions call <b>(216)-577-2420</b>.
													</td>
												</tr>
												<tr class="cardInfo">
													<td colspan="2">&nbsp;
													<span style="float:left;padding-left:13%;"><b>Billing Address</b></span>
													<div class="control-group">
							<label class="control-label" for="selectContent">Address
								1<span class="required">*</span>
							</label>
							<div class="controls">
							<form:input path="address1" id="address1" maxlength="50" size="30" cssClass="fb" />
							</div>
						</div>



						<div class="control-group">
							<label class="control-label" for="selectContent"> Address
								2</label>
							<div class="controls">
							<form:input path="address2" id="address2" maxlength="50" size="30" cssClass="fb" />
							</div>
						</div>


						<div class="control-group">
							<label class="control-label" for="selectContent">City <span
								class="required">*</span></label>
							<div class="controls">
							<form:input path="city" id="city" maxlength="50" size="30" cssClass="fb" />
							</div>
						</div>
						<div class="control-group">
							<label class="control-label" for="selectContent"> State <span
								class="required">*</span></label>
							<div class="controls">

								 <form:select cssClass="selectContent" path="stateId.stateId">
                                        <form:option value="" label="Select a State" />
                                        <form:options items="${stateList}" itemValue="stateId" itemLabel="stateName"/>
                                    </form:select>

							</div>
						</div>
						<div class="control-group">
							<label class="control-label" for="selectContent">ZipCode
								<span class="required">*</span>
							</label>
							<div class="controls">
							<form:input path="zip" id="zipcode" maxlength="50" size="30" cssClass="fb" />
							</div>
						</div>
													</td>
													
												</tr>
											</table>
										</div>
									</td>
									<td>&nbsp;</td>
								</tr>
							</table>
						<!-- </div> -->

					</div>
				</div>


			</div>



			<div align="center">
				<!--<input type="submit" value="Register" id="btnSubmit"  name="btnSubmit">-->
				<input type="submit" class="tbn" id="submit" value="Register" style= "border-radius:7px; padding: 7px 22px;"/>
			</div>
			<br> 
			<div align="center" id="instruction">
				<b style="color: red"><font size="4">Your Registration and Ticket Purchase is not complete until payment is received</font></b>
			</div>

		</form:form>
	</div>
	</c:when>
	<c:otherwise>
	<div id="page" align="center">
	<br><br><br><br><img src="${pathValue1}/resources/images/event/closed1.png" alt=""  /><br><br>
	</div>
	<div align="center" id="instruction">
				<b style="color: red"><font size="4">Please contact Ariel International Center 216-785-1845 for onsite registration, subject to availability of space</font></b>
			</div>
	 <br><br><br>
	</c:otherwise>
	</c:choose>
	</html>
	<script>
	
	
$('input:text').on('keydown',function(e) {
		    
		    if (e.which === 32 &&  e.target.selectionStart === 0) {
		      return false;
		    }  
		  });	
		
			$('input:text').on('keyup',function(e) {
			 		    if ($.trim($(this).val()).length === 0) {
			    	$(this).val("");
			    }  
			  });	
	
			$("input:text").keyup(function () {
					    if (this.value.length == this.maxLength) {
			      var $next = $(this).next('input:text');
			      if ($next.length)
			          $(this).next('input:text').focus();
			      else
			          $(this).blur();
			    }
			});
						
			
			
			
			
			
	</script>
	