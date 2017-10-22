<%@ LANGUAGE="VBSCRIPT" %>
<!DOCTYPE HTML PUBLIC "-//IETF//DTD HTML//EN">
<html>
<!-- #INCLUDE FILE="Referer.asp" -->

<head>
<meta name="GENERATOR" content="Microsoft FrontPage 6.0">
<title>C Programming Skills-#4</title>

<meta name="Microsoft Theme" content="blueprnt 011">
</head>

<body background="../_themes/blueprnt/blutextb.gif" bgcolor="#FFFFFF" text="#003399" link="#3366FF" vlink="#9900FF" alink="#000066"><!--mstheme--><font face="century gothic,arial,helvetica">

<p align="center"><font size="3"><em>
<!--webbot bot="Navigation" S-Type="banner" S-Rendering S-Orientation B-Include-Home B-Include-Up U-Page S-Target startspan --><img src="_derived/cprog_4.asp_cmp_blueprnt010_bnr.gif" width="600" height="60" border="0" alt="C Programming Skills-#4"><!--webbot bot="Navigation" i-checksum="46486" endspan --></em></font></p>

<p align="center"><font size="3"><em>
<!--webbot bot="Navigation" S-Type="arrows" S-Orientation="horizontal" S-Rendering="graphics" B-Include-Home="TRUE" B-Include-Up="TRUE" U-Page S-Target startspan --><script language="JavaScript"><!--
MSFPhover = 
  (((navigator.appName == "Netscape") && 
  (parseInt(navigator.appVersion) >= 3 )) || 
  ((navigator.appName == "Microsoft Internet Explorer") && 
  (parseInt(navigator.appVersion) >= 4 ))); 
function MSFPpreload(img) 
{
  var a=new Image(); a.src=img; return a; 
}
// --></script><script language="JavaScript"><!--
if(MSFPhover) { MSFPnav1n=MSFPpreload("../_derived/back_cmp_blueprnt010_back.gif"); MSFPnav1h=MSFPpreload("../_derived/back_cmp_blueprnt010_back_a.gif"); }
// --></script><a href="cprog_3.asp" language="JavaScript" onmouseover="if(MSFPhover) document['MSFPnav1'].src=MSFPnav1h.src" onmouseout="if(MSFPhover) document['MSFPnav1'].src=MSFPnav1n.src"><img src="../_derived/back_cmp_blueprnt010_back.gif" width="100" height="20" border="0" alt="Back" align="middle" name="MSFPnav1"></a> <script language="JavaScript"><!--
if(MSFPhover) { MSFPnav2n=MSFPpreload("../_derived/home_cmp_blueprnt010_home.gif"); MSFPnav2h=MSFPpreload("../_derived/home_cmp_blueprnt010_home_a.gif"); }
// --></script><a href="../" language="JavaScript" onmouseover="if(MSFPhover) document['MSFPnav2'].src=MSFPnav2h.src" onmouseout="if(MSFPhover) document['MSFPnav2'].src=MSFPnav2n.src"><img src="../_derived/home_cmp_blueprnt010_home.gif" width="100" height="20" border="0" alt="Home" align="middle" name="MSFPnav2"></a> <script language="JavaScript"><!--
if(MSFPhover) { MSFPnav3n=MSFPpreload("../_derived/up_cmp_blueprnt010_up.gif"); MSFPnav3h=MSFPpreload("../_derived/up_cmp_blueprnt010_up_a.gif"); }
// --></script><a href="default.asp" language="JavaScript" onmouseover="if(MSFPhover) document['MSFPnav3'].src=MSFPnav3h.src" onmouseout="if(MSFPhover) document['MSFPnav3'].src=MSFPnav3n.src"><img src="../_derived/up_cmp_blueprnt010_up.gif" width="100" height="20" border="0" alt="Up" align="middle" name="MSFPnav3"></a> <script language="JavaScript"><!--
if(MSFPhover) { MSFPnav4n=MSFPpreload("../_derived/next_cmp_blueprnt010_next.gif"); MSFPnav4h=MSFPpreload("../_derived/next_cmp_blueprnt010_next_a.gif"); }
// --></script><a href="cprog_5.asp" language="JavaScript" onmouseover="if(MSFPhover) document['MSFPnav4'].src=MSFPnav4h.src" onmouseout="if(MSFPhover) document['MSFPnav4'].src=MSFPnav4n.src"><img src="../_derived/next_cmp_blueprnt010_next.gif" width="100" height="20" border="0" alt="Next" align="middle" name="MSFPnav4"></a><!--webbot bot="Navigation" i-checksum="18895" endspan --></em></font></p>

<p><font size="3"><em>[Note: This was originally written for &quot;FYI&quot;, the internal
newsletter for the worldwide software engineering departments of Dendrite International]</em></font></p>

<p><font size="3">Quick Quiz: Each of these will perform exactly the same function. Which
will generate the most efficient code when compiled? </font></p>

<!--mstheme--></font><pre><font size="3" face="Courier New">int test1(int a, int b, int c)
{
	if ( (a == b) &amp;&amp; (b ==c) )
		return(1);

	return(2);
}


int test2(int a, int b, int c)
{
	if ( (a == b) &amp; (b ==c) )
		return(1);

	return(2);
}


int test3(int a, int b, int c)
{
	if (a == b)
		if (b ==c) 
			return(1);

	return(2);
}
</font></pre><!--mstheme--><font face="century gothic,arial,helvetica"><!--msthemeseparator--><p align="center"><img src="../_themes/blueprnt/bluhorsa.gif" width="600" height="10"></p>

<p><font size="3">Answer: Test1() and Test3() will produce, byte for byte, identical
machine code outputs. This was tested on both Borland C v3.1 and Microsoft C v8.0, but I
doubt the results would be different using a UNIX compiler. Often programmers lose sight
of the fact that a high level language must reduce the program to machine code, and begin
to think that the shorter the source code, the more efficient the program. In reality, the
two forms are asking the compiler to perform exactly the same task.</font></p>

<p><font size="3">Which bring us to test2(). How does that do, compared to the others? A <i>distant</i>
third place. How can that be? It's only one character different then test1(). Yes, but
it's an important character. The single ampersand says to treat the values on either side
of it as numbers. However, they are logical expressions, so first we have to convert them
into numbers: 0 if the expression is FALSE, 1 if TRUE. As above, the shorthand style masks
some complexity. In fact, the compiler treats that code exactly as if it were written as:</font></p>

<!--mstheme--></font><pre><font size="3" face="Courier New">test4(int a, int b, int c)
{
	int	r1,r2;

	if (a==b)
		r1 = 1;
	else
		r1 = 0;

	if (b==c)
		r2 = 1;
	else
		r2 = 0;

	if (r1 &amp; r2)
		return(1);

	return(2);
}</font></pre><!--mstheme--><font face="century gothic,arial,helvetica">

<p><font size="3">Not very pretty, eh? In fact, this version was even slightly <i>more</i>
efficient than test2(), probably because with everything out in the open, the optimizer
could work with it better.</font></p>

<!--msthemeseparator--><p align="center"><img src="../_themes/blueprnt/bluhorsa.gif" width="600" height="10"></p>

<p><font size="4">Copyright &copy; 1994, James M. Curran </font></p>

<p>
<!--webbot bot="Navigation" S-Type="arrows" S-Orientation="horizontal" S-Rendering="graphics" B-Include-Home="TRUE" B-Include-Up="TRUE" U-Page S-Target startspan --><script language="JavaScript"><!--
if(MSFPhover) { MSFPnav5n=MSFPpreload("../_derived/back_cmp_blueprnt010_back.gif"); MSFPnav5h=MSFPpreload("../_derived/back_cmp_blueprnt010_back_a.gif"); }
// --></script><a href="cprog_3.asp" language="JavaScript" onmouseover="if(MSFPhover) document['MSFPnav5'].src=MSFPnav5h.src" onmouseout="if(MSFPhover) document['MSFPnav5'].src=MSFPnav5n.src"><img src="../_derived/back_cmp_blueprnt010_back.gif" width="100" height="20" border="0" alt="Back" align="middle" name="MSFPnav5"></a> <script language="JavaScript"><!--
if(MSFPhover) { MSFPnav6n=MSFPpreload("../_derived/home_cmp_blueprnt010_home.gif"); MSFPnav6h=MSFPpreload("../_derived/home_cmp_blueprnt010_home_a.gif"); }
// --></script><a href="../" language="JavaScript" onmouseover="if(MSFPhover) document['MSFPnav6'].src=MSFPnav6h.src" onmouseout="if(MSFPhover) document['MSFPnav6'].src=MSFPnav6n.src"><img src="../_derived/home_cmp_blueprnt010_home.gif" width="100" height="20" border="0" alt="Home" align="middle" name="MSFPnav6"></a> <script language="JavaScript"><!--
if(MSFPhover) { MSFPnav7n=MSFPpreload("../_derived/up_cmp_blueprnt010_up.gif"); MSFPnav7h=MSFPpreload("../_derived/up_cmp_blueprnt010_up_a.gif"); }
// --></script><a href="default.asp" language="JavaScript" onmouseover="if(MSFPhover) document['MSFPnav7'].src=MSFPnav7h.src" onmouseout="if(MSFPhover) document['MSFPnav7'].src=MSFPnav7n.src"><img src="../_derived/up_cmp_blueprnt010_up.gif" width="100" height="20" border="0" alt="Up" align="middle" name="MSFPnav7"></a> <script language="JavaScript"><!--
if(MSFPhover) { MSFPnav8n=MSFPpreload("../_derived/next_cmp_blueprnt010_next.gif"); MSFPnav8h=MSFPpreload("../_derived/next_cmp_blueprnt010_next_a.gif"); }
// --></script><a href="cprog_5.asp" language="JavaScript" onmouseover="if(MSFPhover) document['MSFPnav8'].src=MSFPnav8h.src" onmouseout="if(MSFPhover) document['MSFPnav8'].src=MSFPnav8n.src"><img src="../_derived/next_cmp_blueprnt010_next.gif" width="100" height="20" border="0" alt="Next" align="middle" name="MSFPnav8"></a><!--webbot bot="Navigation" i-checksum="63845" endspan --></p>

<h5>Copyright &copy; 1997 <span title="james-dot-curran-at-gmail-dot-com" style="color:#2a9fd6">James M. Curran</span>. <br>
All rights reserved.<br>
Revised: <!--webbot bot="TimeStamp" s-type="EDITED" s-format="%B %d, %Y" startspan -->December 23, 2006<!--webbot bot="TimeStamp" i-checksum="39480" endspan -->.</h5>
<script src="http://www.google-analytics.com/urchin.js" type="text/javascript">
</script>
<script type="text/javascript">
_uacct = "UA-1066116-2";
urchinTracker();
</script>

<!--mstheme--></font></body>
</html>
