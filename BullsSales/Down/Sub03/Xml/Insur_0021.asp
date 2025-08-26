<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%

'===================================================
' XML 객체 생성
'===================================================
Set Doc = Server.CreateObject("MSXML2.DomDocument")

Group_No = Request("Group_No")
Submit_Date = Request("Submit_Date")

'****************************************사업장 기본정보 가져오기***************************************************

'일단 첫번째 사번 가져오기

sDef = ""
sDef = sDef & " Select "
sDef = sDef & "				 Top 1 Emp_No "
sDef = sDef & " From "
sDef = sDef & " 			 TB3110 "
sDef = sDef & " Where "
sDef = sDef & "				Com_Code = '" & Com_Code & "'"
sDef = sDef & "			And Group_No = '"& Group_No &"'"
sDef = sDef & " Order By "
sDef = sDef & "				Emp_No "

Set Rs = Dbcon.Execute(sDef)

If Not (Rs.EOF or Rs.BOF) Then 
	First_Emp_No = Rs("Emp_No")
End If

Set Rs = Nothing 

'****************************************사업장 기본정보 가져오기***************************************************

sDef = ""
sDef = sDef & " Select "
sDef = sDef & " 			 Case When IsNull(C.Fac_Front_Name,'') ='' Then B.Com_Name "
sDef = sDef & "					 Else  C.Fac_Front_Name End													as Com_Name "
sDef = sDef & " 			,Case When IsNull(C.Fac_Boss_Name,'') = '' Then B.Boss_Name "
sDef = sDef & " 				 Else  C.Fac_Boss_Name End													as Boss_Name "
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
	Np_Code = Rs("Np_Code")
	Ei_Code = Rs("Ei_Code")
	Zip_Code = Rs("Zip_Code")
	Com_Addr = Rs("Com_Addr")
	Com_Tel = Rs("Com_Tel")
	Boss_Print = "신고인(사용자·대표자) : " & Boss_name
	
Set Rs = Nothing
'************************************************회사 기본정보 가져오기 끝*******************************************************

sDef = ""
sDef = sDef & " Select "
sDef = sDef & " 		IsNull(Count(*),0) "
sDef = sDef & " From "
sDef = sDef & " 		TB3110 "
sDef = sDef & " Where "
sDef = sDef & " 		Com_Code = '" & Com_Code & "'"
sDef = sDef & " 	And Group_No = '"& Group_No &"'"

Set Rs = Dbcon.Execute(sDef)

	Emp_Count = Rs(0)

Set Rs = Nothing

sDef = ""
sDef = sDef & " Select "
sDef = sDef & " 		Case When Count(*) > 0 Then 'Y' Else 'N' End as NpYN"
sDef = sDef & " From "
sDef = sDef & " 		TB3110 "
sDef = sDef & " Where "
sDef = sDef & " 		Com_Code = '" & Com_Code & "'"
sDef = sDef & " 	and Group_No = '"& Group_No &"'"
sDef = sDef & " 	and Np_Loss_Code <> ''"

Set Rs = Dbcon.Execute(sDef)

	NpYN= Rs(0)

Set Rs = Nothing

sDef = ""
sDef = sDef & " Select "
sDef = sDef & " 		Case When Count(*) > 0 Then 'Y' Else 'N' End as EiYN"
sDef = sDef & " From "
sDef = sDef & " 		TB3110 "
sDef = sDef & " Where "
sDef = sDef & " 		Com_Code = '"& Com_Code &"'"
sDef = sDef & " 	and Group_No = '"& Group_No &"'"
sDef = sDef & " 	and Ei_Loss_Code <> '' or Ei_Loss_Reason <> ''"

Set Rs = Dbcon.Execute(sDef)

EiYN= Rs(0)

Set Rs = Nothing

sDef = ""
sDef = sDef & " Select "
sDef = sDef & " 		Submit_Date"
sDef = sDef & " From "
sDef = sDef & " 		" & Type_DB & "TB3110 "
sDef = sDef & " Where "	
sDef = sDef & " 		Com_Code = '" & Com_Code & "'"
sDef = sDef & " 	and Group_No = '"& Group_No &"'"

Set Rs = Dbcon.Execute(sDef)

Submit_Date= Rs(0)

Set Rs = Nothing

'**********************************************************메인쿼리**************************************************************

sDef = ""
sDef = sDef & " Select "
sDef = sDef & " 	  	 Com_Code "
sDef = sDef & " 	 	,Emp_No "
sDef = sDef & " 	 	,Group_No "
sDef = sDef & " 	 	,K_Name "
sDef = sDef & " 		,Jumin_No as Jumin_No "
sDef = sDef & " 	 	,Submit_Date "
sDef = sDef & " 	 	,Case When Np_Loss_Code <> '' Then Np_Ldate Else '' End										as 	Np_LDate"
sDef = sDef & " 	 	,Np_Loss_Code 																				as	Np_LossCode"
sDef = sDef & " 	 	,Case When (Ei_Loss_Reason <> '' or Ei_Loss_Code <> '') Then Ei_Address Else '' 		End	as 	Ei_Address"
sDef = sDef & "		 	,Case When (Ei_Loss_Reason <> '' or Ei_Loss_Code <> '') Then Ei_Tel Else '' 			End as 	Ei_Tel"
sDef = sDef & "		 	,Case When (Ei_Loss_Reason <> '' or Ei_Loss_Code <> '') Then Ei_LDate Else '' 			End	as 	Ei_LossDate "
sDef = sDef & " 	 	,Case When (Ei_Loss_Reason <> '' or Ei_Loss_Code <> '') Then Ei_Loss_Jik_Jong Else '' 	End as 	Ei_LossJikJong "
sDef = sDef & "		 	,Case When (Ei_Loss_Reason <> '' or Ei_Loss_Code <> '') Then Ei_Loss_Reason Else '' 	End as 	Ei_Loss_Reason"
sDef = sDef & " 	 	,Case When (Ei_Loss_Reason <> '' or Ei_Loss_Code <> '') Then Ei_Loss_Code Else '' 		End as 	Ei_Loss_Code"
sDef = sDef & " 	 	,Case When (Ei_Loss_Reason <> '' or Ei_Loss_Code <> '') Then Ei_Loss_Info Else '' 		End as 	Ei_LossInfo"
sDef = sDef & " 	 	,Case When (Ei_Loss_Reason <> '' or Ei_Loss_Code <> '') Then Ei_Daeche_Plan Else '' 	End as 	Ei_DaechePlan"

sDef = sDef & " From "
sDef = sDef & " 		TB3110 "
sDef = sDef & " Where "
sDef = sDef & "			Group_No = '"& Group_No &"'"
sDef = sDef & "		and Com_Code = '" & Com_Code & "'"

Set Rs = Dbcon.Execute(sDef) 

'Rs.Save Doc, 1 'adPersistXML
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
	<Np_Code><%=Np_Code%></Np_Code>
	<Ei_Code><%=Ei_Code%></Ei_Code>
	<Com_Addr><%=Com_Addr%></Com_Addr>
	<Com_Tel><%=Com_Tel%></Com_Tel>
	<Submit_Date><%=Submit_Date%></Submit_Date>
	<Boss_Print><%=Boss_Print%></Boss_Print>
<% 
	i = 1
		While Not Rs.EOF
%>		
	<Emp_List>
		<Num>			<%=i%>      				</Num>
		<Com_Code>		<%=Rs("Com_Code")%>      	</Com_Code>
		<Emp_No>		<%=Rs("Emp_No")%>        	</Emp_No>
		<Group_No>		<%=Rs("Group_No")%>      	</Group_No>
		<K_Name>		<%=Rs("K_Name")%>        	</K_Name>
		<Jumin_No>		<%=Rs("Jumin_No")%>			</Jumin_No>
		<Submit_Date>	<%=Rs("Submit_Date")%>   	</Submit_Date>
		<Np_LDate>		<%=Rs("Np_LDate")%>      	</Np_LDate>
		<Np_LossCode>	<%=Rs("Np_LossCode")%>   	</Np_LossCode>
		<Ei_Address>	<%=Rs("Ei_Address")%>    	</Ei_Address>
		<Ei_Tel>		<%=Rs("Ei_Tel")%>        	</Ei_Tel>
		<Ei_LossDate>	<%=Rs("Ei_LossDate")%>   	</Ei_LossDate>
		<Ei_LossJikJong><%=Rs("Ei_LossJikJong")%>	</Ei_LossJikJong>
		<Ei_Loss_Reason><%=Rs("Ei_Loss_Reason")%>	</Ei_Loss_Reason>
		<Ei_Loss_Code>	<%=Rs("Ei_Loss_Code")%>  	</Ei_Loss_Code>
		<Ei_LossInfo>	<%=Rs("Ei_LossInfo")%>   	</Ei_LossInfo>
		<Ei_DaechePlan>	<%=Rs("Ei_DaechePlan")%> 	</Ei_DaechePlan>
	</Emp_List>
<%
		i = i + 1
		Rs.MoveNext
	wEnd
	
	IF i < 7 Then
		For J = 1 to (8 - i) 
%>
	<Emp_List>
		<Num></Num>
		<Com_Code>			</Com_Code>
		<Emp_No>			</Emp_No>
		<Group_No>			</Group_No>
		<K_Name>			</K_Name>
		<Jumin_No>			</Jumin_No>
		<Submit_Date>		</Submit_Date>
		<Np_LDate>			</Np_LDate>
		<Np_LossCode>		</Np_LossCode>
		<Ei_Address>		</Ei_Address>
		<Ei_Tel>			</Ei_Tel>
		<Ei_LossDate>		</Ei_LossDate>
		<Ei_LossJikJong>	</Ei_LossJikJong>
		<Ei_Loss_Reason>	</Ei_Loss_Reason>
		<Ei_Loss_Code>		</Ei_Loss_Code>
		<Ei_LossInfo>		</Ei_LossInfo>
		<Ei_DaechePlan>		</Ei_DaechePlan>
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
