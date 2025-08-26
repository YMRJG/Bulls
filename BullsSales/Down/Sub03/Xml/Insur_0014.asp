<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%

'===================================================
' XML 객체 생성
'===================================================
Set Doc = Server.CreateObject("MSXML2.DomDocument")
Group_No = Request("Group_No")

'일단 첫번째 사번 가져오기

sDef = ""
sDef = sDef & " Select "
sDef = sDef & "				 Top 1 Emp_No ,Submit_Date"
sDef = sDef & " From "
sDef = sDef & " 			 TB3111 "
sDef = sDef & " Where "
sDef = sDef & "				Com_Code = '" & Com_Code & "'"
sDef = sDef & "			And Group_No = '"& Group_No &"'"
sDef = sDef & " Order By "
sDef = sDef & "				Emp_No "

Set Rs = Dbcon.Execute(sDef)

If Not (Rs.EOF or Rs.BOF) Then 
	First_Emp_No = Rs("Emp_No")
	Submit_Date = Rs("Submit_Date")
End If

Set Rs = Nothing 


'****************************************사업장 기본정보 가져오기***************************************************

sDef = ""
sDef = sDef & " Select "
sDef = sDef & " 			 Case When IsNull(C.Fac_Front_Name,'')='' Then B.Com_Name "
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
sDef = sDef & "			And A.Emp_No = '" & First_Emp_No & "'"

Set Rs = Dbcon.Execute(sDef)

	Boss_Name = " 신고인    " & Rs("Boss_Name")
	Com_Name = Rs("Com_Name")
	Nhi_Code = Rs("Nhi_Code")
	
Set Rs = Nothing

sDef = ""
sDef = sDef & " Select "
sDef = sDef & "				 Count(*) as Num "
sDef = sDef & " From "
sDef = sDef & "				TB3111 "
sDef = sDef & " Where "
sDef = sDef & " 			 Com_Code = '" & Com_Code & "'"
sDef = sDef & "			And	 Group_No = '"& Group_No &"'"

Set Rs = Dbcon.Execute(sDef)

Emp_Cnt = Rs("Num")

'**********************************************************메인쿼리**************************************************************

sDef = ""
sDef = sDef & " Select "
sDef = sDef & "				 Com_Code		,Emp_No			,Group_No		,Submit_Date		,Regi_No "
sDef = sDef & "				,K_Name			,Jumin_No		,Regi_Date		,Loss_Date			,Loss_Code "
sDef = sDef & "				,Paid_Insu_Amt	,This_All_Pay	,Prev_All_Pay	,This_Month_Count	,Prev_Month_Count "
sDef = sDef & "				,Bosu_Amt		,Calcu_Amt		,Minus_Amt		,Confirm_Amt		,Tel "
sDef = sDef & "	From "
sDef = sDef & "				TB3111 A"
sDef = sDef & " Where "
sDef = sDef & "				Com_Code = '"& Com_Code & "'"
sDef = sDef & "			And Group_No = '"& Group_No &"'"

Set Rs = Dbcon.Execute(sDef) 

Rs.Save Doc, 1 'adPersistXML
'===================================================
' 응답 속성 설정
'===================================================
Response.ContentType = "text/xml"

' 출력
'===================================================
Response.Write "<?xml version=""1.0"" encoding=""EUC-KR"" ?>" & vbcrlf
%>
<root>
		<Com_Name><%=Com_Name%></Com_Name>
		<Boss_Name><%=Boss_Name%></Boss_Name>
		<Nhi_Code><%=Nhi_Code%></Nhi_Code>
		<Submit_Date><%=Submit_Date%></Submit_Date>
<% 
		While Not Rs.EOF
%>		
	<Insur_Data>
		<Num> 	<%=i%>	</Num>
		<K_Name>	<%=Rs("K_Name")%>		</K_Name>
		<Jumin_No>	<%=Rs("Jumin_No")%>		</Jumin_No>
		<Nhi_Regi_No>	<%=Rs("Regi_No")%>	</Nhi_Regi_No>
		<Regi_Date>	<%=Rs("Regi_Date")%>	</Regi_Date>
		<Loss_Date>	<%=Rs("Loss_Date")%>	</Loss_Date>
		<Loss_Code>	<%=Rs("Loss_Code")%>		</Loss_Code>
		<Paid_Insu_Amt>	<%=Rs("Paid_Insu_Amt")%>	</Paid_Insu_Amt>
		<This_All_Pay>	<%=Rs("This_All_Pay")%>	</This_All_Pay>
		<Prev_All_Pay>	<%=Rs("Prev_All_Pay")%>	</Prev_All_Pay>
		<This_Month_Count>	<%=Rs("This_Month_Count")%>	</This_Month_Count>
		<Prev_Month_Count>	<%=Rs("Prev_Month_Count")%>	</Prev_Month_Count>
		<Bosu_Amt>	<%=Rs("Bosu_Amt")%>	</Bosu_Amt>
		<Calcu_Amt>	<%=Rs("Calcu_Amt")%>	</Calcu_Amt>
		<Minus_Amt>	<%=Rs("Minus_Amt")%>	</Minus_Amt>
		<Confirm_Amt>	<%=Rs("Confirm_Amt")%>	</Confirm_Amt>
	</Insur_Data>
<%
		i = i + 1
		Rs.MoveNext
	wEnd

	IF i < 6 Then
		For J = 1 to (6 - i) 
%>
		<Insur_Data>
			<Num> 			</Num>
			<K_Name>			</K_Name>
			<Jumin_No>			</Jumin_No>
			<Nhi_Regi_No>		</Nhi_Regi_No>
			<Regi_Date>			</Regi_Date>
			<Loss_Date>			</Loss_Date>
			<Loss_Code>			</Loss_Code>
			<Paid_Insu_Amt>		</Paid_Insu_Amt>
			<This_All_Pay>		</This_All_Pay>
			<Prev_All_Pay>		</Prev_All_Pay>
			<This_Month_Count>	</This_Month_Count>
			<Prev_Month_Count>	</Prev_Month_Count>
			<Bosu_Amt>			</Bosu_Amt>
			<Calcu_Amt>			</Calcu_Amt>
			<Minus_Amt>			</Minus_Amt>
			<Confirm_Amt>		</Confirm_Amt>
		</Insur_Data>
<%		Next
	End If
Set Rs = Nothing
%>
</root>
<%
Set Doc = Nothing
%><!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
