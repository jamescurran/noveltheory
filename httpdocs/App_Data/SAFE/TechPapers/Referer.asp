<%
'	option explicit

if 0 then 
	Dim PathParts, Page
	PathParts = Split(Request.ServerVariables("PATH_INFO"), "/", -1, vbTextCompare)
	Page = Replace(PathParts(UBound(PathParts)) ,  ".asp", ".txt")

	dim fso
	Set fso = Server.CreateObject("Scripting.FileSystemObject")

	dim TxtLine, LocalFileName, TxtFile
	LocalFileName = Server.MapPath("/Logs/" & Page)
	
'	on error resume next
'	Set TxtFile = fso.OpenTextFile(LocalFileName, ForAppending, true, 0)
	Set TxtFile = fso.OpenTextFile(LocalFileName, 8, true, 0)

	Response.Write "<!-- File:" & LocalFileName & ",  Info:" & Now() & "|" & Request("HTTP_REFERER") & "-->" & vbCrlf
	
	TxtFile.WriteLine (Now() & "|" & Request("http_referer"))
	on error goto 0
	
	TxtFile = Null
	fso = null
end if	
%>