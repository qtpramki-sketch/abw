<%-- 
    Document   : HotelPage
    Created on : Sep 24, 2019, 05:40PM
    Author     : Ramakrishnan
--%>
<title>Ariel Broadway Hotel </title>


<meta name="keywords" content=" Unique Lorain wedding venue, Outdoor rooftop deck, Business meetings and seminars, 56 room hotel, Restaurant and sports bar , Elegant meeting center, Lorain event center, near Cleveland, Lake Erie views, venue, Rooftop Wedding Venue,  Event Center near Cleveland" />
<meta name="description" content="Ariel Broadway Hotel is a unique hotel and Reception Venue with an outdoor Rooftop that provides stunning views of Lake Erie, Lorain Lighthouse, and Black River Landing. Perfect for wedding receptions, business meetings, seminars, non-profit events, and special occasions of all types.">

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
    "http://www.w3.org/TR/html4/loose.dtd">
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set value="${pageContext.request.contextPath}" var="pathValue"/>

<c:set var="versionNow" value="<%=java.lang.Math.round(java.lang.Math.random() * 100000000)%>" />
<link href="${pathValue}/resources/nyroModal/styles/nyroModal.css?v=${versionNow}" rel="stylesheet" type="text/css" media="all">


<link rel="stylesheet" type="text/css" href="${pathValue}/resources/css/bootstrap.css?v=${versionNow}" media="screen" />
<link href='${pathValue}/resources/css/simplelightbox.css?v=${versionNow}' rel='stylesheet' type='text/css'>

<script type="text/javascript" src="${pathValue}/resources/js/jquery-1.10.2.min.js?v=${versionNow}"></script>

<script type="text/javascript" src="${pathValue}/resources/nyroModal/js/jquery.nyroModal.custom.min.js?v=${versionNow}"></script>

<script src="${pathValue}/resources/js/bootstrap.js?v=${versionNow}"></script>

<script type="text/javascript">
$(function(){
	
	
	 $('.nyroModal').nyroModal({
		  showCloseButton:true,
		  type: 'iframe',
	      height: 500,
	      width: 1000,
	      resizable: true,
	      autoSizable: true,
	      titleFromIframe: true,
	      // modal: true,
	      // selIndicator: '#loading',
	      contentLoading: "" // use our own
		});
	
	//$('.nyroModal').nyroModal();
	//$.nmObj({sizes: { initW: 500, initH: 1000 }});

		
});

</script>
<style>
/*  #menu{
    margin-top: -18px;important!
    }
    .coninfo{
    margin-top: -8px;important!
    
    }  */ 

.followblikn {
	text-align: center;
	float: left;
	margin-left: 23px;
	font-size: 16px;
	color: #015769;
}

.spclass {
	margin: 0px;
	padding: 12px;
	padding-left: 0px;
	color: #084969;
	font-weight: bold;
	text-transform: uppercase;
	padding-top: 1px;
}

.row {
	margin-right: 0px;
	margin-left: 0px;
	margin-left: 40px;
	/* padding-left: 126px;
    padding-right: 165px; */
}

.button {
  background-color: #4CAF50; /* Green */
  border: none;
  color: white;
  padding: 20px;
  text-align: center;
  text-decoration: none;
  display: inline-block;
  font-size: 16px;
  margin: 4px 2px;
  cursor: pointer;
}


.col-md-6 {
	max-width: 45.5%;
	height: auto !important;
	position: relative;
}

.col-md-6 {
	padding-right: 2px;
	padding-left: 68px;
}

.pre1 {
	margin-right: 0.5%;
	background: #e0e0e0;
	float: left;
	padding: 0.5%;
}
</style>

<style>
.para p {
	line-height: 19px;
	margin-bottom: 0rem; important!
}

.inner li {
	line-height: 21px;
}
.p {
    margin-top: 0;
    margin-bottom: 0rem; !important
    }
</style>


<c:choose>
 <c:when test="${eventsInfoList.size() > 0}">


<div style="width:100%; float:center">      
<table width="100%" border="0" cellspacing="0" cellpadding="0" style="float: left; margin-top: 0px; margin-left: 0px;">
    <c:set var="count" value="0" />
    <tr>
        <c:forEach var="eventsInfo" items="${eventsInfoList}" varStatus="status">
            <td valign="top" align="center" style="padding: 15px; border: 1px solid #ccc; width: 33%;">
                <div style="padding: 10px; font-family: Verdana, sans-serif; text-align: center;">
                    <div style="font-size: 13px; color: #09303a; margin-bottom: 8px;">
                        ${eventsInfo.instructions}
                    </div>
                    <div style="font-size: 16px; font-weight: bold; color: #000; margin-bottom: 8px;">
                        ${eventsInfo.eventTitle}
                    </div>
                    <div style="font-size: 13px; color: #09303a; margin-bottom: 10px;">
                        ${eventsInfo.eventDescription}
                    </div>

                    <!-- Image Display Block -->
                    <c:choose>
                     <c:when test="${eventsInfo.eventId == 31}">
                            <img src="<%=request.getContextPath()%>/resources/images/New_year 2026.jpeg"
                                 alt="Event Image" style="width: 100%; max-width: 580px; height: auto; margin-bottom: 12px;" />
                                   <img src="<%=request.getContextPath()%>/resources/images/New_year_menu 2026.jpg"
                                 alt="Event Image" style="width: 100%; max-width: 580px; height: auto; margin-bottom: 12px;" />
                       
                        </c:when>
                     <c:when test="${eventsInfo.eventId == 32}">
                            <img src="<%=request.getContextPath()%>/resources/images/Brunch with Santa Flyer.png"
                                 alt="Event Image" style="width: 100%; max-width:580px; height: auto; margin-bottom: 12px;" />
                                   
                       
                        </c:when>
                    <c:when test="${eventsInfo.eventId == 13}">
	                            <img src="<%=request.getContextPath()%>/resources/images/July4small2.jpg"
	                                 alt="Event Image" style="width: 100%; max-width: 320px; height: auto; margin-bottom: 12px;" />
	                        </c:when>
                        <c:when test="${eventsInfo.eventId == 27}">
                            <img src="<%=request.getContextPath()%>/resources/images/Easter_small.jpg"
                                 alt="Event Image" style="width: 100%; max-width: 320px; height: auto; margin-bottom: 12px;" />
                        </c:when>
	                        <c:when test="${eventsInfo.eventId == 17}">
	                            <img src="<%=request.getContextPath()%>/resources/images/Mother's day_small.jpg"
	                                 alt="Event Image" style="width: 100%; max-width: 320px; height: auto; margin-bottom: 12px;" />
	                        </c:when>
	                         <c:when test="${eventsInfo.eventId == 28}">
	                            <img src="<%=request.getContextPath()%>/resources/images/Mother's day_small_dinner.jpg"
	                                 alt="Event Image" style="width: 100%; max-width: 320px; height: auto; margin-bottom: 12px;" />
	                        </c:when>
	                         <c:when test="${eventsInfo.eventId == 12}">
                            <img src="<%=request.getContextPath()%>/resources/images/rooftop_sunset_small.jpg"
                                 alt="Event Image" style="width: 100%; max-width: 320px; height: auto; margin-bottom: 12px;" />
                        </c:when>
	                        
                        <c:when test="${eventsInfo.eventId == 24}">
                            <img src="<%=request.getContextPath()%>/resources/images/Russell_Thomson_June14th_small.jpg"
                                 alt="Event Image" style="width: 100%; max-width: 320px; height: auto; margin-bottom: 12px;" />
                        </c:when>	
                        <c:when test="${eventsInfo.eventId == 25}">
                            <img src="<%=request.getContextPath()%>/resources/images/clambake.jpg"
                                 alt="Event Image" style="width: 100%; max-width: 320px; height: auto; margin-bottom: 12px;" />
                        </c:when>
                        <c:when test="${eventsInfo.eventId == 26}">
                            <img src="<%=request.getContextPath()%>/resources/images/Latin_city_Aug2th_small.jpg"
                                 alt="Event Image" style="width: 100%; max-width: 320px; height: auto; margin-bottom: 12px;" />
                        </c:when>
                    </c:choose>

                    <!-- Book Now Button -->
                   <br> <input type="button"
                           onClick="window.location.replace('Reserve.html?selectedEventId='+${eventsInfo.eventId})"
                           class="tbn"
                           style="border-radius: 5px; padding: 8px 15px; background-color: #153F55; color: white; border: none; cursor: pointer;"
                           value="Book Now" />
                </div>
            </td>

            <!-- Start a new row every 3 items -->
            <c:set var="count" value="${count + 1}" />
            <c:if test="${count % 3 == 0 && !status.last}">
                </tr><tr>
            </c:if>
        </c:forEach>
    </tr>
</table>

<br>

</div>


<br>


<br>
<br>
&nbsp;
&nbsp;
&nbsp;
&nbsp;&nbsp;

<!-- <div style="padding-left: 306px"; >
<p style="font-weight: bold; text-decoration: underline; font-size:11pt;">
  *GENERAL NOTE:
</p>
<ul style="list-style-type: disc; font-size:12pt;">
<li>*Alcoholic beverages are only for adults aged 21 and above.</li>
  <li>In case of rain, the event will be moved to the 4th floor Event Center. Tickets are not refundable.</li>
  <li>Timings, and food options may be subject to change.</li>
</ul>

</div> -->
</c:when>
<c:otherwise>
	<div id="page" align="center">
	<br>
	<img src="${pathValue}/resources/images/event/closed.png" alt=""  />
	<br>
	<!-- font size="2" face="Verdana" color="blue"><b> Due to an abundance of caution with the spike in hospitalizations from the COVID variants, we felt it was socially responsible to cancel <br>the NYE dinner and dance gala. We are disappointed, but we look forward to celebrating NYE next year, hopefully with COVID behind us.<br> We wish everyone a happy and safe holiday season and a Happy New Year!</b></font> -->
	
 <br>
	<font size="3" face="Verdana" color="blue"><b> Reservations Opening Soon for Rooftop Events</b></font>
	<!-- <font size="2" face="Verdana" color="Blue"><b> For Room Reservations & Front Desk, Please call 440-246-6669.</b></font> -->
	
	</div>
	</c:otherwise>

</c:choose>


	
	<!-- <div class="header">
	EVENT CENTRE PICTURES
</div> -->
<br>
<%-- <div class="row  gallery" style="margin-bottom: 14px; width: 100%; margin-top: 0px; padding-left: 114px;
padding-right: 25px;">
	<div class="col-md-6 ">
		<a href="${pathValue}/resources/images/cont/4175 Pearl Outside Existing.jpg" title="4175 PEARL OUTSIDE EXISTING"> <img class="img-responsive" src="${pathValue}/resources/images/event/image005.jpg" title="4175 PEARL OUTSIDE EXISTING" alt="" style="width: 430px; height: 225px;">
		</a>
		<a href="http://www.ew4d.com" target="_blank" id="" title=" Holograph Lounge -- 1st floor"><img src="${pathValue}/resources/images/Holograph.jpg" alt="lake view wedding in aic" style="border-radius: 0px;" height="160" width="300"></a>
		<a href="http://www.ew4d.com" target="_blank" id="" title=" Holograph Lounge -- 1st floor" style="float: right; margin-top: 12px; margin-right: 14%; font-weight: bold; color: #0F3E84;">http://www.ew4d.com</a>
		<iframe src="${pathValue}/resources/images/ABW Video.mp4" width="470"  height="350" frameborder="0" style="border:0" scrolling="no" marginheight="0" marginwidth="0" ></iframe>
		<p class="spclass">Event Center</p>
		<a href="${pathValue}/resources/images/event/image1.jpg"> <img class="img-responsive" src="${pathValue}/resources/images/event/image1.jpg" title="ROOFTOP EVENTS" alt="" style="width: 430px;">
		</a>
		<p class="spclass">ROOFTOP EVENTS</p>
		<a href="${pathValue}/resources/images/event/image2.jpg"> <img class="img-responsive" src="${pathValue}/resources/images/event/image2.jpg" title="ROOFTOP EVENTS" alt="" style="width: 430px;">
		</a>
		<p class="spclass">ROOFTOP EVENTS</p>
			
	
		
		<a href="${pathValue}/resources/images/event/image6.jpg"> <img class="img-responsive" src="${pathValue}/resources/images/event/image6.jpg" title="ROOFTOP EVENTS" alt="" style="width: 430px;">
		</a>
		<p class="spclass">ROOFTOP EVENTS</p>
		<a href="${pathValue}/resources/images/new/img_0206.jpg" title="Views from the Rooftop"> <img class="img-responsive" src="${pathValue}/resources/images/new/img_0206.jpg" title="Views from the Rooftop" alt="" style="width: 430px;">
		</a>
		<p class="spclass">ROOFTOP EVENTS</p>
		
		</div>
	<div class="col-md-6">
		<a href="${pathValue}/resources/images/rooftop/img_9725.jpg" title="Views from the Rooftop"> <img class="img-responsive" src="${pathValue}/resources/images/rooftop/img_9725.jpg" title="Views from the Rooftop" alt="" style="width: 430px;">
		</a>
		<p class="spclass">ROOFTOP VIEW</p>
		<a href="${pathValue}/resources/images/rooftop/img_9726.jpg" title="Views from the Rooftop"> <img class="img-responsive" src="${pathValue}/resources/images/rooftop/img_9726.jpg" title="Views from the Rooftop" alt="" style="width: 430px;">
		</a>
		<p class="spclass">ROOFTOP VIEW</p>
		
		<a href="${pathValue}/resources/images/new/img_0013.jpg" title="Views from the Rooftop"> <img class="img-responsive" src="${pathValue}/resources/images/new/img_0013.jpg" title="Views from the Rooftop" alt="" style="width: 430px;">
		</a>
		<p class="spclass">ROOFTOP EVENTS</p>
	<a href="${pathValue}/resources/images/rooftop/img_0431.jpg" title="Views from the Rooftop"> <img class="img-responsive" src="${pathValue}/resources/images/rooftop/img_0431.jpg" title="Views from the Rooftop" alt="" style="width: 430px;">
		</a>
		<p class="spclass">ROOFTOP VIEW</p>
				
				<a href="${pathValue}/resources/images/new/image3.jpg"> <img class="img-responsive" src="${pathValue}/resources/images/new/image3.jpg" title="Rooftop Events" alt="" style="width: 430px;">
		</a>
		<p class="spclass">Rooftop Events</p>
		<a href="${pathValue}/resources/images/new/image4.jpg"> <img class="img-responsive" src="${pathValue}/resources/images/new/image4.jpg" title="Rooftop Events" alt="" style="width: 430px;">
		</a>
		<p class="spclass">Rooftop Events</p>
			</div>
</div>

 --%>


<!-- <script src="https://ajax.googleapis.com/ajax/libs/jquery/2.2.4/jquery.min.js"></script> -->
<script type="text/javascript" src="${pathValue}/resources/js/simple-lightbox.js"></script>
<script>
	$(function(){
		var $gallery = $('.gallery a').simpleLightbox();

		$gallery.on('show.simplelightbox', function(){
			console.log('Requested for showing');
		})
		.on('shown.simplelightbox', function(){
			console.log('Shown');
		})
		.on('close.simplelightbox', function(){
			console.log('Requested for closing');
		})
		.on('closed.simplelightbox', function(){
			console.log('Closed');
		})
		.on('change.simplelightbox', function(){
			console.log('Requested for change');
		})
		.on('next.simplelightbox', function(){
			console.log('Requested for next');
		})
		.on('prev.simplelightbox', function(){
			console.log('Requested for prev');
		})
		.on('nextImageLoaded.simplelightbox', function(){
			console.log('Next image loaded');
		})
		.on('prevImageLoaded.simplelightbox', function(){
			console.log('Prev image loaded');
		})
		.on('changed.simplelightbox', function(){
			console.log('Image changed');
		})
		.on('nextDone.simplelightbox', function(){
			console.log('Image changed to next');
		})
		.on('prevDone.simplelightbox', function(){
			console.log('Image changed to prev');
		})
		.on('error.simplelightbox', function(e){
			console.log('No image found, go to the next/prev');
			console.log(e);
		});
	});
</script>
	
	<!-- <div align="center" id="instruction">
	
	<b style="color: red"><font size="4">Please call the Hotel Reception Desk at 440-246-6669, Radhika at 216-577-2420 or Laurie at 216-202-0593 or email lc@arielonbroadway.com for onsite registration, subject to availability of space</font></b>
				<b style="color: red"><font size="4">Please call the hotel at 440-246-6669 or Radhika Reddy at 216-577-2420 for onsite registration, subject to availability of space</font></b>
			</div> -->
	 <br><br><br>
	
<!-- <script src="https://ajax.googleapis.com/ajax/libs/jquery/2.2.4/jquery.min.js"></script> -->

<!-- <span style="position:relative; left:875px; top:-5px;"><a href="contactUsPage.html" title="Back"class="more" >Back</a></span></a></span> -->