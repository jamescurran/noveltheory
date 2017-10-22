<html>

<head>
<!-- #INCLUDE FILE="Referer.asp" -->

<meta name="GENERATOR" content="Microsoft FrontPage 6.0">

<title>Creating a Word Iterator</title>

<meta name="Microsoft Theme" content="blueprnt 011">
</head>

<body background="../_themes/blueprnt/blutextb.gif" bgcolor="#FFFFFF" text="#003399" link="#3366FF" vlink="#9900FF" alink="#000066"><!--mstheme--><font face="century gothic,arial,helvetica">
<div align="center"><center>

<!--mstheme--></font><table border="0" cellpadding="0" cellspacing="4" width="94%">
  <tr>
    <td valign="bottom" colspan="3"><!--mstheme--><font face="century gothic,arial,helvetica"><p align="center"><font size="6">Creating a Word Iterator</font></p>
    <p align="center"><font size="3">By James M. Curran</font></p>
    <p align="center"><font size="2">Originally published in <em>The C/C++ Users Journal</em>,
    Aug 1998<br>
    Copyright &copy; 1998, Miller Freeman, Inc.</font></p>
    <p align="center"><font size="2"><em>This is as it was originally proposed. The final
    editted version was slightly different</em></font><!--mstheme--></font></td>
  </tr>
  <tr>
    <td><!--mstheme--><font face="century gothic,arial,helvetica"><!--mstheme--></font></td>
    <td><!--mstheme--><font face="century gothic,arial,helvetica"><!--mstheme--></font></td>
    <td><!--mstheme--><font face="century gothic,arial,helvetica"><!--mstheme--></font></td>
  </tr>
  <tr>
    <td valign="top" width="50%"><!--mstheme--><font face="century gothic,arial,helvetica"><font SIZE="2">One of the interesting effects of the
    introduction of the Standard Template Library in the C++ Standard is that it makes us
    reconsider what are collections and what is being collected. For example, the common view
    of a string is that it is a collection of characters, and the Standard library includes an
    iterator to step through a string one character at a time. However, at a higher level,
    many applications would consider a string holding a sentence, to be a collection of words.
    What we need is an iterator to step through a string one word at a time. I designed
    WordIter for just that purpose.<p>The first step was to decide what kind of iterator
    I&#146;d want it to be. The standard defines several different types, based on their
    powers and limitations. The decision here didn&#146;t take very long. I saw that the vast
    majority of what I wanted to with the iterator could be done just be reading the string,
    and that trying to modify the string via the iterator would be more of a hassle then it
    was worth. So, I decided to disallow assignment (*Iter on the left side of equals). In the
    parlance of the Standard, this is called a &quot;Input Iterator&quot;.</p>
    <p>This then defines the list of member functions we must include to have a proper
    iterator, namely, operator* (on the right hand side), operator++, and operator==.
    <a href="WI_LISTING1.txt">(WordIter.h,
    listing 1</a>) operator-&gt; should also be on that list, except I could find no
    meaningful way of representing it. It would have to return the address within the
    container of the string representing the current word. However, no such string exists as
    the container itself is a single string. I could only return a copy of the current word,
    packaged as a string, but that is what operator* is for, and therefore, an function that
    would accept a copy, would be using operator* instead of operator-&gt;. I have not found a
    case that needed this missing function.</p>
    <p>We must also announce to the compiler that this is a Input Iterator. The Standard
    handles this through the iterator&lt;&gt; template, from which WordIter is derived. The
    main reason for this, is so if a library has several implementations of an algorithm, a
    generic one which uses Input Iterators and optimized one which needs Random Access
    Iterators for example, the compiler can choose the correct overload. Iterator&lt;&gt; also
    defines some typedefs used in the standard algorithms. </font></p>
    <font SIZE="2"><p>The implementation of the class is fairly straightforward. Pointers to
    constant chars point to the beginning and end of the current word. Since no resources are
    allocated, the default destructor and copy constructor will be sufficient. The heavy
    lifting is done by the private member function findword(), which steps through the string,
    setting the beginning and ending pointers. <a href="WI_Listing2.txt">(WordIter.cpp,
    Listing 2</a>). It is in this function that our concept of a &quot;word&quot; is defined.
    The findword() given here considers any series of non-whitespace character between
    whitespaces characters to be a word. This was functional for my purposes, but you may want
    to reconsider this is if you use WordIter in you work, as you considers punctuation as
    part of the word.</p>
    <p>Two of the member functions do require special note. Operator* returns a string which
    is a copy of the current word. It makes use a little known constructor of the string
    class, which takes a char* and a integer length to create a string exactly that size.</p>
    <p>Operator== requires extra thought, since we must consider what it means to have two
    WordIters equal. Must they point to the same spot in the same string, or can they be
    separate (but equal) strings? Actually, the answer to that question doesn&#146;t matter
    that much, since the question operator== is usually used to ask is &quot;Have we reached
    the end of the container?&quot; This mean it&#146;s first duty is the return true if one
    of it operands is the beyond-the-end iterator. Which mean we must first define one of
    those.</font><!--mstheme--></font></td>
    <td width="3%"><!--mstheme--><font face="century gothic,arial,helvetica"><!--mstheme--></font></td>
    <td valign="top" width="50%"><!--mstheme--><font face="century gothic,arial,helvetica"><font SIZE="2">Normally, the container provides such an
    iterator value, with it&#146;s end() member function. However, in this case, our container
    is a string, and while string does have a end() function, it returns a value of type
    char*. We need an object of type WordIter so that the beginning and ending iterator
    matched. So I had to define one of my own. <p>The convention used for occasions like this
    is to have the default constructor of an iterator equal a universal beyond-the-end value,
    so that any uninitialized iterator can be used for the purpose. Normally, this is done by
    call the ctor directly, creating an unnamed temporary (</font><font FACE="Courier New" SIZE="1">for_each(wi, WordIter(), PrintString);</font><font SIZE="1"> </font><font SIZE="2">) However, I also wanted to make sure that WordIter created from the pointer
    returned by string::end() would function correctly.</p>
    <p>I decided that, in general, a beyond-the-end iterator would &quot;point&quot; to a byte
    of zero (as would a string&#146;s beyond-the-end iterator), and for the generic one, I had
    it point to a particular static byte stored as a class private constant member. Then, in
    the actual operator function, I first check if the inital character of each word pointed
    to is the same. This would be true for both iterators which have reached the end, and for
    those that were equal by either of criteria given above. That quickly gets rid of most
    comparisons that will test false. Next, it does specific checks for the zero byte or if
    the two start pointers are the same. This implements the first choice above, chosen mainly
    because it would have a faster execution then the second option, which could be achieved
    by replacing the if()s with &quot;</font><font FACE="Courier New" SIZE="1">if (strcmp(s,
    rhs.s) ==0)&quot;</font></p>
    <font SIZE="2"><p>I also added a public static WordIter named EOS, which is equivalent to
    a beyond-to-end iterator, and can be used in it&#146;s place (</font><font FACE="Courier New" SIZE="1">while ( wi != WordIter::EOS)) </font><font SIZE="1">). </font><font SIZE="2">This prevents the need of constructing a new empty iterator each time a loop. Of
    course, this is needed only for the pedantic programmer, as the default constructor is
    trivial, but before I became a C programmer, I wrote in Assembler, where every byte is
    sacred. </p>
    <p>Despite this only implementing the most limited of the iterator types, it can still be
    used with a large number of the Standard Library algorithms, such as copy(), count(),
    find(), for_each() and transform(). In addition, I&#146;ve also found some standard
    functions, such as max_element() and min_element() which &quot;officially&quot; require a
    (more powerfully) Forward Iterator, but apparently do not actually use that extra power,
    and will work with an Input Iterator like WordIter. <a href="WI_LISTING3.TXT">(See
    WordIterTest.cpp, Listing 3)</a></p>
    <p>In cases where you really want to modify the structure of the sentence, it's best to
    use WordIter to copy the words into a more robust container. The Standard Library allows
    you to do this in one line using copy() and a back_inserter() as shown toward the end of
    Listing 3, so there is little need to enhance WordIter with the ability to alter the
    original string. (I have therefore left that &quot;as an exercise for the student&quot;).</p>
    <p>Note also that, like any Standard Library iterator, any change to the container into
    which an iterator points (in this case, the string holding the full sentence) invalidated
    the iterator, and any use of the iterator afterwards is undefined behavior. </p>
    <p>For those using MFC, conversion from using strings to CStrings is a trivial matter,
    most of which can be done with your text editor's &quot;replace all&quot; command. The
    only manual editing needed is in the &quot;create from string&quot; ctor.</font><!--mstheme--></font></td>
  </tr>
</table><!--mstheme--><font face="century gothic,arial,helvetica">
</center></div>

<p>
<!--webbot bot="Navigation" S-Type="arrows" S-Orientation="horizontal" S-Rendering="graphics" B-Include-Home="FALSE" B-Include-Up="TRUE" U-Page S-Target startspan --><script language="JavaScript"><!--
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
// --></script><a href="../Iterators/Iterator_N0.htm" language="JavaScript" onmouseover="if(MSFPhover) document['MSFPnav1'].src=MSFPnav1h.src" onmouseout="if(MSFPhover) document['MSFPnav1'].src=MSFPnav1n.src"><img src="../_derived/back_cmp_blueprnt010_back.gif" width="100" height="20" border="0" alt="Back" align="middle" name="MSFPnav1"></a> <script language="JavaScript"><!--
if(MSFPhover) { MSFPnav2n=MSFPpreload("../_derived/up_cmp_blueprnt010_up.gif"); MSFPnav2h=MSFPpreload("../_derived/up_cmp_blueprnt010_up_a.gif"); }
// --></script><a href="../Iterators/default.htm" language="JavaScript" onmouseover="if(MSFPhover) document['MSFPnav2'].src=MSFPnav2h.src" onmouseout="if(MSFPhover) document['MSFPnav2'].src=MSFPnav2n.src"><img src="../_derived/up_cmp_blueprnt010_up.gif" width="100" height="20" border="0" alt="Up" align="middle" name="MSFPnav2"></a><!--webbot bot="Navigation" i-checksum="5644" endspan --></p>

<p>Copyright &copy; 1998 <span title="james-dot-curran-at-gmail-dot-com" style="color:#2a9fd6">James M. Curran</span>. <br>
All rights reserved.<br>
Revised: <!--webbot bot="TimeStamp" s-type="EDITED" s-format="%B %d, %Y" startspan -->December 27, 2006<!--webbot bot="TimeStamp" i-checksum="39496" endspan -->.</p>
<script src="http://www.google-analytics.com/urchin.js" type="text/javascript">
</script>
<script type="text/javascript">
_uacct = "UA-1066116-2";
urchinTracker();
</script>

<!--mstheme--></font></body>
</html>
