<%
'----------------------------------------------------------------------------------
' 역  할: text check 
'----------------------------------------------------------------------------------
Function GetCheckWord(Byval strCheckValue)
   if Not Isnull(strCheckValue) then
      strCheckValue = Replace(strCheckValue, "&lt;", "<")
      strCheckValue = Replace(strCheckValue, "&gt;", ">")
      strCheckValue = Replace(strCheckValue, "&quot;", "'")
      strCheckValue = Replace(strCheckValue, "&amp;", "&" )
      'strCheckValue = Replace(strCheckValue, vbCrLf, "<br>")
   end if

   GetCheckWord = strCheckValue
End Function

Function LetCheckWord(strCheckValue)
   if Not Isnull(strCheckValue) then
      strCheckValue = Replace(strCheckValue, "&" , "&amp;")
      strCheckValue = Replace(strCheckValue, "<", "&lt;")
      strCheckValue = Replace(strCheckValue, ">", "&gt;")
      strCheckValue = Replace(strCheckValue, "'", "&quot;")
   end if
 
   LetCheckWord = strCheckValue
End Function
Function GetCheckWord1Line(Byval strCheckValue)
   if Not Isnull(strCheckValue) then
      strCheckValue = Replace(strCheckValue, "&lt;", "<")
      strCheckValue = Replace(strCheckValue, "&gt;", ">")
      strCheckValue = Replace(strCheckValue, "&quot;", "'")
      strCheckValue = Replace(strCheckValue, "&amp;", "&" )
      strCheckValue = Replace(strCheckValue,vbcrlf,"<br style='mso-data-placement:same-cell;'>")
   end if

   GetCheckWord1Line = strCheckValue
End Function

%>

