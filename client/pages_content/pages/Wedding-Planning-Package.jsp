<title>Ariel International Center</title>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
    "http://www.w3.org/TR/html4/loose.dtd">
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set value="${pageContext.request.contextPath}" var="pathValue"/>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
 <link rel="stylesheet" href="<%=request.getContextPath()%>/resources/client/css/monthly.css">   
   
        <!--[if lte IE 7]><style>.main{display:none;} .support-note .note-ie{display:block;}</style><![endif]-->
		<style>
		
ul {
    margin-left: 55px;
    margin-top: 20px;
}
		</style>
    <div class="continer">
   
   <div class="hedingtext" style="width:100%;height: 95px;">
   <h2 style=" height: 91px;
    width: 46%;
    text-align: center;
    font-family: Calibri, Arial, Helvetica, sans-serif;
    vertical-align: middle;
    line-height: 44px;
    margin-top: 16px;
    float: right;"> Wedding Planning Package
    <br/>
$2300</h2>
   </div>
   
   
   <h1>Pre - Wedding Day</h1>
   
   <ul>
   
   <li>Five client/ planner meetings</li>
   <li>Five vendor meetings attended in the categories of your choice (i.e. florist, DJ, caterer,etc.)</li>
   <li>Unlimited email contact</li>
   <li>Monthly email check - in's from time of booking</li>
   <li>Receive general planning checklist at time of booking</li>
   <li>Wedding Weekend Itinerary</li>
   <li>Confirm arrangements with all vendors</li>
   <li>Budget review</li>
   <li>Event design and décor assistance</li>
  
   </ul>
   
      <h1>Wedding Rehearsal</h1>
   
   <ul>
   
   <li>Coordinate ceremony rehearsal (1 hour)</li>
   <li>Distribution of Wedding Day itinerary to bridal party, parents, and attendants</li>
   <li>Collect and coordinate final payments to be made on wedding day</li>
   <li>Collect wedding day items (i.e. marriage license, guest book, cake knife, cake topper,
toasting flutes, favors, unity/sand ceremony items, programs, escort cards, etc.)</li>

   
   </ul>
   
    <h1>Wedding Day</h1>
   
   <ul>
   
   <li>Manage flow and timing of ceremony and reception through last formality (i.e. cake
cutting)</li>
   <li>Use of extensive Bridal Emergency Kit</li>
   <li>Distribute bouquets & pin flowers on attendants/family members</li>
   <li>Direct vendors of where to set up</li>
	<li>Distribute final payments and gratuities as needed</li>
    <li>Set up ceremony & reception items (i.e. guest book, unity/sand ceremony, programs,
favors, escort cards, cake knife, toasting flutes, etc.)</li>
    <li>Line up and cue wedding party & musicians for ceremony</li>
    <li>Manage set up of reception to ensure preciseness</li>
    <li>Bustle wedding gown</li>
    <li>Line up and cue wedding party for grand entrance</li>
    <li>Cue Bride and Groom for all important events (i.e. special dances, cake cutting, etc.)</li>
    <li>Collection of all personal wedding items to be stored in pre - designated area inside
reception hall, to be picked up prior to leaving the space.</li>
   
   </ul>
   
   
   
   
   
   
   </div>
   
   
    
    
   
<script type="text/javascript" src="<%=request.getContextPath()%>/resources/client/js/monthly.js"></script>
<script type="text/javascript">
	$(window).load( function() {

		$('#mycalendar').monthly({
			mode: 'event',
			xmlUrl: 'events.xml'
		});
		
   	$('#mycalendar1').monthly({
			mode: 'event',
			xmlUrl: 'events.xml'
		});
			$('#mycalendar11').monthly({
			mode: 'event',
			xmlUrl: 'events.xml'
		});	
		$('#mycalendar2').monthly({
			mode: 'picker',
			target: '#mytarget',
			setWidth: '250px',
			startHidden: true,
			showTrigger: '#mytarget',
			stylePast: true,
			disablePast: true
		});

	

	});
</script> 
    
    
    
    