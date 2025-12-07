<%-- 
    Document   : EventPage
    Created on : Mar 07, 2020, 10:11AM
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
<link rel="stylesheet" type="text/css" href="${pathValue}/resources/css/bootstrap.css" media="screen" />
<link href='${pathValue}/resources/css/simplelightbox.css' rel='stylesheet' type='text/css'>
<link href="${pathValue}/resources/nyroModal/styles/nyroModal.css?v=${versionNow}" rel="stylesheet" type="text/css" media="all">

<script type="text/javascript" src="${pathValue}/resources/js/jquery-1.10.2.min.js"></script>
<script src="${pathValue}/resources/js/bootstrap.js"></script>
<script type="text/javascript" src="${pathValue}/resources/nyroModal/js/jquery.nyroModal.custom.min.js?v=${versionNow}"></script>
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
/* 	margin-left: 0px;
 */	padding-left: 0px;
	padding-right: 0px;
	margin-left: 40px;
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



<br>


   
 <div class="header">
	EVENT CENTER PICTURES
</div>
<div class="row  gallery" style="margin-bottom: 14px; width: 100%; margin-top: 5px; padding-left: 37px;
padding-right: 25px;">
	<div class="col-md-6 ">
		
		
		<a href="${pathValue}/resources/images/event/image13.jpg"> <img class="img-responsive" src="${pathValue}/resources/images/event/image13.jpg" title="EVENT CENTER" alt="" style="width: 495px;">
		</a>
		<p class="spclass">EVENT CENTER</p>
		<%-- <a href="${pathValue}/resources/images/event/image16.jpg"> <img class="img-responsive" src="${pathValue}/resources/images/event/image16.jpg" alt="" title="EVENT CENTER" style="width: 495px; ">
		</a>
				<p class="spclass">EVENT CENTER</p> --%>
		<a href="${pathValue}/resources/images/event/image4.jpg"> <img class="img-responsive" src="${pathValue}/resources/images/event/image4.jpg" title="EVENT CENTER" alt="" style="width: 495px;">
		</a>
		<p class="spclass">EVENT CENTER</p>
			
		
		
			
		<%-- <a href="${pathValue}/resources/images/event/image5.jpg"> <img class="img-responsive" src="${pathValue}/resources/images/event/image5.jpg" title="EVENT CENTER" alt="" style="width: 495px;">
		</a>
		<p class="spclass">EVENT CENTER</p> --%>
		
		<a href="${pathValue}/resources/images/event/image9.jpg"> <img class="img-responsive" src="${pathValue}/resources/images/event/image9.jpg" title="EVENT CENTER" alt="" style="width: 495px;">
		</a>
		<p class="spclass">EVENT CENTER</p>
		<a href="${pathValue}/resources/images/event/image17.jpg"> <img class="img-responsive" src="${pathValue}/resources/images/event/image17.jpg" alt="" title="EVENT CENTER" style="width: 495px; ">
		</a>
				<p class="spclass">EVENT CENTER</p>
		
		<%-- <a href="${pathValue}/resources/images/new/image1.jpg"> <img class="img-responsive" src="${pathValue}/resources/images/new/image1.jpg" title="Rooftop Events" alt="" style="width: 495px;">
		</a>
		<p class="spclass">Rooftop Events</p>
		<a href="${pathValue}/resources/images/new/image2.jpg"> <img class="img-responsive" src="${pathValue}/resources/images/new/image2.jpg" title="Rooftop Events" alt="" style="width: 495px;">
		</a> --%>
		<!-- <p class="spclass">Rooftop Events</p> -->
		<%-- <a href="${pathValue}/resources/images/event/Sign installed South.jpg"> <img class="img-responsive" src="${pathValue}/resources/images/event/Sign installed South.jpg" title="Sign installed South" alt="" style="width: 495px;">
		</a>
		<p class="spclass">Sign installed South</p> --%>
		
		
		</div>
	<div class="col-md-6">
	
	
	<a href="${pathValue}/resources/images/event/image10.jpg"> <img class="img-responsive" src="${pathValue}/resources/images/event/image10.jpg" title="EVENT CENTER" alt="" style="width: 495px;">
		</a>
		<p class="spclass">EVENT CENTER</p>
	
	<a href="${pathValue}/resources/images/event/image3.jpg"> <img class="img-responsive" src="${pathValue}/resources/images/event/image3.jpg" title="EVENT CENTER" alt="" style="width: 495px;">
		</a>
		<p class="spclass">EVENT CENTER</p>
		
			
	
		
		<a href="${pathValue}/resources/images/event/image14.jpg"> <img class="img-responsive" src="${pathValue}/resources/images/event/image14.jpg" alt="" title="EVENT CENTER" style="width: 495px; ">
		</a>
				<p class="spclass">EVENT CENTER</p>
		<a href="${pathValue}/resources/images/event/image15.jpg"> <img class="img-responsive" src="${pathValue}/resources/images/event/image15.jpg" alt="" title="EVENT CENTER" style="width: 495px; ">
		</a>
				<p class="spclass">EVENT CENTER</p>
				<a href="${pathValue}/resources/images/event/image22.jpeg"> <img class="img-responsive" src="${pathValue}/resources/images/event/image22.jpeg" title="EVENT CENTER" alt="" style="width: 495px;">
		</a>
		<p class="spclass">EVENT CENTER</p>
		</div>
</div>
<!-- </div> -->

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

<%-- <title>Ariel Broadway Hotel </title>
<meta name="keywords" content="vintage wedding in Cleveland , unique wedding in New York, rustic wedding in Aic , loft venue-Cleveland , New York styled venue, Cleveland wedding, Cleveland wedding venue, exposed brick venue, brick venue, event center in Cleveland" />
<meta name="description" content="Ariel International Center  is a New York styled Reception Venue, It is a beautiful venue to hold your wedding reception, event center in Cleveland ,birthday celebration or any other special occasion.">
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
    "http://www.w3.org/TR/html4/loose.dtd">
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<c:set value="${pageContext.request.contextPath}" var="pathValue" />
<link rel="stylesheet" type="text/css" href="${pathValue}/resources/css/commonPages/homePage.css" media="screen" />
<link rel="stylesheet" type="text/css" href="${pathValue}/resources/css/subscribe.css" media="screen" />
<style>
</style>
<div style="padding-left:13px;" class="header">
	<!-- WELCOME TO Ariel Broadway Hotel -->
	<nav style="float:right; padding-right:10px;">
  <ul>
    <li id="login">
      <a id="login-trigger" href="#">
        Subscribe <span>▼</span><span>&#x25B2;</span>
      </a>
      <div id="login-content">
        <form id="subscriberForm" action="EventsaveSubscriber.html">
          <fieldset id="inputs">
          <!-- <ul id="errorMessagesBox"></ul> -->
            <input id="username" type="text" name="suscriberInfo.subName" placeholder="Your Name" >   
            <input id="useremail" type="email" name="suscriberInfo.subEmail" placeholder="Your email address" >
           <input type="submit" id="submit" value="Submit"> 
          </fieldset>
        </form>
      </div>                     
    </li>
  </ul>
</nav>
</div>
<style>
.para p {
	line-height: 19px;
	font-weight:normal;
}

.inner li {
	line-height: 21px;
}
div.ex3 {
    /* background-color: lightblue; */
    width: auto;
    height: 523px;
    overflow: auto;
}
</style>

<div>
<div style="float: left; padding-left: 0px;margin-bottom: 10px;padding-left: 10px;">
		<img src="${pathValue}/resources/images/Postcard.jpg"  usemap="#Map" border="0" />
		<img src="${pathValue}/resources/images/Postcard2.jpg"  usemap="#Map" border="0" />
		<img src="${pathValue}/resources/images/Ariel Broadway Hotel Grand Opening.jpg"  usemap="#Map" border="0" />
		
</div>

<!-- <TABLE style="height: 100px;">
<TR>
	<TD>
	<div>
	<font face="Arial, Helvetica, sans-serif" size = "2.5" color="#00476B"><b><u>Press Room </b></u></font><br><br><br>
	<div style ="font-size: 24px; padding-left: 100px;
    padding-bottom: 13px;;color: #003;"><u>MEDIA</u></div>
    	<div class="ex3">
	<ul class="inner"> 
		<li> 
	 <font color="#"> <b>May 23, 2019 :<a href="https://www.morningjournal.com/news/lorain-county/lorain-historical-society-celebrates-successes-at-annual-meeting/article_72ab5e32-7dbb-11e9-824f-ffef604ebcc1.html#disqus_thread"  target="_blank" >	                                 
	 <font color="#003366">Lorain Historical Society celebrates successes at annual meeting </font></a>              
	 	 - The Morning Journal</b></font> 
	 </li>
	<li> 
	 <font color="#"> <b>May 04, 2019 :<a href="https://www.morningjournal.com/news/lorain-county/broadway-building-in-lorain-showing-signs-of-new-life/article_a8a4099a-6dde-11e9-a797-ef54cbb1ca99.html"  target="_blank" >	                                 
	 <font color="#003366">Broadway Building in Lorain showing signs of new life</font></a>              
	 	 - The Morning Journal</b></font> 
	 </li>
	<li> 
	 <font color="#"> <b>Aug 29, 2018 :<a href="http://www.chroniclet.com/Local-News/2018/08/29/Construction-kicks-off-for-Broadway-Building.html"  target="_blank" >	                                 
	 <font color="#003366">Construction kicks off for Broadway Building (UPDATED)</font></a>              
	 	 - The Chronicle</b></font> 
	 </li>
	 <li> 
	 <font color="#"> <b>Aug 29, 2018 :<a href="http://www.morningjournal.com/general-news/20180829/ariel-on-broadway-kicks-off-renovations-for-broadway-building"  target="_blank" >	                                 
	 <font color="#003366">Ariel Broadway Hotel kicks off renovations for Broadway Building</font></a>              
	 	 - The Morning Journal</b></font> 
	 </li>
	<li> 
	 <font color="#"> <b>Apr 23, 2018 :<a href="https://www.news5cleveland.com/news/local-news/oh-lorain/several-developers-eye-downtown-lorain-for-hotel-brewery-townhouses-and-other-shops"  target="_blank" >	                                 
	 <font color="#003366">Several developers eye downtown Lorain; plans for hotel, brewery, townhouses</font></a>              
	 	 - News 5</b></font> 
	 </li>
	 <li> 
	 <font color="#"> <b>March 20, 2018 :<a href="http://www.morningjournal.com/article/MJ/20180320/NEWS/180329927#.WrK5b7iFeR4.email"  target="_blank" >	                                 
	 <font color="#003366"> Rockin' on the River touts music, optimism for Lorain</font></a>              
	 	 - The Morning Journal</b></font> 
	 </li>
	 <li> 
	 <font color="#"> <b>February 23, 2018 :<a href="http://chroniclet.com/Local-News/2018/02/23/Hotel-going-into-former-Spitzer-Hotel-in-Lorain.html"  target="_blank" >	                                 
	 <font color="#003366"> LORAIN - New life will be coming to the Broadway Building as early as next summer, the Lorain Port Authority announced Thursday</font></a>              
	 	 - The Chronicle </b></font> 
	 </li>
		 <li> 
	 <font color="#"> <b>February 22, 2018 : <a href="http://www.morningjournal.com/article/MJ/20180222/NEWS/180229785"  target="_blank"> 
	  <font color="#003366">Lorain Port, developer announce hotel agreement for Broadway Building</font></a>              
	 	 - The Morning Journal </b></font> 
	 </li>
	 	 <li> 
	 <font color="#"> <b>December 28, 2017 : <a href="http://www.morningjournal.com/article/MJ/20171228/NEWS/171229513#.Wq1o_WTJe60.email"  target="_blank"> 
	  <font color="#003366">Lorain Port Authority leaders reflect on transition, future</font></a>              
	 	 - The Morning Journal </b></font> 
	 </li>
	 <li> 
	 <font color="#"> <b>December 23, 2017 : <a href="http://www.morningjournal.com/article/MJ/20171223/NEWS/171229772#.Wq1mGkBcq_Q.email"  target="_blank"> 
	  <font color="#003366">Broadway Building project can spur other development | Editorial</font></a>              
	 	 - The Morning Journal </b></font> 
	 </li>

	  <li> 
	 <font color="#"> <b>December 20, 2017 :<a href="https://www.news5cleveland.com/news/local-news/oh-lorain/developer-has-big-plans-for-lorain-s-historic-broadway-building"  target="_blank" >	                                 
	 <font color="#003366"> Developer has big plans for Lorain's historic Broadway building, hotel and more in the works</font></a>              
	 	 - News 5 </b></font> 
	 </li>
	<li> 
	 <font color="#"> <b>December 08, 2017 : <a href="http://www.morningjournal.com/article/MJ/20171208/NEWS/171209516"  target="_blank"> 
	  <font color="#003366">Port to consider partner for Broadway Building redevelopment</font></a>              
	 	 - The Morning Journal </b></font> 
	 </li>
	 <li> 
	 <font color="#"> <b>December 08, 2017 : <a href="http://www.morningjournal.com/article/MJ/20171211/NEWS/171219910"  target="_blank" >	                                 
	 <font color="#003366">Lorain Port Authority gives 'vote of confidence' to developer</font></a>              
	 	 - The Morning Journal </b></font> 
	 </li>
	



</ul>
</div>
</div>
</TD>
</TR>	
</TABLE> -->
			<!--<map name="Map" id="Map">
			  <area shape="rect" coords="291,304,463,323" href="https://www.arielinternationalcenter.com/aic/EventregstartionForm.html" target="_blank" alt="Click Here" />
			  <area shape="rect" coords="560,378,708,395" href="mailto:rr@arielventures.com" target="_blank" />
			</map> -->
		</div>
<div class="para">
	<TABLE>
		<TR>
			<TD valign="top" class="inner" style="width: 75%;">
				<p>
					<b>The Ariel International Center,</b> is a historic 68,000 square foot building, located on 3 acres, overseeing the Lake and the Cleveland skyline, and is expected to serve as a catalytic one-stop center for International business development and International events in Northeast Ohio, celebrating the region's global diversity and contributing to the economic development of the region.
				</p>
				<p>
					The Ariel International Center is being developed by the partners of <a href="http://www.arielventures.com" title="Ariel Ventures, LLC" target="_blank" style="color: rgb(0, 0, 255);"><b>Ariel Ventures, LLC,</b></a> a mission driven, entrepreneurial, 100% women-owned and minority firm founded in Cleveland in 2001. Ariel Ventures has provided finance, tax, IT and business advisory services for over $1.25 billion in renewable energy, real estate, small business, international business and economic development projects, which include public/private finance, tax credits and other incentives.
				</p>
				<p>The Ariel International Center plans to focus on international business development for the region, with various elements of international business and culture working together synergistically, by leveraging the unique, niche expertise of Ariel Ventures in economic development, real estate, and international business and finance, along with the expertise of other international professionals.</p>
				<ul class="inner" style="margin-top: 8px; padding-right: 0px;">
					<span style="font-weight: bold;">The plans for the Ariel International Center presently include:</span>
					<br>
					<br>
					<li>International business incubator, office space, with shared international business, finance, tax, legal, economic development finance and other services needed for international business development and expansion.</li>
					<li>Collaborating and co-locating with international business organizations in Cleveland, such as the international Chambers of Commerce and other organizations facilitating international business.</li>
					<li>Meeting, event and conference space for international organizations and businesses to host business meetings, trade missions, international business and international cultural events.</li>
					<li>A central location for international businesses visiting Northeast Ohio to learn more about the regional international business resources and environment to consider locating in the region.</li>
					<li>International restaurant and gift shops showcasing the cuisines, music, books and gifts from different countries, which will be a valuable business and economic development asset to northeast Ohio, while allowing people to experience the richness of the global diversity of the region.</li>
				</ul>
				
			</TD>
			<TD valign="top" width="35%">
				<div style="float: left; margin-left: 0px; margin-top: -34px;" align="center">
					<a class="toggleLink" href="https://instagram.com/arielinternational" style="border-style: none" target="_blank">
						<div class="sdf" style="height: 50px; width: 302px;">
							<img src="${pathValue}/resources/images/insta.png" alt="event center in Cleveland" style="margin-top: 7px; float: left; border-radius: 13px; width: 45px;">
							<p class="followblikn" id="blinkThis" style="margin-top: 19px; margin-left: -22px;">Click here for Instagram pictures</p>
						</div>
					</a>
					<div style="margin-top: 0px;">
					<div style="float: left; /* IE10 Consumer Preview */ background-image: -ms-linear-gradient(top, #337893 0%, #153F55 100%);
	/* Mozilla Firefox */ background-image: -moz-linear-gradient(top, #337893 0%, #153F55 100%);
	/* Opera */ background-image: -o-linear-gradient(top, #337893 0%, #153F55 100%);
	/* Webkit (Safari/Chrome 10) */ background-image: -webkit-gradient(linear, left top, left bottom, color-stop(0, #337893), color-stop(1, #153F55));
	/* Webkit (Chrome 11+) */ background-image: -webkit-linear-gradient(top, #337893 0%, #153F55 100%);
	/* W3C Markup, IE10 Release Preview */ background-image: linear-gradient(to bottom, #337893 0%, #153F55 100%); margin-top: 12px; width: 301px; padding: 3px 0px; border-radius: 15px 0px 0px 0px;">
						<span style="color: white; font-size: 13px; padding-left: 15px;"><b>Subscribe</b></span>
					</div>
					<div id="subscribe-content">
						<form:form id="subscriberForm" method="post" modelAttribute="suscriberInfo">
							<fieldset id="inputs">
								<ul id="errorMessagesBox" style="list-style-type: none;">
									<form:errors path="*" cssStyle="color: red" element="li" />
									<li style="color: green">${resultMessage}</li>
								</ul>
								<form:input path="subName" id="username" placeholder="Your Name" />
								<form:input path="subEmail" id="useremail" placeholder="Your email address" />
								<input type="submit" id="submit" value="Submit" style="width: 60px; float: right; margin-right: 13px;">
							</fieldset>
						</form:form>
					</div>
				</div>
					
				<div style="float: left; margin-left: 0px; margin-top: 8px;">
					<div style="float: left; /* IE10 Consumer Preview */ background-image: -ms-linear-gradient(top, #337893 0%, #153F55 100%);
	/* Mozilla Firefox */ background-image: -moz-linear-gradient(top, #337893 0%, #153F55 100%);
	/* Opera */ background-image: -o-linear-gradient(top, #337893 0%, #153F55 100%);
	/* Webkit (Safari/Chrome 10) */ background-image: -webkit-gradient(linear, left top, left bottom, color-stop(0, #337893), color-stop(1, #153F55));
	/* Webkit (Chrome 11+) */ background-image: -webkit-linear-gradient(top, #337893 0%, #153F55 100%);
	/* W3C Markup, IE10 Release Preview */ background-image: linear-gradient(to bottom, #337893 0%, #153F55 100%); width: 301px; padding: 3px 0px; border-radius: 15px 0px 0px 0px;">
						<span style="color: white; font-size: 13px; margin-left: 15px;"><b> Ariel Pearl Center
						</b></span>
					</div>
					<br /> <a href="http://www.arielpearlcenter.com" target="_blank" id="" title=" Ariel Pearl Center"><img src="${pathValue}/resources/images/APC.jpg" alt="Ariel Pearl Center" style="border-radius: 0px;" height="155" width="300"></a>
				</div> <a href="http://www.arielpearlcenter.com" target="_blank" id="" title=" Ariel Pearl Center" style="float: right; margin-top: 4px;margin-bottom: 6px; margin-right: 15%; font-weight: bold; color: #0F3E84;">http://www.arielpearlcenter.com</a>
					<div style="float: left; margin-left: 0px; margin-top: 6px;">
					<div style="float: left; /* IE10 Consumer Preview */ background-image: -ms-linear-gradient(top, #337893 0%, #153F55 100%);
	/* Mozilla Firefox */ background-image: -moz-linear-gradient(top, #337893 0%, #153F55 100%);
	/* Opera */ background-image: -o-linear-gradient(top, #337893 0%, #153F55 100%);
	/* Webkit (Safari/Chrome 10) */ background-image: -webkit-gradient(linear, left top, left bottom, color-stop(0, #337893), color-stop(1, #153F55));
	/* Webkit (Chrome 11+) */ background-image: -webkit-linear-gradient(top, #337893 0%, #153F55 100%);
	/* W3C Markup, IE10 Release Preview */ background-image: linear-gradient(to bottom, #337893 0%, #153F55 100%); width: 301px; padding: 3px 0px; border-radius: 15px 0px 0px 0px;">
						<span style="color: white; font-size: 13px; margin-left: 15px;"><b>Ariel Ventures, LLC
						</b></span>
					</div>
					<br /> <a href="https://www.arielventures.com" target="_blank" id="" title="Ariel Ventures, LLC"><img src="${pathValue}/resources/images/AV.png" alt="Ariel Ventures, LLC" style="border-radius: 0px;" height="155" width="300"></a>
				</div> <a href="https://www.arielventures.com" target="_blank" id="" title="Ariel Ventures, LLC" style="float: right; margin-top: 4px; margin-right: 15%; font-weight: bold; color: #0F3E84;">https://www.arielventures.com</a>
			</TD>
		</TR>
	</TABLE>
	<TABLE>
		<TR>
			<TD valign="top" class="inner" style="width: 100%;">
					
					<div style="float: left; margin-left: 5px;; margin-top: 1px;">
					<div style="float: left; /* IE10 Consumer Preview */ background-image: -ms-linear-gradient(top, #337893 0%, #153F55 100%);
	/* Mozilla Firefox */ background-image: -moz-linear-gradient(top, #337893 0%, #153F55 100%);
	/* Opera */ background-image: -o-linear-gradient(top, #337893 0%, #153F55 100%);
	/* Webkit (Safari/Chrome 10) */ background-image: -webkit-gradient(linear, left top, left bottom, color-stop(0, #337893), color-stop(1, #153F55));
	/* Webkit (Chrome 11+) */ background-image: -webkit-linear-gradient(top, #337893 0%, #153F55 100%);
	/* W3C Markup, IE10 Release Preview */ background-image: linear-gradient(to bottom, #337893 0%, #153F55 100%); width: 301px; padding: 0px 0px; border-radius: 15px 15px 0px 0px;">
						<span style="color: white; font-size: 13px; margin-left: 15px;"><b>Grand Opening - July 12, 2012</b></span>
					</div>
					
					<br /> <iframe width="300" height="163" style="border-radius: 0px;" src="https://player.vimeo.com/video/45969333?autoplay=0&title=1" frameborder="0" webkitAllowFullScreen mozallowfullscreen allowFullScreen></iframe>
				</div>
					<!-- <div style="float: left; text-align: left; padding-left: 15px; /* IE10 Consumer Preview */ background-image: -ms-linear-gradient(top, #337893 0%, #153F55 100%);
	/* Mozilla Firefox */ background-image: -moz-linear-gradient(top, #337893 0%, #153F55 100%);
	/* Opera */ background-image: -o-linear-gradient(top, #337893 0%, #153F55 100%);
	/* Webkit (Safari/Chrome 10) */ background-image: -webkit-gradient(linear, left top, left bottom, color-stop(0, #337893), color-stop(1, #153F55));
	/* Webkit (Chrome 11+) */ background-image: -webkit-linear-gradient(top, #337893 0%, #153F55 100%);
	/* W3C Markup, IE10 Release Preview */ background-image: linear-gradient(to bottom, #337893 0%, #153F55 100%); width: 300px; padding: 0px 0px; border-radius: 15px 0px 0px 0px;">
						<span style="color: white; font-size: 13px; padding-left: 15px;"><b>Grand Opening - July 12, 2012</b></span>
						<iframe width="300" height="160" style="border-radius: 0px;" src="https://player.vimeo.com/video/45969333?autoplay=0&title=1" frameborder="0" webkitAllowFullScreen mozallowfullscreen allowFullScreen></iframe>
					</div> -->
					<div style="float: left; margin-left: 11px;; margin-top: 1px;">
					<div style="float: left; /* IE10 Consumer Preview */ background-image: -ms-linear-gradient(top, #337893 0%, #153F55 100%);
	/* Mozilla Firefox */ background-image: -moz-linear-gradient(top, #337893 0%, #153F55 100%);
	/* Opera */ background-image: -o-linear-gradient(top, #337893 0%, #153F55 100%);
	/* Webkit (Safari/Chrome 10) */ background-image: -webkit-gradient(linear, left top, left bottom, color-stop(0, #337893), color-stop(1, #153F55));
	/* Webkit (Chrome 11+) */ background-image: -webkit-linear-gradient(top, #337893 0%, #153F55 100%);
	/* W3C Markup, IE10 Release Preview */ background-image: linear-gradient(to bottom, #337893 0%, #153F55 100%); width: 301px; padding: 0px 0px; border-radius: 15px 15px 0px 0px;">
						<span style="color: white; font-size: 13px; margin-left: 15px;"><b>Click below to see 360 degree view</b></span>
						
					</div>
					
					<br />  <a href="#" id="showgoogle" title="Click to see 360&ordm; view of event center"><image src="${pathValue}/resources/images/home2.png" alt="Cleveland wedding venue" style="border-radius: 0px;" width="300" height="160"></a></br>
				</div>
					<div style="float: left; margin-left: 11px;; margin-top: 1px;">
					<div style="float: left; /* IE10 Consumer Preview */ background-image: -ms-linear-gradient(top, #337893 0%, #153F55 100%);
	/* Mozilla Firefox */ background-image: -moz-linear-gradient(top, #337893 0%, #153F55 100%);
	/* Opera */ background-image: -o-linear-gradient(top, #337893 0%, #153F55 100%);
	/* Webkit (Safari/Chrome 10) */ background-image: -webkit-gradient(linear, left top, left bottom, color-stop(0, #337893), color-stop(1, #153F55));
	/* Webkit (Chrome 11+) */ background-image: -webkit-linear-gradient(top, #337893 0%, #153F55 100%);
	/* W3C Markup, IE10 Release Preview */ background-image: linear-gradient(to bottom, #337893 0%, #153F55 100%); width: 301px; padding: 0px 0px; border-radius: 15px 15px 0px 0px;">
						<span style="color: white; font-size: 13px; margin-left: 15px;"><b>Holograph Lounge -- 1st floor</b></span>
					</div>
					
					<br /> <a href="http://www.ew4d.com" target="_blank" id="" title=" Holograph Lounge -- 1st floor"><img src="${pathValue}/resources/images/Holograph.jpg" alt="lake view wedding in aic" style="border-radius: 0px;" height="160" width="300"></a>
				</div><a href="http://www.ew4d.com" target="_blank" id="" title=" Holograph Lounge -- 1st floor" style="float: right; margin-top: 12px; margin-right: 7%; font-weight: bold; color: #0F3E84;">http://www.ew4d.com</a>
				<div style="float: left; margin-left: 5px;; margin-top: 1px;">
					<div style="float: left; /* IE10 Consumer Preview */ background-image: -ms-linear-gradient(top, #337893 0%, #153F55 100%);
	/* Mozilla Firefox */ background-image: -moz-linear-gradient(top, #337893 0%, #153F55 100%);
	/* Opera */ background-image: -o-linear-gradient(top, #337893 0%, #153F55 100%);
	/* Webkit (Safari/Chrome 10) */ background-image: -webkit-gradient(linear, left top, left bottom, color-stop(0, #337893), color-stop(1, #153F55));
	/* Webkit (Chrome 11+) */ background-image: -webkit-linear-gradient(top, #337893 0%, #153F55 100%);
	/* W3C Markup, IE10 Release Preview */ background-image: linear-gradient(to bottom, #337893 0%, #153F55 100%); width: 301px; padding: 0px 0px; border-radius: 15px 15px 0px 0px;">
						<span style="color: white; font-size: 13px; margin-left: 15px;"><b>Click below to see 360<sup>0</sup> view of event center</b></span>
					</div>
					<br> <a href="#" id="showgoogle" title="Click to see 360&ordm; view of event center"><image src="${pathValue}/resources/images/home2.png" alt="Cleveland wedding venue" style="border-radius: 0px;" width="300" height="160"></a></br>
				</div>
				<div style="float: left; margin-left: 10px; margin-top: 1px;">
				<div style="float: left; /* IE10 Consumer Preview */ background-image: -ms-linear-gradient(top, #337893 0%, #153F55 100%);
	/* Mozilla Firefox */ background-image: -moz-linear-gradient(top, #337893 0%, #153F55 100%);
	/* Opera */ background-image: -o-linear-gradient(top, #337893 0%, #153F55 100%);
	/* Webkit (Safari/Chrome 10) */ background-image: -webkit-gradient(linear, left top, left bottom, color-stop(0, #337893), color-stop(1, #153F55));
	/* Webkit (Chrome 11+) */ background-image: -webkit-linear-gradient(top, #337893 0%, #153F55 100%);
	/* W3C Markup, IE10 Release Preview */ background-image: linear-gradient(to bottom, #337893 0%, #153F55 100%); width:301px; padding: 0px 0px; border-radius: 15px 15px 0px 0px;">
						<span style="color: white; font-size: 13px; margin-left: 15px;"><b> Holograph Lounge -- 1<sup>st</sup> floor</b></span>
					</div>
					<br /> <a href="http://www.ew4d.com" target="_blank" id="" title=" Holograph Lounge -- 1st floor"><img src="${pathValue}/resources/images/Holograph.jpg" alt="lake view wedding in aic" style="border-radius: 0px;" height="160" width="300"></a>
				</div> <a href="http://www.ew4d.com" target="_blank" id="" title=" Holograph Lounge -- 1st floor" style="float: right; margin-top: 12px; margin-right: 7%; font-weight: bold; color: #0F3E84;">http://www.ew4d.com</a>
				<div style="float: left; margin-top: 12px; ">
					<div style="float: left; /* IE10 Consumer Preview */ background-image: -ms-linear-gradient(top, #337893 0%, #153F55 100%);
	/* Mozilla Firefox */ background-image: -moz-linear-gradient(top, #337893 0%, #153F55 100%);
	/* Opera */ background-image: -o-linear-gradient(top, #337893 0%, #153F55 100%);
	/* Webkit (Safari/Chrome 10) */ background-image: -webkit-gradient(linear, left top, left bottom, color-stop(0, #337893), color-stop(1, #153F55));
	/* Webkit (Chrome 11+) */ background-image: -webkit-linear-gradient(top, #337893 0%, #153F55 100%);
	/* W3C Markup, IE10 Release Preview */ background-image: linear-gradient(to bottom, #337893 0%, #153F55 100%); width: 934px; padding: 3px 0px; border-radius: 18PX 18PX 0PX 0PX;">
						<span style="color: white; font-size: 13px; padding-left: 15px;"><b>Testimonials</b></span>
					</div>
				</div>
				<div id="marqueecontainer" style="float: left; border: 1px solid #C6C6C6; width: 932px;">
					<div id="marquee" style="position: absolute; padding: 10Px; top: -100px;">
						<!--<div div id="vmarquee" style="position: absolute; width: 98%;"> -->
						<a href="eventsPage.html#testimonials" title="Click here to read more">
							<p>
								"The Ariel International Center was truly the perfect wedding venue for us. The beautiful brick, the chandlers and the gorgeous downtown skyline made our wedding night everything I always dreamed of. The staff was always so welcoming - <b style="color:Blue";>Jill</b>
							</p>
							<p>
								The first time I walked into the Ariel International Center I knew I'd want to host my wedding there. From the beautiful view of the lake, and downtown to the gorgeous brick work the building space offers a truly unique venue in Cleveland. The addition of the rooftop is priceless. The exquisite artwork and accent furniture provided beautiful backdrops for our formal wedding photos. The space is versatile and I particularly enjoyed the flexibility to transform it according to my vision. Radhika and Irene are exceptional hostesses and a pleasure to work with - <b style="color:Blue";>Arooj</b>
							</p>
							<p>
								"The Skyline Lake Room at Ariel International Center was truly the only choice for our Cleveland wedding. The exposed brick, vaulted ceilings, and beautiful lighting in this renovated warehouse had exactly the type of urban loft feel that we wanted for our reception. Additionally, Ariel's Event Center offers unparalleled views of the city skyline and the lake, making it an overall breathtaking backdrop for a wedding. We had a fabulous reception there, and our guests absolutely loved this unique venue. Holding our reception at Ariel was very clearly the key element in making our wedding a very special and memorable event!" - <b style="color:Blue";>Dana</b>
							</p>
							<p>
								"The Ariel International Center is a true gem. The expansive windows highlighting Cleveland's stunning skyline and lakefront are truly impressive -- the views simply cannot be beat. The exposed brick, wood beam ceiling and chandeliers set the stage for a gorgeous event. The space is so inherently gorgeous that is requires little if any decor to enhance it's beauty. It was such a treat for our guests to gaze upon the Tall Ships while they were in the harbor during our wedding reception. To top it off, the staff at Ariel International Center was fantastic to work with and were able to accommodated our every need making our event everything we'd hoped it would be and more." - <b style="color:Blue";>Mary Kate</b>
							</p>
							<p>
								The first time we saw the Ariel International Center we knew our search was over. The scenic location combined with the modern rustic look from the exposed brick and complimenting decor makes for a beautiful wedding venue. From the walk down the aisle to the last dance, our wedding was everything we dreamed of and planned so diligently to create. It would not have been possible without the professional, hardworking, and accommodating staff that helped make our wedding perfect. - <b style="color:Blue";>Krista & Mike</b>
							</p>
							<p>
								Having our wedding reception at the Ariel International Center was a dream! The staff was warm, friendly, and accommodating to all of our requests. We loved the look and feeling of the industrial setting, it truly fit our vision for the wedding. The gorgeous brick interior and stellar view of the city were some of our guest's favorite parts about the night. It's been two months since the wedding, and we still get comments on how beautiful the space was! - <b style="color:Blue";>Jordan & Christopher </b>
							</p>
						</a>
					</div>
				</div>
				<div style="margin-top: 15px; margin-right: 3%; float: right;">
					<a href="eventsPage.html#testimonials" class="more">Click here to read more</a>
				</div>			
			
			</TD>
		</TR>
	</TABLE>
</div>
<br />
<script type="text/javascript" src="${pathValue}/resources/js/jquery-1.10.2.min.js" defer></script>
<!--<script type="text/javascript" src="${pathValue}/resources/js/scrollbox.js"></script>-->
<script type="text/javascript" src="${pathValue}/resources/js/jquery.marquee.min.js" defer></script>
<script type="text/javascript" src="${pathValue}/resources/js/jquery.validate.min.js" defer></script>
<script type="text/javascript" src="${pathValue}/resources/js/commonPages/homePage.js" defer></script> --%> 