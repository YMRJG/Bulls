<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%

'===================================================
' XML 객체 생성
'===================================================
Set Doc = Server.CreateObject("MSXML2.DomDocument")

Submit_Date = MyRequest(Request("Submit_Date"),"x")
Emp_No = MyRequest(Request("Emp_No"),"x")
Group_No = MyRequest(Request("Group_No"),"x")

'****************************************사업장 기본정보 가져오기***************************************************

sDef = ""
sDef = sDef & " Select "
sDef = sDef & "				 A.Jumin_No1 + '-' + A.Jumin_No2 									as Jumin_No "
sDef = sDef & " 			,Case When IsNull(C.Fac_Front_Name,'')='' Then B.Com_Name "
sDef = sDef & " 			 	  Else C.Fac_Front_Name End 									as Com_Name"

sDef = sDef & " 			,Case When IsNull(C.Fac_Boss_Name,'') = '' Then B.Boss_Name "
sDef = sDef & " 				  Else  C.Fac_Boss_Name End										as Boss_Name "
sDef = sDef & " 			,C.Nhi_Code 														as Nhi_Code "
sDef = sDef & " From "
sDef = sDef & " 			TB1001 A "

sDef = sDef & " 			Left Outer Join ASP_Common.dbo.TB7001 B "
sDef = sDef & " 		On 	A.Com_Code = B.Com_Code "

sDef = sDef & " 			Left Outer Join  ASP_Common.dbo.TB7002 C "
sDef = sDef & " 		On 	A.Com_Code = C.Com_Code "
sDef = sDef & " 		And A.Fac_Code = C.Fac_Code "
sDef = sDef & " Where "
sDef = sDef & "				A.Com_Code = '" & Com_Code & "'"
sDef = sDef & "			And A.Emp_No = '" & Emp_No & "'"

Set Rs = Dbcon.Execute(sDef)
	Jumin_No = Rs("Jumin_No")
	Boss_Name = " 신고인     " & Rs("Boss_Name")
	Com_Name = Rs("Com_Name")
	Nhi_Code = Rs("Nhi_Code")
	
Set Rs = Nothing

'**********************************************************메인쿼리**************************************************************

sDef = ""
sDef = sDef & " Select	"
sDef = sDef & " 			 Com_Code "
sDef = sDef & " 			,K_Name "
sDef = sDef & " 			,Jumin_No"
sDef = sDef & " 			,Submit_Date "
sDef = sDef & " From "
sDef = sDef & " 			TB3120 "
sDef = sDef & " Where "
sDef = sDef & " 			Com_Code = '" & Com_Code & "'"
sDef = sDef & " 		And Emp_No = '" & Emp_No & "'"
sDef = sDef & " 		And Group_No = '" & Group_No & "'"
sDef = sDef & " 		And Print_Gubun = 'A005'"
		
Set Rs = Dbcon.Execute(sDef) 

If Not (Rs.EOF and Rs.BOF) Then
	K_Name = Rs("K_Name")
	Jumin_No = Rs("Jumin_No")
	Submit_Date = Rs("Submit_Date")
End If

Set Rs = Nothing
' 출력
'===================================================
Response.Write "<?xml version=""1.0"" encoding=""EUC-KR"" ?>" & vbcrlf
%>
<root>
	<Insur_Data>
		<Com_Name> 	<%=Com_Name%>	</Com_Name>
		<Boss_Name> 	<%=Boss_Name%>	</Boss_Name>
		<Nhi_Code>		<%=Nhi_Code%>	</Nhi_Code>
		<K_Name>		<%=K_Name%></K_Name>
		<Submit_Date>	<%=Submit_Date%>	</Submit_Date>
		<Jumin_No>		<%=Jumin_No%>		</Jumin_No>
	</Insur_Data>
</root>
<%
Set Doc = Nothing
%><!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
