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
sDef = sDef & " 			 TB3101 "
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

'****************************************사업장 기본정보 가져오기***************************************************

sDef = ""
sDef = sDef & " Select "
sDef = sDef & " 			 Case When IsNull(C.Fac_Front_Name,'') ='' Then B.Com_Name "
sDef = sDef & "					 Else  C.Fac_Front_Name End													as Com_Name "
sDef = sDef & " 			,Case When IsNull(C.Fac_Boss_Name,'') = '' Then B.Boss_Name "
sDef = sDef & " 				 Else  C.Fac_Boss_Name End													as Boss_Name "
sDef = sDef & " 			,IsNull(C.Nhi_Code,'')															as Nhi_Code "
sDef = sDef & "				,IsNull(C.Np_Code,'')															as Np_Code "
sDef = sDef & "				,IsNull(C.Ei_Code,'')															as Ei_Code "
sDef = sDef & "				,Case When IsNull(C.Zip_Code,'') = '' Then C.Zip_Code  Else B.Zip_Code End		as Zip_Code "
sDef = sDef & "				,Case When IsNull(C.Address,'') = ''  Then C.Address   Else B.Address End		as Com_Addr "
sDef = sDef & "				,IsNull(B.Com_Tel,'')															as Com_Tel"
sDef = sDef & " From"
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

	Com_Name = Rs("Com_Name")
	Boss_Name = Rs("Boss_Name")
	Nhi_Code = Rs("Nhi_Code")
	Np_Code = Rs("Np_Code")
	Ei_Code = Rs("Ei_Code")
	Zip_Code = Rs("Zip_Code")
	Com_Addr = Rs("Com_Addr")
	Com_Tel = Rs("Com_Tel")
	Boss_Print = "신고인(사용자·대표자) : " & Boss_name
	
Set Rs = Nothing

'**********************************************************메인쿼리**************************************************************


Set Rs = Nothing 

sDef = ""
sDef = sDef & " Select "
sDef = sDef & " 			 Top 1 	 Com_Code		,Emp_No			,Group_No	 	,K_Name 		,Jumin_No		,Submit_Date "
sDef = sDef & "						,Case When IsNull(Np_Yn,'')='Y'  Then IsNull(Np_Month_Amt,0)  	 Else 0  End as  Np_Month_Amt "	
sDef = sDef & "						,Case When IsNull(Np_Yn,'')='Y'  Then IsNull(Np_Grade,'') 	 	 Else '' End as  Np_Grade"
sDef = sDef & "						,Case When IsNull(Np_Yn,'')='Y'  Then IsNull(Np_Get_No,'') 		 Else '' End as  Np_Get_No "
sDef = sDef & "						,Case When IsNull(Np_Yn,'')='Y'  Then IsNull(Np_Gdate,'') 		 Else '' End as  Np_GDate "
sDef = sDef & "						,Case When IsNull(Np_Yn,'')='Y'  Then IsNull(Np_Special_Code,'') Else '' End as  Np_Special_Code "
sDef = sDef & "						,Case When IsNull(Nhi_Yn,'')='Y' Then IsNull(Nhi_Care_Yn,'') 	 Else '' End as  Nhi_Care_Yn "
sDef = sDef & "						,Case When IsNull(Nhi_Yn,'')='Y' Then IsNull(Nhi_Month_Amt,0) 	 Else 0  End as  Nhi_Month_Amt "
sDef = sDef & "						,Case When IsNull(Nhi_Yn,'')='Y' Then IsNull(Nhi_Get_No,'') 	 Else '' End as  Nhi_Get_No "
sDef = sDef & "						,Case When IsNull(Nhi_Yn,'')='Y' Then IsNull(Nhi_Gdate,'') 		 Else '' End as  Nhi_GDate "
sDef = sDef & "						,Case When IsNull(Ei_Yn,'')='Y'  Then IsNull(Ei_Gdate,'') 		 Else '' End as  Ei_GDate "
sDef = sDef & "						,Case When IsNull(Ei_Yn,'')='Y'  Then IsNull(Ei_Get_Reason,'')   Else '' End as  Ei_Get_Reason "
sDef = sDef & "						,Case When IsNull(Ei_Yn,'')='Y'  Then IsNull(Ei_Date,'')	 	 Else '' End as  Ei_Date "
sDef = sDef & "						,Case When IsNull(Ei_Yn,'')='Y'  Then IsNull(Ei_School,'') 		 Else '' End as  Ei_School "
sDef = sDef & "						,Case When IsNull(Ei_Yn,'')='Y'  Then IsNull(Ei_Jik_Jong,'')  	 Else '' End as  Ei_Jik_Jong "
sDef = sDef & "						,Case When IsNull(Ei_Yn,'')='Y'  Then IsNull(Ei_Month_Amt,0)	 Else 0  End as  Ei_Month_Amt "
sDef = sDef & "						,Case When IsNull(Ei_Yn,'')='Y'  Then IsNull(Ei_Work_Time,'') 	 Else '' End as  Ei_Work_Time "
sDef = sDef & "						,Case When IsNull(Ei_Yn,'')='Y'  Then IsNull(Ei_Path,'') 		 Else '' End as  Ei_Path "
sDef = sDef & " From "
sDef = sDef & " 			TB3101 "
sDef = sDef & " Where "
sDef = sDef & "				Group_No = '"& Group_No &"'"
sDef = sDef & "			And Com_Code = '" & Com_Code & "'"
sDef = sDef & "			And Emp_No = '"& First_Emp_No &"'"
	
Set Rs = Dbcon.Execute(sDef) 

If Not (Rs.EOF and Rs.BOF) Then
	Emp_No		= Rs("Emp_No")
	K_Name		= Rs("K_Name")
	Jumin_No	= Rs("Jumin_No")
	Np_Month_Amt= Rs("Np_Month_Amt")
	Np_Grade	= Rs("Np_Grade")
	Np_Get_No	= Rs("Np_Get_No")
	Np_GDate	= Rs("Np_GDate")
	Np_Special_Code = Rs("Np_Special_Code")
	Nhi_Month_Amt = Rs("Nhi_Month_Amt")
	Nhi_Get_No	= Rs("Nhi_Get_No")
	Nhi_GDate	= Rs("Nhi_GDate")
	Ei_GDate	= Rs("Ei_GDate")
	Ei_Get_Reason = Rs("Ei_Get_Reason")
	Ei_Date		= Rs("Ei_Date")
	Ei_School	= Rs("Ei_School")
	Ei_Jik_Jong	= Rs("Ei_Jik_Jong")
	Ei_Month_Amt = Rs("Ei_Month_Amt")
	Ei_Work_Time = Rs("Ei_Work_Time")
	Ei_Path		 = Rs("Ei_Path")

End If 

Set Rs = Nothing

sDef = ""
sDef = sDef & " Select "
sDef = sDef & " 			IsNull(Count(*),0)"
sDef = sDef & " From "
sDef = sDef & "				TB3101  "
sDef = sDef & " Where "
sDef = sDef & " 			Com_Code = '" & Com_Code & "'"
sDef = sDef & " 		And Group_No = '"& Group_No &"'"
sDef = sDef & " 		And Emp_No <> '"& First_Emp_No &"'"

Set Rs = Dbcon.Execute(sDef) 

If Not (Rs.EOF and Rs.BOF) Then
	Count = 0 
Else 
	Count = Rs(0)
End If

Set Rs = Nothing 

sDef = ""
sDef = sDef & " Select "
sDef = sDef & " 			 		 Com_Code		,Emp_No			,Group_No	 	,K_Name 		,Jumin_No		,Submit_Date "
sDef = sDef & "						,Case When IsNull(Np_Yn,'')='Y'  Then IsNull(Np_Month_Amt,0)  	 Else 0  End as  Np_Month_Amt "	
sDef = sDef & "						,Case When IsNull(Np_Yn,'')='Y'  Then IsNull(Np_Grade,'') 	 	 Else '' End as  Np_Grade"
sDef = sDef & "						,Case When IsNull(Np_Yn,'')='Y'  Then IsNull(Np_Get_No,'') 		 Else '' End as  Np_Get_No "
sDef = sDef & "						,Case When IsNull(Np_Yn,'')='Y'  Then IsNull(Np_Gdate,'') 		 Else '' End as  Np_GDate "
sDef = sDef & "						,Case When IsNull(Np_Yn,'')='Y'  Then IsNull(Np_Special_Code,'') Else '' End as  Np_Special_Code "
sDef = sDef & "						,Case When IsNull(Nhi_Yn,'')='Y' Then IsNull(Nhi_Care_Yn,'') 	 Else '' End as  Nhi_Care_Yn "
sDef = sDef & "						,Case When IsNull(Nhi_Yn,'')='Y' Then IsNull(Nhi_Month_Amt,0) 	 Else 0  End as  Nhi_Month_Amt "
sDef = sDef & "						,Case When IsNull(Nhi_Yn,'')='Y' Then IsNull(Nhi_Get_No,'') 	 Else '' End as  Nhi_Get_No "
sDef = sDef & "						,Case When IsNull(Nhi_Yn,'')='Y' Then IsNull(Nhi_Gdate,'') 		 Else '' End as  Nhi_GDate "
sDef = sDef & "						,Case When IsNull(Ei_Yn,'')='Y'  Then IsNull(Ei_Gdate,'') 		 Else '' End as  Ei_GDate "
sDef = sDef & "						,Case When IsNull(Ei_Yn,'')='Y'  Then IsNull(Ei_Get_Reason,'')   Else '' End as  Ei_Get_Reason "
sDef = sDef & "						,Case When IsNull(Ei_Yn,'')='Y'  Then IsNull(Ei_Date,'')	 	 Else '' End as  Ei_Date "
sDef = sDef & "						,Case When IsNull(Ei_Yn,'')='Y'  Then IsNull(Ei_School,'') 		 Else '' End as  Ei_School "
sDef = sDef & "						,Case When IsNull(Ei_Yn,'')='Y'  Then IsNull(Ei_Jik_Jong,'')  	 Else '' End as  Ei_Jik_Jong "
sDef = sDef & "						,Case When IsNull(Ei_Yn,'')='Y'  Then IsNull(Ei_Month_Amt,0)	 Else 0  End as  Ei_Month_Amt "
sDef = sDef & "						,Case When IsNull(Ei_Yn,'')='Y'  Then IsNull(Ei_Work_Time,'') 	 Else '' End as  Ei_Work_Time "
sDef = sDef & "						,Case When IsNull(Ei_Yn,'')='Y'  Then IsNull(Ei_Path,'') 		 Else '' End as  Ei_Path "
sDef = sDef & " From "
sDef = sDef & " 			TB3101 "
sDef = sDef & " Where "
sDef = sDef & "				Group_No = '"& Group_No &"'"
sDef = sDef & "			And Com_Code = '" & Com_Code & "'"
sDef = sDef & "			And Emp_No <> '"& First_Emp_No &"'"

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
	<Boss_Print><%=Boss_Print%></Boss_Print>
	<Np_Code><%=Np_Code%></Np_Code>
	<Nhi_Code><%=Nhi_Code%></Nhi_Code>
	<Ei_Code><%=Ei_Code%></Ei_Code>
	<Zip_Code><%=Zip_Code%></Zip_Code>
	<Com_Addr><%=Com_Addr%></Com_Addr>
	<Com_Tel><%=Com_Tel%></Com_Tel>
	<Emp_No><%=Emp_No%></Emp_No>
	<K_Name><%=K_Name%></K_Name>
	<Jumin_No><%=Jumin_No%></Jumin_No>
	<Np_Amt><%=Np_Month_Amt%></Np_Amt>
	<Np_Grade><%=Np_Grade%></Np_Grade>
	<Np_GetNo><%=Np_Get_No%></Np_GetNo>
	<Np_GDate><%=Np_GDate%></Np_GDate>
	<Np_SCode><%=Np_Special_Code%></Np_SCode>
	<Nhi_Amt><%=Nhi_Month_Amt%></Nhi_Amt>
	<Nhi_GetNo><%=Nhi_Get_No%></Nhi_GetNo>
	<Nhi_GDate><%=Nhi_GDate%></Nhi_GDate>
	<Ei_GDate><%=Ei_GDate%></Ei_GDate>
	<Ei_Cause><%=Ei_Get_Reason%></Ei_Cause>
	<Ei_EnterDate><%=Ei_Date%></Ei_EnterDate>
	<Ei_School><%=Ei_School%></Ei_School>
	<Ei_JikJong><%=Ei_Jik_Jong%></Ei_JikJong>
	<Ei_Amt><%=Ei_Month_Amt%></Ei_Amt>
	<Ei_WorkTime><%=Ei_Work_Time%></Ei_WorkTime>
	<Ei_Path><%=Ei_Path%></Ei_Path>
	<Submit_Date><%=Submit_Date%></Submit_Date>
<% 
	i = 1
		While Not Rs.EOF
%>		
	<Emp_List>
		<Num><%=i+1%></Num>
		<Emp_No><%=Rs("Emp_No")%></Emp_No>
		<K_Name><%=Rs("K_Name")%></K_Name>
		<Jumin_No><%=Rs("Jumin_No")%></Jumin_No>
		<Np_Amt><%=Rs("Np_Month_Amt")%></Np_Amt>
		<Np_Grade><%=Rs("Np_Grade")%></Np_Grade>
		<Np_GetNo><%=Rs("Np_Get_No")%></Np_GetNo>
		<Np_GDate><%=Rs("Np_GDate")%></Np_GDate>
		<Np_SCode><%=Rs("Np_Special_Code")%></Np_SCode>
		<Nhi_Amt><%=Rs("Nhi_Month_Amt")%></Nhi_Amt>
		<Nhi_GetNo><%=Rs("Nhi_Get_No")%></Nhi_GetNo>
		<Nhi_GDate><%=Rs("Nhi_GDate")%></Nhi_GDate>
		<Ei_GDate><%=Rs("Ei_GDate")%></Ei_GDate>
		<Ei_Cause><%=Rs("Ei_Get_Reason")%></Ei_Cause>
		<Ei_EnterDate><%=Rs("Ei_Date")%></Ei_EnterDate>
		<Ei_School><%=Rs("Ei_School")%></Ei_School>
		<Ei_JikJong><%=Rs("Ei_Jik_Jong")%></Ei_JikJong>
		<Ei_Amt><%=Rs("Ei_Month_Amt")%></Ei_Amt>
		<Ei_WorkTime><%=Rs("Ei_Work_Time")%></Ei_WorkTime>
		<Ei_Path><%=Rs("Ei_Path")%></Ei_Path>
	</Emp_List>
<%
		i = i + 1
		Rs.MoveNext
	wEnd
	
	IF i < 5 Then
		For J = 1 to (5 - i) 
%>
	<Emp_List>
		<Num></Num>
		<Emp_No></Emp_No>
		<K_Name></K_Name>
		<Jumin_No></Jumin_No>
		<Np_Amt></Np_Amt>
		<Np_Grade></Np_Grade>
		<Np_GetNo></Np_GetNo>
		<Np_GDate></Np_GDate>
		<Np_SCode></Np_SCode>
		<Nhi_Amt></Nhi_Amt>
		<Nhi_GetNo></Nhi_GetNo>
		<Nhi_GDate></Nhi_GDate>
		<Ei_GDate></Ei_GDate>
		<Ei_Cause></Ei_Cause>
		<Ei_EnterDate></Ei_EnterDate>
		<Ei_School></Ei_School>
		<Ei_JikJong></Ei_JikJong>
		<Ei_Amt></Ei_Amt>
		<Ei_WorkTime></Ei_WorkTime>
		<Ei_Path></Ei_Path>
	</Emp_List>
			
<%
		Next
	End If

Set Rs = Nothing
%>
</root>
<%
Set Doc = Nothing
%><!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
