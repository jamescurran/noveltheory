<%@ LANGUAGE="VBSCRIPT" %>
<%
Function Report(code)
	Dim str
	str = Code & ": "
	if Len(Request("Option_" & code))= 0 then 
		str = str & "no"
	else
		str = str & "YES"
	end if
	str = str & chr(13) & chr(10)
	Report = str
End function

Function Text(code)
	Dim str
	str = Request(code)
	if Len(str)= 0 then 
		str = "(none)"
	end if
	str = Code & ": " &  str & chr(13) & chr(10)
	Text = str
End Function

			
	Dim Email
	Email = Request("Contact_Email")
	if len(Email) = 0 then 
		Email = 	"Unknown User(James@NJTheater.com)"
	end if

Set objMail = Server.CreateObject("CDONTS.NewMail")
objMail.To = "Endian@NovelTheory.com"              'set 'To' address
objMail.From =Email 										'set 'From' address
objMail.Subject = "Endian Survey"         'set the subject line
objMail.Body = Report("Fascinates") & Report("Search") & Report("Link") &_
				 Text("reasonmessage") &_
				 Text("Contact_FullName") & Text("Contact_Organization") &_
				 Text("Contact_Email")
				 
objMail.Send                               'and send the message
Set objMail = Nothing                      'then destroy the component

%>	
<html>

<head>
<meta name="GENERATOR" content="Microsoft FrontPage 4.0">
<meta name="ProgId" content="FrontPage.Editor.Document">
<title>Why</title>
<SCRIPT LANGUAGE="JavaScript">
function closeresults() 
{
	resultsWindow = window.close("why");
}
</SCRIPT>
</head>

<body bgcolor="#FFFF99">
<h1>Thank You !</h1>
<p>(You can close this window now)</p>
<form><input type=button value="Close" onClick="closeresults();"></form>
<p>&nbsp;</p>
</Body>
</html>