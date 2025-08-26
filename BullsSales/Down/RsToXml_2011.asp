<%

'Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly

Set Rs = DBCon.Execute(sDef)

Response.CharSet = "EUC-KR"

Response.ContentType = "text/xml"

Dim strVar

strVar = ""

strVar = strVar & "<?xml version=""1.0"" encoding=""EUC-KR"" ?>"

strVar = strVar & "<NewDataSet>"

Response.Write strVar

Dim i

i = 0

Do while not Rs.EOF

strVar = "<T1>"

for i = 0 to Rs.Fields.Count - 1

if IsNull(Rs.Fields(i).Value) then

         strVar = strVar & "<" & Rs.Fields(i).Name & " />"

else

         Select    Case Rs.Fields(i).Type

                      Case     adChar, adVarChar, adLongVarChar, adWChar, adVarWChar, adLongVarWChar

                                    Dim Value

                                    Value = Rs.Fields(i).Value

                                    'Value = Replace(Value,">","&gt;")

                                    'Value = Replace(Value,"<","&lt;")

                                    'Value = Replace(Value,"""","&quot;")

                                    'Value = Replace(Value,"'","&apos;")

                                    if           Left(Ucase(Rs.Fields(i).Name),5) <> "XXML_" then

                                                 Value = Replace(Value,"&","&amp;")

                                                 Value = Replace(Value,">","&gt;")

                                                 Value = Replace(Value,"<","&lt;")

                                                 Value = Replace(Value,"""","&quot;")

                                                 Value = Replace(Value,"'","&apos;")

                                    End If

                                    strVar = strVar & "<" & Rs.Fields(i).Name & ">" & Value & "</" & Rs.Fields(i).Name & ">"

                                    'Response.Write "<" & Rs.Fields(i).Name & "><![CDATA[" & Rs.Fields(i).Value & "]]></" & Rs.Fields(i).Name & ">"

                      Case else

                                    strVar = strVar & "<" & Rs.Fields(i).Name & ">" & Rs.Fields(i).Value & "</" & Rs.Fields(i).Name & ">"

                                    'strVar = strVar & "<" & Rs.Fields(i).Name & "><![CDATA[" & Rs.Fields(i).Value & "]]></" & Rs.Fields(i).Name & ">"

         End Select

end if

next

strVar = strVar & "</T1>"

Response.Write strVar

Response.Flush

Rs.MoveNext

Loop

strVar = "</NewDataSet>"

Response.Write strVar

Response.Flush

%>
