<%@ LANGUAGE="VBSCRIPT" %>
<!DOCTYPE HTML PUBLIC "-//IETF//DTD HTML//EN">
<html>
<!-- #INCLUDE FILE="Referer.asp" -->

<head>
<meta name="GENERATOR" content="Microsoft FrontPage 6.0">
<title>C Programming Skills&quot;&nbsp; 2</title>

<meta name="Microsoft Theme" content="blueprnt 011">
</head>

<body background="../_themes/blueprnt/blutextb.gif" bgcolor="#FFFFFF" text="#003399" link="#3366FF" vlink="#9900FF" alink="#000066"><!--mstheme--><font face="century gothic,arial,helvetica">

<p align="center"><font size="3"><em>
<!--webbot bot="Navigation" S-Type="banner" S-Rendering S-Orientation B-Include-Home B-Include-Up U-Page S-Target startspan --><img src="_derived/cprog_2.asp_cmp_blueprnt010_bnr.gif" width="600" height="60" border="0" alt="C Programming Skills&quot;  2"><!--webbot bot="Navigation" i-checksum="3758" endspan --></em></font></p>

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
// --></script><a href="cprog_1.asp" language="JavaScript" onmouseover="if(MSFPhover) document['MSFPnav1'].src=MSFPnav1h.src" onmouseout="if(MSFPhover) document['MSFPnav1'].src=MSFPnav1n.src"><img src="../_derived/back_cmp_blueprnt010_back.gif" width="100" height="20" border="0" alt="Back" align="middle" name="MSFPnav1"></a> <script language="JavaScript"><!--
if(MSFPhover) { MSFPnav2n=MSFPpreload("../_derived/home_cmp_blueprnt010_home.gif"); MSFPnav2h=MSFPpreload("../_derived/home_cmp_blueprnt010_home_a.gif"); }
// --></script><a href="../" language="JavaScript" onmouseover="if(MSFPhover) document['MSFPnav2'].src=MSFPnav2h.src" onmouseout="if(MSFPhover) document['MSFPnav2'].src=MSFPnav2n.src"><img src="../_derived/home_cmp_blueprnt010_home.gif" width="100" height="20" border="0" alt="Home" align="middle" name="MSFPnav2"></a> <script language="JavaScript"><!--
if(MSFPhover) { MSFPnav3n=MSFPpreload("../_derived/up_cmp_blueprnt010_up.gif"); MSFPnav3h=MSFPpreload("../_derived/up_cmp_blueprnt010_up_a.gif"); }
// --></script><a href="default.asp" language="JavaScript" onmouseover="if(MSFPhover) document['MSFPnav3'].src=MSFPnav3h.src" onmouseout="if(MSFPhover) document['MSFPnav3'].src=MSFPnav3n.src"><img src="../_derived/up_cmp_blueprnt010_up.gif" width="100" height="20" border="0" alt="Up" align="middle" name="MSFPnav3"></a> <script language="JavaScript"><!--
if(MSFPhover) { MSFPnav4n=MSFPpreload("../_derived/next_cmp_blueprnt010_next.gif"); MSFPnav4h=MSFPpreload("../_derived/next_cmp_blueprnt010_next_a.gif"); }
// --></script><a href="cprog_3.asp" language="JavaScript" onmouseover="if(MSFPhover) document['MSFPnav4'].src=MSFPnav4h.src" onmouseout="if(MSFPhover) document['MSFPnav4'].src=MSFPnav4n.src"><img src="../_derived/next_cmp_blueprnt010_next.gif" width="100" height="20" border="0" alt="Next" align="middle" name="MSFPnav4"></a><!--webbot bot="Navigation" i-checksum="18623" endspan --></p>

<p><font size="3"><em>[Note: This was originally written for &quot;FYI&quot;, the internal
newsletter for the worldwide software engineering departments of Dendrite International]</em></font></p>

<p><font size="3">Here again we have an example of a simple function, made much more
complicated in an attempt to be &quot;generic&quot; by having it &quot;make no
assumptions&quot; about the input. So what's wrong with it ?</font></p>

<!--mstheme--></font><pre><font size="3" face="Courier New">#include &lt;ctype.h&gt;
/*
* Copy a database time into a target string 
* (i.e. &quot;16.02.00.000000&quot; -&gt; &quot;16:02&quot;)
*/
static void	CopyTime(char *pTarget, char *pSource)
{
	int	I;
	char	Tmp[6];</font>  </pre><!--mstheme--><font face="century gothic,arial,helvetica"><!--mstheme--></font><pre><font size="3" face="Courier New">	Tmp[sizeof(Tmp) - 1] = '\0';
	for (I = 0; I &lt; sizeof(Tmp) - 1; I++)
	{
		if (isdigit(pSource[I]))
			Tmp[I] = pSource[I];
		else
			Tmp[I] = ':';
	}
	strcat(pTarget, Tmp);</font>  </pre><!--mstheme--><font face="century gothic,arial,helvetica"><!--mstheme--></font><pre><font size="3" face="Courier New">}</font>  </pre><!--mstheme--><font face="century gothic,arial,helvetica">

<p><font size="3">This function is <i>intended </i>to take an input string in the form
&quot;HH.MM.SS.etc&quot;, but it goes to some length as to not <i>assume</i> the string is
in that form. But it makes that assumption anyway -- it's just a little more hidden in the
code. Try it with any form of bad input, and compare its results to those from this
simplified version:</font></p>

<!--mstheme--></font><pre><font size="3" face="Courier New">static char *CopyTime(char *pTarget, const char *pSource)
{
	memcpy(pTarget, pSource,5);
	pTarget[2] = ':';
	pTarget[5] = END_OF_STRING;
	return(pTarget);
}</font>  </pre><!--mstheme--><font face="century gothic,arial,helvetica"><!--mstheme--></font><table border="1" cellpadding="7" width="356" bordercolordark="#003399" bordercolorlight="#3366FF">
  <tr>
	<td width="33%"><!--mstheme--><font face="century gothic,arial,helvetica"><font size="3">Input</font><!--mstheme--></font></td>
	<td width="20%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3">Output <br>
	Orig. Method</font><!--mstheme--></font></td>
	<td width="24%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3">Output <br>
	New Method</font><!--mstheme--></font></td>
	<td width="23%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3">Comparison</font><!--mstheme--></font></td>
  </tr>
  <tr>
	<td width="33%"><!--mstheme--><font face="century gothic,arial,helvetica"><font size="3" face="Courier New">16.20.33.12345</font><!--mstheme--></font></td>
	<td width="20%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3" face="Courier New">16:20</font><!--mstheme--></font></td>
	<td width="24%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3" face="Courier New">16:20</font><!--mstheme--></font></td>
	<td width="23%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3">Both OK</font><!--mstheme--></font></td>
  </tr>
  <tr>
	<td width="33%"><!--mstheme--><font face="century gothic,arial,helvetica"><font size="3" face="Courier New">09H45M59S999T</font><!--mstheme--></font></td>
	<td width="20%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3" face="Courier New">09:45</font><!--mstheme--></font></td>
	<td width="24%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3" face="Courier New">09:45</font><!--mstheme--></font></td>
	<td width="23%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3">Both OK</font><!--mstheme--></font></td>
  </tr>
  <tr>
	<td width="33%"><!--mstheme--><font face="century gothic,arial,helvetica"><font size="3" face="Courier New">4.20.33.12345</font><!--mstheme--></font></td>
	<td width="20%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3" face="Courier New">4:20:</font><!--mstheme--></font></td>
	<td width="24%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3" face="Courier New">4.:0.</font><!--mstheme--></font></td>
	<td width="23%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3">Both Bad</font><!--mstheme--></font></td>
  </tr>
  <tr>
	<td width="33%"><!--mstheme--><font face="century gothic,arial,helvetica"><font size="3" face="Courier New">16.2.33.5555</font><!--mstheme--></font></td>
	<td width="20%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3" face="Courier New">16:2:</font><!--mstheme--></font></td>
	<td width="24%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3" face="Courier New">16:2.</font><!--mstheme--></font></td>
	<td width="23%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3">Both Bad</font><!--mstheme--></font></td>
  </tr>
  <tr>
	<td width="33%"><!--mstheme--><font face="century gothic,arial,helvetica"><font size="3" face="Courier New">GO4IT</font><!--mstheme--></font></td>
	<td width="20%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3" face="Courier New">::4::</font><!--mstheme--></font></td>
	<td width="24%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3" face="Courier New">GO:IT</font><!--mstheme--></font></td>
	<td width="23%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3">Both Bad</font><!--mstheme--></font></td>
  </tr>
  <tr>
	<td width="33%"><!--mstheme--><font face="century gothic,arial,helvetica"><font size="3" face="Courier New">HAPPYHAPPYJOYJOY</font><!--mstheme--></font></td>
	<td width="20%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3" face="Courier New">:::::</font><!--mstheme--></font></td>
	<td width="24%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3" face="Courier New">HA:PY</font><!--mstheme--></font></td>
	<td width="23%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3">Both Bad</font><!--mstheme--></font></td>
  </tr>
</table><!--mstheme--><font face="century gothic,arial,helvetica">

<p><font size="3">As you can see, the &quot;robust&quot; original version is no better at
producing a correct string than is my simplified version, which will run faster, require
less code space, and is more obvious in what it's doing. So what's the point of doing the
long version ?</font></p>

<p><font size="3">Of course, you might say there's not much virtue in being &quot;equally
bad&quot;. So, if we're going to doing extra work on the assumption that the input may be
bad, why not do something useful. How about if we verified the input, and &quot;corrected
&quot; it -- make sure we have a number before the punctuation, a number after the
punctuation, and on output they both have two digits. If we can't, how about returning an
error condition, so that we know we've got a problem.</font></p>

<p><font size="3">As a side note, I've made two minor changes to the programming interface
to the function. In my new version, the function declares the source string as
&quot;constant&quot;, and returns a character pointer. I've always felt that since we have
the ability to return a value from a function, we might as well use it as much as we can.
Here, the return value is the destination string, as per the C library standard. This
allows the programmer to do such wild things as:</font></p>

<!--mstheme--></font><pre><font size="3" face="Courier New">char buf[100];
strcat(strcat(strcat(strcpy(buf,FirstName),&quot; &quot;),MiddleInit),&quot;. &quot;), LastName);</font>  </pre><!--mstheme--><font face="century gothic,arial,helvetica">

<p><font size="3">if you're into that kind of thing. An alternate use for the return value
would be to offer a success or failure code.</font></p>

<p><font size="3">A common misconception is that if a function parameter is declared as
being a const char pointer, the actual value passed has to point to a const character
array. In fact, the reverse is true. The &quot;const&quot; only says that this function
won't change the contents where it's pointing, and that a constant character array <i>can</i>
be used. However, if the &quot;const&quot; is omitted from the declaration, the compiler
will have to assume that the function will change the contents, and therefore, it will
have to reject any attempt to pass a const object. With the &quot;const&quot; is the
declaration, const arrays can be used. The use of const arrays can be very handy, as they
can be placed into read-only blocks of the program. This is helpful in Windows, where it
allows any number of read-only segments, but prefers each program use only one 64K
read-write segment. Also, on the Newton, where programs are distributed on FlashMemory
cards, and potentially in ROM, the ability to position as much as possible in read-only
memory could be important.</font></p>

<p><font size="3">One other issue to deal with in the original listing is the array
indexing. Treating a pointer as an array is very useful for random access in a table.
However, here, all we need is linear access to the data, and for that, pointers are more
efficient. By using array indexing, the compiler must calculate an offset into the buffer
-- by multiplying if this is anything other than a character array -- and add it to the
start of the buffer. By stepping through an array with a pointer, the compiler can use the
register increment instruction-- usually the fastest instruction on the machine. </font></p>

<p><font size="3">Putting together everything given above, we get the following. It's now
larger &amp; slower than the original (but not as bad as it could have been), but is
genuinely more robust and bullet-proof than the first version.</font></p>

<!--mstheme--></font><pre><font size="3" face="Courier New">static char *CopyTime(char *pTarget, const char *pSource)
{
	int	hours;
	int	mins;
	char	*pTmp;</font>  </pre><!--mstheme--><font face="century gothic,arial,helvetica"><!--mstheme--></font><pre><font size="3" face="Courier New">	hours = atoi(pSource); /* Everything before 1st nondigit */
	while (isdigit(pTmp))
	{
		if (*pTmp == END_OF_STRING)
			return(NULL);	/* all digits == ERROR */
		pTmp++;
	}

	/* Check here for specific character after digits ?*/
	pTmp++;

	if (isdigit(pTmp) == FALSE)
		return(NULL);	/* error is digit doesn't follow ':' */

	mins = atoi(pTmp);
	sprintf(pTarget, &quot;%02d:%02d&quot;,hours, min);

	return(pTarget);
}</font>  </pre><!--mstheme--><font face="century gothic,arial,helvetica">

<p>&nbsp;</p>

<!--mstheme--></font><table border="1" cellpadding="7" width="362" bordercolordark="#003399" bordercolorlight="#3366FF">
  <tr>
	<td width="33%"><!--mstheme--><font face="century gothic,arial,helvetica"><font size="3">Input</font><!--mstheme--></font></td>
	<td width="21%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3">Output <br>
	Orig. Method</font><!--mstheme--></font></td>
	<td width="22%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3">Output <br>
	New Method</font><!--mstheme--></font></td>
	<td width="24%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3">Comparison</font><!--mstheme--></font></td>
  </tr>
  <tr>
	<td width="33%"><!--mstheme--><font face="century gothic,arial,helvetica"><font size="3" face="Courier New">16.20.33.12345</font><!--mstheme--></font></td>
	<td width="21%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3" face="Courier New">16:20</font><!--mstheme--></font></td>
	<td width="22%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3" face="Courier New">16:20</font><!--mstheme--></font></td>
	<td width="24%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3">Both OK</font><!--mstheme--></font></td>
  </tr>
  <tr>
	<td width="33%"><!--mstheme--><font face="century gothic,arial,helvetica"><font size="3" face="Courier New">09H45M59S999T</font><!--mstheme--></font></td>
	<td width="21%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3" face="Courier New">09:45</font><!--mstheme--></font></td>
	<td width="22%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3" face="Courier New">09:45</font><!--mstheme--></font></td>
	<td width="24%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3">Both OK</font><!--mstheme--></font></td>
  </tr>
  <tr>
	<td width="33%"><!--mstheme--><font face="century gothic,arial,helvetica"><font size="3" face="Courier New">4.20.33.12345</font><!--mstheme--></font></td>
	<td width="21%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3" face="Courier New">4:20:</font><!--mstheme--></font></td>
	<td width="22%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3" face="Courier New">04:20</font><!--mstheme--></font></td>
	<td width="24%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3">NOW OK!</font><!--mstheme--></font></td>
  </tr>
  <tr>
	<td width="33%"><!--mstheme--><font face="century gothic,arial,helvetica"><font size="3" face="Courier New">16.2.33.5555</font><!--mstheme--></font></td>
	<td width="21%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3" face="Courier New">16:2:</font><!--mstheme--></font></td>
	<td width="22%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3" face="Courier New">16:02</font><!--mstheme--></font></td>
	<td width="24%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3">NOW OK!</font><!--mstheme--></font></td>
  </tr>
  <tr>
	<td width="33%"><!--mstheme--><font face="century gothic,arial,helvetica"><font size="3" face="Courier New">GO4IT</font><!--mstheme--></font></td>
	<td width="21%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3" face="Courier New">::4::</font><!--mstheme--></font></td>
	<td width="22%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3" face="Courier New">NULL</font><!--mstheme--></font></td>
	<td width="24%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3">Error Noted!</font><!--mstheme--></font></td>
  </tr>
  <tr>
	<td width="33%"><!--mstheme--><font face="century gothic,arial,helvetica"><font size="3" face="Courier New">HAPPYHAPPYJOYJOY</font><!--mstheme--></font></td>
	<td width="21%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3" face="Courier New">:::::</font><!--mstheme--></font></td>
	<td width="22%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3" face="Courier New">NULL</font><!--mstheme--></font></td>
	<td width="24%"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="3">Error Noted!</font><!--mstheme--></font></td>
  </tr>
</table><!--mstheme--><font face="century gothic,arial,helvetica">

<p><font size="3">But, we're not quite done yet. Let us consider the stability of our
input. If we are going to be getting these initial strings from user input, then the above
routine would probably be the best, because we could get bad input at any time. But what
if the input string came from another routine, which gets it values from the system clock.
In this case, the input will either be good; or it will be bad, in which case, we'll fix
the other routine and then it'll be good. However, the important point is, once it's
&quot;fixed&quot;, our input will be stable and reliable. So, what we really want is
strong error checking while we are testing the program, and then, when everything is
working, a fast and efficient version for when we release it to our customers. This
reveals the beauty of the &quot;assert&quot; macro, of the standard C library. </font></p>

<p><font size="3">&quot;Assert()&quot; tests for a condition, and if it's not met, lets
you know there's trouble in no uncertain terms -- it gives you a message and kicks you out
of the program. It's not very pretty. But the truly wondrous aspect of it, is that if you
include the </font><font size="3" face="Courier New">#define NDEBUG </font><font size="3">(&quot;no
debug&quot;), all of the assert()s are magically removed from your program. (Actually, the
preprocessor replaces them with &quot;</font><font size="3" face="Courier New">(void)
NULL;&quot;</font><font size="3"> which the compiler then removes). Which means we can now
use the following:</font></p>

<!--mstheme--></font><pre><font size="3" face="Courier New">#include &lt;assert.h&gt;
static char *CopyTime(char *pTarget, const char *pSource)
{
	assert(pSource[0] &gt;= '0' &amp;&amp; pSource[0] &lt;= '2');
	assert(pSource[1] &gt;= '0' &amp;&amp; pSource[1] &lt;= '9');
	assert(pSource[2] == '.');
	assert(pSource[3] &gt;= '0' &amp;&amp; pSource[3] &lt;= '5');
	assert(pSource[4] &gt;= '0' &amp;&amp; pSource[4] &lt;= '9');

	memcpy(pTarget, pSource,5);

	pTarget[2] = ':';
	pTarget[5] = END_OF_STRING;

	return(pTarget);
}</font>  </pre><!--mstheme--><font face="century gothic,arial,helvetica">

<p>&nbsp;</p>

<p><font size="3">Now, if at any point during testing, some part of the input string is
bad, we'll get a message similar to the following: </font></p>

<!--mstheme--></font><pre><font size="3" face="Courier New">Assertion failed: pSource[2] == '.', file testi.c, line 8
Abnormal program termination</font>  </pre><!--mstheme--><font face="century gothic,arial,helvetica">

<p><font size="3">But when we deliver it to a customer, all that runs is the fast short
version.</font></p>

<!--msthemeseparator--><p align="center"><img src="../_themes/blueprnt/bluhorsa.gif" width="600" height="10"></p>

<p><font size="4">Copyright &copy; 1994, James M. Curran </font></p>

<p>
<!--webbot bot="Navigation" S-Type="arrows" S-Orientation="horizontal" S-Rendering="graphics" B-Include-Home="TRUE" B-Include-Up="TRUE" U-Page S-Target startspan --><script language="JavaScript"><!--
if(MSFPhover) { MSFPnav5n=MSFPpreload("../_derived/back_cmp_blueprnt010_back.gif"); MSFPnav5h=MSFPpreload("../_derived/back_cmp_blueprnt010_back_a.gif"); }
// --></script><a href="cprog_1.asp" language="JavaScript" onmouseover="if(MSFPhover) document['MSFPnav5'].src=MSFPnav5h.src" onmouseout="if(MSFPhover) document['MSFPnav5'].src=MSFPnav5n.src"><img src="../_derived/back_cmp_blueprnt010_back.gif" width="100" height="20" border="0" alt="Back" align="middle" name="MSFPnav5"></a> <script language="JavaScript"><!--
if(MSFPhover) { MSFPnav6n=MSFPpreload("../_derived/home_cmp_blueprnt010_home.gif"); MSFPnav6h=MSFPpreload("../_derived/home_cmp_blueprnt010_home_a.gif"); }
// --></script><a href="../" language="JavaScript" onmouseover="if(MSFPhover) document['MSFPnav6'].src=MSFPnav6h.src" onmouseout="if(MSFPhover) document['MSFPnav6'].src=MSFPnav6n.src"><img src="../_derived/home_cmp_blueprnt010_home.gif" width="100" height="20" border="0" alt="Home" align="middle" name="MSFPnav6"></a> <script language="JavaScript"><!--
if(MSFPhover) { MSFPnav7n=MSFPpreload("../_derived/up_cmp_blueprnt010_up.gif"); MSFPnav7h=MSFPpreload("../_derived/up_cmp_blueprnt010_up_a.gif"); }
// --></script><a href="default.asp" language="JavaScript" onmouseover="if(MSFPhover) document['MSFPnav7'].src=MSFPnav7h.src" onmouseout="if(MSFPhover) document['MSFPnav7'].src=MSFPnav7n.src"><img src="../_derived/up_cmp_blueprnt010_up.gif" width="100" height="20" border="0" alt="Up" align="middle" name="MSFPnav7"></a> <script language="JavaScript"><!--
if(MSFPhover) { MSFPnav8n=MSFPpreload("../_derived/next_cmp_blueprnt010_next.gif"); MSFPnav8h=MSFPpreload("../_derived/next_cmp_blueprnt010_next_a.gif"); }
// --></script><a href="cprog_3.asp" language="JavaScript" onmouseover="if(MSFPhover) document['MSFPnav8'].src=MSFPnav8h.src" onmouseout="if(MSFPhover) document['MSFPnav8'].src=MSFPnav8n.src"><img src="../_derived/next_cmp_blueprnt010_next.gif" width="100" height="20" border="0" alt="Next" align="middle" name="MSFPnav8"></a><!--webbot bot="Navigation" i-checksum="63777" endspan --></p>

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
