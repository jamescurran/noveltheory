<%@ LANGUAGE="VBSCRIPT" %>
<!DOCTYPE HTML PUBLIC "-//IETF//DTD HTML//EN">
<html>
<!-- #INCLUDE FILE="Referer.asp" -->

<head>
<meta name="GENERATOR" content="Microsoft FrontPage 6.0">
<title>C Programming Skills - #5</title>

<meta name="Microsoft Theme" content="blueprnt 111">
</head>

<body background="../_themes/blueprnt/blutextb.gif" bgcolor="#FFFFCC" text="#003366" link="#9900FF" vlink="#3366FF" alink="#99CCFF"><!--mstheme--><font face="century gothic,arial,helvetica">

<p align="center"><font size="3"><em>
<!--webbot bot="Navigation" S-Type="banner" S-Rendering S-Orientation B-Include-Home B-Include-Up U-Page S-Target startspan --><img src="_derived/cprog_5.asp_cmp_blueprnt110_bnr.gif" width="600" height="60" border="0" alt="C Programming Skills - #5"><!--webbot bot="Navigation" i-checksum="45763" endspan --></em></font></p>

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
if(MSFPhover) { MSFPnav1n=MSFPpreload("../_derived/back_cmp_blueprnt110_back.gif"); MSFPnav1h=MSFPpreload("../_derived/back_cmp_blueprnt110_back_a.gif"); }
// --></script><a href="cprog_4.asp" language="JavaScript" onmouseover="if(MSFPhover) document['MSFPnav1'].src=MSFPnav1h.src" onmouseout="if(MSFPhover) document['MSFPnav1'].src=MSFPnav1n.src"><img src="../_derived/back_cmp_blueprnt110_back.gif" width="100" height="20" border="0" alt="Back" align="middle" name="MSFPnav1"></a> <script language="JavaScript"><!--
if(MSFPhover) { MSFPnav2n=MSFPpreload("../_derived/home_cmp_blueprnt110_home.gif"); MSFPnav2h=MSFPpreload("../_derived/home_cmp_blueprnt110_home_a.gif"); }
// --></script><a href="../" language="JavaScript" onmouseover="if(MSFPhover) document['MSFPnav2'].src=MSFPnav2h.src" onmouseout="if(MSFPhover) document['MSFPnav2'].src=MSFPnav2n.src"><img src="../_derived/home_cmp_blueprnt110_home.gif" width="100" height="20" border="0" alt="Home" align="middle" name="MSFPnav2"></a> <script language="JavaScript"><!--
if(MSFPhover) { MSFPnav3n=MSFPpreload("../_derived/up_cmp_blueprnt110_up.gif"); MSFPnav3h=MSFPpreload("../_derived/up_cmp_blueprnt110_up_a.gif"); }
// --></script><a href="default.asp" language="JavaScript" onmouseover="if(MSFPhover) document['MSFPnav3'].src=MSFPnav3h.src" onmouseout="if(MSFPhover) document['MSFPnav3'].src=MSFPnav3n.src"><img src="../_derived/up_cmp_blueprnt110_up.gif" width="100" height="20" border="0" alt="Up" align="middle" name="MSFPnav3"></a> <script language="JavaScript"><!--
if(MSFPhover) { MSFPnav4n=MSFPpreload("../_derived/next_cmp_blueprnt110_next.gif"); MSFPnav4h=MSFPpreload("../_derived/next_cmp_blueprnt110_next_a.gif"); }
// --></script><a href="dialog_units.htm" language="JavaScript" onmouseover="if(MSFPhover) document['MSFPnav4'].src=MSFPnav4h.src" onmouseout="if(MSFPhover) document['MSFPnav4'].src=MSFPnav4n.src"><img src="../_derived/next_cmp_blueprnt110_next.gif" width="100" height="20" border="0" alt="Next" align="middle" name="MSFPnav4"></a><!--webbot bot="Navigation" i-checksum="8419" endspan --></p>

<p><font size="3"><em>[Note: This was originally written for &quot;FYI&quot;, the internal
newsletter for the worldwide software engineering departments of Dendrite International]</em></font></p>

<p><font size="3">Recently, I&#146;ve heard some complaints that I&#146;m too rough in
these articles. Actually, I&#146;ve always thought that I was being gentle -- I never
reveal the author of the code I&#146;ve dissected on these pages, and when I used
recognizable Dendrite code, it&#146;s usually from someone who has left the company. Just
to show you what I could do if I &quot;let loose&quot;, this month we&#146;ll study a
snippet of code from someone completely outside of Dendrite.</font></p>

<p><font size="3">This function was recently published in the &quot;Letters&quot; section
of the &quot;C/C++ Users Journal&quot;. The author had seen a function with handled a
similar task in an earlier issue, and was offering this &quot;better&quot; way to do the
job (adding commas to a number):</font></p>

<!--mstheme--></font><pre><font size="3" face="Courier New">void FormatOutput(char * String)
{
	int	x,c,d,i;
	char	Work[20];

	x = strlen(String)-1;

	for (i=1,c=x+(x/3)+1,d=x; c&gt;0; --c,--d,++i)
	{
		if(i%4==0)
		{
			*(Work+(--c)) = ',';
			i=1;
		}
		*(Work+(c-1)) = *(String+d);
	}

	Work[x+(x/3)+1] = '\0';

	strcpy(String, Work);
}

void main(int argc, char *argv[])
{
	FormatOutput(argv[1]);

	printf(&quot;String format output=[ %s ]\n&quot;, argv[1]);
}</font></pre><!--mstheme--><font face="century gothic,arial,helvetica">

<p><font size="3">The author billed this method as &quot;shorter&quot; than that given in
the original article, but it achieves it's small size mostly by sticking several
statements on a single line. The line with the &quot;for()&quot; actually contains seven
separate actions, for example. If we were to &quot;unroll&quot; these to their equivalent
individual statements, the lines of code increase by 50% but they generate byte-for-byte
identical objects code (at least with Borland C++ 3.1 &amp; Microsoft Visual C++): </font></p>

<!--mstheme--></font><pre><font size="3" face="Courier New">#include &lt;stdio.h&gt;
#include &lt;string.h&gt;

void FormatOutput(char * String)
{
	int	x;
	int	c;
	int	d;
	int	i;
	char	Work[20];

	x = strlen(String)-1;

	i=1;
	c=x+(x/3)+1;
	d=x;

	while (c &gt; 0)
	{
		if(i%4==0)
		{
			--c;
			Work[c] = ',';
			i=1;
		}

		Work[c-1] = String[d];

		--c;
		--d;
		++i;
	}

	Work[x+(x/3)+1] = '\0';

	strcpy(String, Work);
}
</font></pre><!--mstheme--><font face="century gothic,arial,helvetica">

<p><font size="3">More important then the fact that the two versions produce identical
output on two particular compilers is that they are logical equivalent, so if they failed
to produce the same output a some compiler, I'd have to say that the problem is with the
compiler, not the source code.</font></p>

<p><font size="3">Also, note that I&#146;ve replaced the array accesses in the form of
&quot;*(Work+(c-1))&quot; with the form &quot;Work[c-1]&quot;. I imagine the author was
once told that pointer access is more efficient then array access, which is partly true --
but only in the sense that:</font></p>

<!--mstheme--></font><pre><font size="3" face="Courier New">	x=*ptr;
	ptr++;</font></pre><!--mstheme--><font face="century gothic,arial,helvetica">

<p><font size="3">is more efficient than:</font></p>

<!--mstheme--></font><pre><font size="3" face="Courier New">	x = ptr[i];
	i++;</font></pre><!--mstheme--><font face="century gothic,arial,helvetica">

<p><font size="3">This is particularly true if ptr is pointer to something larger than a
char. But once you index off the ptr (&quot;*(ptr+i)&quot;) the two formats are identical.
I've never seen (nor can I conceive of) a compiler generating different code for the two
forms. The Array style just seems easier to read.</font></p>

<p><font size="3">However, now that we've got the function laid out in front of us, other
optimizations become more obvious. First, the value &quot;x+(x/3)+1&quot; is calculated
twice. And what kind of a name is &quot;x&quot; for a variable? Also, note that
&quot;i&quot; starts at 1, and is reset to 1 every time i%4 ==0, which means i will never
get higher than 4. This means that the &quot;i%4==0&quot; can be replaced by
&quot;i==4&quot; which saves us the divide needed to generate the modulo. This may seem
like a minor point, but remember that a divide is one of the most expensive instructions
in clock-cycles. In fact, that divide, by itself, will take nearly as long as every other
instruction inside the inner loop. This one change by itself will nearly double the speed
of this function. When I emailed the author (The Info Highway at work!), he said on most
projects they profile an early version of system to determine where they should spend time
optimizing. In other words, they slap it together as fast as they can, and then, when they
realize it&#146;s too slow, they tried to figure out what they can patch to speed it up.
Sound familiar? Won&#146;t it be simpler just to do it right in the first place ?</font></p>

<p><font size="3">Next, note that first we subtract one from c in the line
&quot;Work[c-1]&quot;, and throw away that value after using it. And then, subtract one
from c in the very next line (&quot;--c;&quot;) and keep than value. This work can be
halved by moving the &quot;--c&quot; above the other line and making that &quot;Work[c]
=...&quot;</font></p>

<p><font size="3">But this leads us to another discovery. <i>Every</i> time the function
wants to use &quot;c&quot;, we subtract one from it first. Clearly, &quot;c&quot; is one
too high. Not surprising, since we add one to it when we assign it a value. By moving that
&quot;+1&quot; to the bottom (where we use that value again), we make our code a little
clearer. </font></p>

<p><font size="3">Finally, we have the issue of internationalization! As hopefully any
Dendriter knows, some countries have some funny ideas about how numbers should be
separated. Since there are about a thousand different theories on the best way to handle
this, all of which are beyond the scope if this article, we&#146;ll just try something
quick and utilitarian, a couple #defines. </font></p>

<p><font size="3">Assigning &quot;,&quot; to a mnemonic is simple enough, but in the
original design, the number of digits in the group is designated by a &quot;3&quot; in two
spots (which I&#146;ve already reduced to one), and by a &quot;4&quot; in another. But
this is easy to fix: &quot;i&quot; can go from 0 to 3, just as easily as it goes from 1 to
4.</font></p>

<p><font size="3">Putting all of this together, we get:</font></p>

<!--mstheme--></font><pre><font size="3" face="Courier New">#define	SEP_CHAR	','
#define	GROUP	3

void FormatOutput(char *String)
{
	int	SrcLen;
	int	ExtLen;
	int	c;
	int	d;
	int	grp;
	char	Work[20];

	SrcLen	= strlen(String)-1;
	ExtLen	= SrcLen+(SrcLen/GROUP);

	grp	= 0;
	c	= ExtLen;
	d	= SrcLen;

	while (c &gt; 0)
	{
		if (grp == GROUP)
		{
			Work[c] = SEP_CHAR;
			--c;
			grp = 0;
		}

		Work[c] = String[d];

		--c;
		--d;
		++grp;
	}

	Work[ExtLen+1] = '\0';

	strcpy(String, Work);
}</font></pre><!--mstheme--><font face="century gothic,arial,helvetica">

<p>&nbsp;</p>

<p><font size="3">This produces an object code which is slightly (5%) smaller then the
original, but with an inner loop which is 33% smaller. </font></p>

<p><font size="3">However, since I limited my changes to those inside the
&quot;blackbox&quot;, as to not change the function's interface, I could not address what
I think is the most significant problem with this routine - the fact that it copies the
lengthened string back into the space of the original. This assumes that the buffer
allocated for the original string is big enough not only for itself, but for what it will
later become. While this is not necessarily a bad thing, it requires very explicit
documentation, or disaster can occur. For an example of this, one need only take the very
demo code that the original author provided, and extend it slightly....</font></p>

<p>&nbsp;</p>

<!--mstheme--></font><pre><font size="3" face="Courier New">void main(int argc, char *argv[])
{
	FormatOutput(argv[1]);
	FormatOutput(argv[2]);

	printf(&quot;String format output=[%s]\n&quot;, argv[1]);
	printf(&quot;String format output=[%s]\n&quot;, argv[2]);
}
</font></pre><!--mstheme--><font face="century gothic,arial,helvetica">

<p><font size="3">Here, the compilers run-time library allocates space for command-line
parameters, but gives no extra for expansion. Running this with a command of :</font></p>

<!--mstheme--></font><pre><font size="3" face="Courier New">	TEST 1234567 12345</font></pre><!--mstheme--><font face="century gothic,arial,helvetica">

<p><font size="3">one would expect a response of </font></p>

<!--mstheme--></font><pre><font size="3" face="Courier New">	String format output = [1,234,567]
	String format output = [12,345]</font></pre><!--mstheme--><font face="century gothic,arial,helvetica">

<p><font size="3">However, what you would get would be:</font></p>

<!--mstheme--></font><pre><font size="3" face="Courier New">	String format output = [1,234,567]
	String format output = [7]</font></pre><!--mstheme--><font face="century gothic,arial,helvetica">

<p><font size="3">as the expanded first string overwrote the second.</font></p>

<p>&nbsp;</p>

<!--msthemeseparator--><p align="center"><img src="../_themes/blueprnt/bluhorsa.gif" width="600" height="10"></p>

<p><font size="4">Copyright &copy; 1994, James M. Curran </font></p>

<p>
<!--webbot bot="Navigation" S-Type="arrows" S-Orientation="horizontal" S-Rendering="graphics" B-Include-Home="TRUE" B-Include-Up="TRUE" U-Page S-Target startspan --><script language="JavaScript"><!--
if(MSFPhover) { MSFPnav5n=MSFPpreload("../_derived/back_cmp_blueprnt110_back.gif"); MSFPnav5h=MSFPpreload("../_derived/back_cmp_blueprnt110_back_a.gif"); }
// --></script><a href="cprog_4.asp" language="JavaScript" onmouseover="if(MSFPhover) document['MSFPnav5'].src=MSFPnav5h.src" onmouseout="if(MSFPhover) document['MSFPnav5'].src=MSFPnav5n.src"><img src="../_derived/back_cmp_blueprnt110_back.gif" width="100" height="20" border="0" alt="Back" align="middle" name="MSFPnav5"></a> <script language="JavaScript"><!--
if(MSFPhover) { MSFPnav6n=MSFPpreload("../_derived/home_cmp_blueprnt110_home.gif"); MSFPnav6h=MSFPpreload("../_derived/home_cmp_blueprnt110_home_a.gif"); }
// --></script><a href="../" language="JavaScript" onmouseover="if(MSFPhover) document['MSFPnav6'].src=MSFPnav6h.src" onmouseout="if(MSFPhover) document['MSFPnav6'].src=MSFPnav6n.src"><img src="../_derived/home_cmp_blueprnt110_home.gif" width="100" height="20" border="0" alt="Home" align="middle" name="MSFPnav6"></a> <script language="JavaScript"><!--
if(MSFPhover) { MSFPnav7n=MSFPpreload("../_derived/up_cmp_blueprnt110_up.gif"); MSFPnav7h=MSFPpreload("../_derived/up_cmp_blueprnt110_up_a.gif"); }
// --></script><a href="default.asp" language="JavaScript" onmouseover="if(MSFPhover) document['MSFPnav7'].src=MSFPnav7h.src" onmouseout="if(MSFPhover) document['MSFPnav7'].src=MSFPnav7n.src"><img src="../_derived/up_cmp_blueprnt110_up.gif" width="100" height="20" border="0" alt="Up" align="middle" name="MSFPnav7"></a> <script language="JavaScript"><!--
if(MSFPhover) { MSFPnav8n=MSFPpreload("../_derived/next_cmp_blueprnt110_next.gif"); MSFPnav8h=MSFPpreload("../_derived/next_cmp_blueprnt110_next_a.gif"); }
// --></script><a href="dialog_units.htm" language="JavaScript" onmouseover="if(MSFPhover) document['MSFPnav8'].src=MSFPnav8h.src" onmouseout="if(MSFPhover) document['MSFPnav8'].src=MSFPnav8n.src"><img src="../_derived/next_cmp_blueprnt110_next.gif" width="100" height="20" border="0" alt="Next" align="middle" name="MSFPnav8"></a><!--webbot bot="Navigation" i-checksum="27765" endspan --></p>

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
