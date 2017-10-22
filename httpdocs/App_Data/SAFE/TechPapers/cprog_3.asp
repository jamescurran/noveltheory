<%@ LANGUAGE="VBSCRIPT" %>
<!DOCTYPE HTML PUBLIC "-//IETF//DTD HTML//EN">
<html>
<!-- #INCLUDE FILE="Referer.asp" -->

<head>
<meta name="GENERATOR" content="Microsoft FrontPage 6.0">
<title>C Programming Skills - #3</title>

<meta name="Microsoft Theme" content="blueprnt 011">
</head>

<body background="../_themes/blueprnt/blutextb.gif" bgcolor="#FFFFFF" text="#003399" link="#3366FF" vlink="#9900FF" alink="#000066"><!--mstheme--><font face="century gothic,arial,helvetica">

<p align="center">
<!--webbot bot="Navigation" S-Type="banner" S-Rendering S-Orientation B-Include-Home B-Include-Up U-Page S-Target startspan --><img src="_derived/cprog_3.asp_cmp_blueprnt010_bnr.gif" width="600" height="60" border="0" alt="C Programming Skills - #3"><!--webbot bot="Navigation" i-checksum="45749" endspan --></p>

<p align="center">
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
// --></script><a href="cprog_2.asp" language="JavaScript" onmouseover="if(MSFPhover) document['MSFPnav1'].src=MSFPnav1h.src" onmouseout="if(MSFPhover) document['MSFPnav1'].src=MSFPnav1n.src"><img src="../_derived/back_cmp_blueprnt010_back.gif" width="100" height="20" border="0" alt="Back" align="middle" name="MSFPnav1"></a> <script language="JavaScript"><!--
if(MSFPhover) { MSFPnav2n=MSFPpreload("../_derived/home_cmp_blueprnt010_home.gif"); MSFPnav2h=MSFPpreload("../_derived/home_cmp_blueprnt010_home_a.gif"); }
// --></script><a href="../" language="JavaScript" onmouseover="if(MSFPhover) document['MSFPnav2'].src=MSFPnav2h.src" onmouseout="if(MSFPhover) document['MSFPnav2'].src=MSFPnav2n.src"><img src="../_derived/home_cmp_blueprnt010_home.gif" width="100" height="20" border="0" alt="Home" align="middle" name="MSFPnav2"></a> <script language="JavaScript"><!--
if(MSFPhover) { MSFPnav3n=MSFPpreload("../_derived/up_cmp_blueprnt010_up.gif"); MSFPnav3h=MSFPpreload("../_derived/up_cmp_blueprnt010_up_a.gif"); }
// --></script><a href="default.asp" language="JavaScript" onmouseover="if(MSFPhover) document['MSFPnav3'].src=MSFPnav3h.src" onmouseout="if(MSFPhover) document['MSFPnav3'].src=MSFPnav3n.src"><img src="../_derived/up_cmp_blueprnt010_up.gif" width="100" height="20" border="0" alt="Up" align="middle" name="MSFPnav3"></a> <script language="JavaScript"><!--
if(MSFPhover) { MSFPnav4n=MSFPpreload("../_derived/next_cmp_blueprnt010_next.gif"); MSFPnav4h=MSFPpreload("../_derived/next_cmp_blueprnt010_next_a.gif"); }
// --></script><a href="cprog_4.asp" language="JavaScript" onmouseover="if(MSFPhover) document['MSFPnav4'].src=MSFPnav4h.src" onmouseout="if(MSFPhover) document['MSFPnav4'].src=MSFPnav4n.src"><img src="../_derived/next_cmp_blueprnt010_next.gif" width="100" height="20" border="0" alt="Next" align="middle" name="MSFPnav4"></a><!--webbot bot="Navigation" i-checksum="18759" endspan --></p>

<p><font size="3"><em>[Note: This was originally written for &quot;FYI&quot;, the internal
newsletter for the worldwide software engineering departments of Dendrite International]</em></font></p>

<p><font size="3">Here we have an example of a programmer making a few unfounded
assumptions <i>and</i> overlooking the obvious. Can you spot them? (Except for removing
the programmer's name--to spare him an further embarrassment-- the function below is
exactly as it appears in the Dendrite source file -- demonstrating not only the author's
grand programming style, but also his rich command of the English language.)</font></p>

<!--mstheme--></font><pre><font size="3" face="Courier New">/*
* strb0trim
* Remove leading and trailing spaces + leading '0's.
*
* NOTES:
* o Return a pointer into the provided (modified) buffer.
* o Special case is &quot;0&quot;, which must be returned untouched.
*
*/
char *strb0trim(register char *s)
{
	register char *p;

	/* locate the end */
	p = s + strlen(s) - 1;

	/* trim trailing shit unconditionally */
	while(*p==' ' &amp;&amp; *p)
		*p--='\0';

	/* trim leading shit - but not to death */
	while(*s==' ' || (*s=='0' &amp;&amp; *(s+1)))
		s++;

	return s;
}</font></pre><!--mstheme--><font face="century gothic,arial,helvetica">

<p><font size="3">The section with the most trouble is :</font></p>

<!--mstheme--></font><pre><font size="3" face="Courier New">while(*p==' ' &amp;&amp; *p)
	*p--='\0';</font></pre><!--mstheme--><font face="century gothic,arial,helvetica">

<p><font size="3">Let's stop and think about this of a second. (Something the programmer
obviously didn't do). It says loop while the character pointed to is <i>equal</i> to a
space, and while <i>not equal</i> to a zero. Now, if it's a blank, it's <i>guaranteed</i>
to not be a zero now, isn't it? So the second comparison is completely superfluous, and
that will function the same as if written:</font></p>

<!--mstheme--></font><pre><font size="3" face="Courier New">while(*p==' ')
	*p--='\0';</font></pre><!--mstheme--><font face="century gothic,arial,helvetica">

<p><font size="3">But, that's not good enough. The programmer knew what he wanted to do,
he just went about it all wrong. In the loop, we are starting at the end of the string and
work back towards the beginning, erasing spaces as we go. But what if the string is
entirely spaces? We have to have some way to stop at the beginning of the string. The
original function thought it would look for the zero which ended the string immediately
before this string in memory. </font></p>

<p><font size="3"><b>So, What's wrong with that? </b>This is bad for a number of reasons.
First of all, there is no guarantee that the string before it in memory is null
terminated. Consider this scenario: A fixed field length record is read into memory. One
field is copied into a temporary buffer, and processed using this function. Based on the
results of that, the record is modified and written out again. Sounds like a very basic
and straightforward procedure. Then why is the file being corrupted? The temporary buffer
will probably be in memory immediately after the file record. If the value in the
temporary buffer is all blanks, the function will continue going backwards in memory, into
the record buffer, and continue erasing spaces in the blank-padded file record.</font></p>

<p><font size="3">And, that uses one of the assumptions the original programmer did --
that the object immediately before the string in memory is another string. But who's to
say it won't be something else? An integer perhaps? If so, you have a 1 in 256 chance that
the byte immediate before the string is 0x20 (i.e., a space). You call a function and
suddenly an unrelated variable changes it's value.</font></p>

<p><font size="3"><b>Wait -- It gets worse. </b>Consider what would happen if the string
were a malloc()ed block? Then, most likely, the byte immediately before the string is a
pointer used by the memory manager to point to the next memory block. And again, there's a
1 in 256 chance that it'll be a 0x20. If so, this function could replace it with a 0x00,
and your program dies a horrible death-- but not immediately where you might have a chance
to spot the cause quickly, but instead several lines downstream, when you next try to
malloc a block.</font></p>

<p><font size="3"><b>So what can we do about it? </b>Well, we know that the pointer
&quot;s&quot; is the start of the string, so why not test against that? This would make
the offending lines:</font></p>

<!--mstheme--></font><pre><font size="3" face="Courier New">while(*p==' ' &amp;&amp; p &gt; s)
	*p--='\0';</font></pre><!--mstheme--><font face="century gothic,arial,helvetica">

<p><font size="3"><b>Some more to think about: </b>This removes spaces (0x20), but what
about tabs, line feeds, carriage returns and so forth? Should we be using </font><font size="3" face="Courier New">isspace(*p) </font><font size="3">instead of </font><font size="3" face="Courier New">*p==' ' </font><font size="3">to test for all manner of
whitespace? Also, this function returns a pointer inside the original buffer, which means
if this block were malloced, a separate pointer will have to be maintained by the calling
routine, so it can later be freed. Would it be better if we shifted the significant data
up to the first position of the buffer, and returned the pointer we were given?</font></p>

<!--msthemeseparator--><p align="center"><img src="../_themes/blueprnt/bluhorsa.gif" width="600" height="10"></p>

<p><font size="4">Copyright &copy; 1994, James M. Curran </font></p>

<p>
<!--webbot bot="Navigation" S-Type="arrows" S-Orientation="horizontal" S-Rendering="graphics" B-Include-Home="TRUE" B-Include-Up="TRUE" U-Page S-Target startspan --><script language="JavaScript"><!--
if(MSFPhover) { MSFPnav5n=MSFPpreload("../_derived/back_cmp_blueprnt010_back.gif"); MSFPnav5h=MSFPpreload("../_derived/back_cmp_blueprnt010_back_a.gif"); }
// --></script><a href="cprog_2.asp" language="JavaScript" onmouseover="if(MSFPhover) document['MSFPnav5'].src=MSFPnav5h.src" onmouseout="if(MSFPhover) document['MSFPnav5'].src=MSFPnav5n.src"><img src="../_derived/back_cmp_blueprnt010_back.gif" width="100" height="20" border="0" alt="Back" align="middle" name="MSFPnav5"></a> <script language="JavaScript"><!--
if(MSFPhover) { MSFPnav6n=MSFPpreload("../_derived/home_cmp_blueprnt010_home.gif"); MSFPnav6h=MSFPpreload("../_derived/home_cmp_blueprnt010_home_a.gif"); }
// --></script><a href="../" language="JavaScript" onmouseover="if(MSFPhover) document['MSFPnav6'].src=MSFPnav6h.src" onmouseout="if(MSFPhover) document['MSFPnav6'].src=MSFPnav6n.src"><img src="../_derived/home_cmp_blueprnt010_home.gif" width="100" height="20" border="0" alt="Home" align="middle" name="MSFPnav6"></a> <script language="JavaScript"><!--
if(MSFPhover) { MSFPnav7n=MSFPpreload("../_derived/up_cmp_blueprnt010_up.gif"); MSFPnav7h=MSFPpreload("../_derived/up_cmp_blueprnt010_up_a.gif"); }
// --></script><a href="default.asp" language="JavaScript" onmouseover="if(MSFPhover) document['MSFPnav7'].src=MSFPnav7h.src" onmouseout="if(MSFPhover) document['MSFPnav7'].src=MSFPnav7n.src"><img src="../_derived/up_cmp_blueprnt010_up.gif" width="100" height="20" border="0" alt="Up" align="middle" name="MSFPnav7"></a> <script language="JavaScript"><!--
if(MSFPhover) { MSFPnav8n=MSFPpreload("../_derived/next_cmp_blueprnt010_next.gif"); MSFPnav8h=MSFPpreload("../_derived/next_cmp_blueprnt010_next_a.gif"); }
// --></script><a href="cprog_4.asp" language="JavaScript" onmouseover="if(MSFPhover) document['MSFPnav8'].src=MSFPnav8h.src" onmouseout="if(MSFPhover) document['MSFPnav8'].src=MSFPnav8n.src"><img src="../_derived/next_cmp_blueprnt010_next.gif" width="100" height="20" border="0" alt="Next" align="middle" name="MSFPnav8"></a><!--webbot bot="Navigation" i-checksum="63811" endspan --></p>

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
