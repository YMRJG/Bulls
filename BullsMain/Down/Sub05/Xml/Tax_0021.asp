<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%

'===================================================
' XML 객체 생성
'===================================================
Set Doc = Server.CreateObject("MSXML2.DomDocument")


Fac_Code = MyRequest(Request("Fac_Code"),"x")
Print_Date = MyRequest(Request("Print_Date"),"Date")
Tax_Sub = MyRequest(Request("Tax_Sub"),"x")
Print_Front_Date = MyRequest(Request("Print_Front_Date"),"Date")
Base_Yymm = MyRequest(Request("Base_Yymm"),"x")
Report_Lev = MyRequest(Request("Report_Lev"),"x")

sDef = ""
sDef = sDef & " Select "
sDef = sDef & "			 C.Tax_Name 		as Tax_Name "
sDef = sDef & "			,C.Tax_Code		as Tax_Code  "
sDef = sDef & "			,C.Tax_Account		as Tax_Account  "
sDef = sDef & " From "
sDef = sDef & "			asp_Common.dbo.TB7001 A "

sDef = sDef & "			Left Outer Join asp_Common.dbo.TB7002 B"
sDef = sDef & "		On 	A.Com_Code = B.Com_Code "

sDef = sDef & " 		Left Outer Join asp_Common.dbo.TB7037 C "
sDef = sDef & "		On B.Fac_Tax_Office = C.Tax_Code "
sDef = sDef & " Where "
sDef = sDef & "			A.Com_Code = '" & Com_Code & "'"
sDef = sDef & "		And B.Fac_Code = ( 	Select "
sDef = sDef & "									Top 1 D.Fac_Code "
sDef = sDef & "							From "
sDef = sDef & "									asp_Common.dbo.TB7002 D "
sDef = sDef & "							Where "
sDef = sDef & "									A.Com_Code = D.Com_Code "
sDef = sDef & "							Order by "
sDef = sDef & "									D.Fac_Code ) "	
	
Set Rs = Dbcon.Execute(sDef)
	
If Not (Rs.EOF and Rs.BOF) Then
	Tax_Name_Default = Rs("Tax_Name")
	Tax_Code_Default= Rs("Tax_Code")			
	Tax_Account_Default= Rs("Tax_Account")			
	
End If

Set Rs = Nothing
'*************************************************메인쿼리********************************************************

	sDef = ""
	sDef = sDef & " Select "
	sDef = sDef & " 		 A.Base_Yymm "	
	sDef = sDef & " 		,Convert(varchar(7),DateAdd(M,+1,IsNull(A.Jiguk_Yymm,'')+'-01'),120) 	as	Jiguk_Yymm	"
	'/******* 이자소득
	If Tax_Sub = "11" Then 
		sDef = sDef & " 		,IsNull(A.A50_AddKasan,0)		as Dedu "
		sDef = sDef & " 		,IsNull(A.A50_Spe_1,0) 			as Afdc"

	'/******* 배당소득
	ElseIf Tax_Sub = "12" Then	
		sDef = sDef & " 	 	,IsNull(A.A60_AddKasan,0)		as Dedu "
		sDef = sDef & " 		,IsNull(A.A60_Spe_1,0)  		as Afdc"
	
	'/******* 사업소득
	ElseIf Tax_Sub = "13" Then
		sDef = sDef & " 		,IsNull(A.A30_AddKasan,0)		as Dedu  "
		sDef = sDef & " 		,IsNull(A.A30_Spe_1,0) 			as Afdc " 
	
	'/******* 갑종근로소득
	ElseIf Tax_Sub = "14" Then
		sDef = sDef & " 		,IsNull(A.A10_AddKasan,0)		as Dedu  "
		sDef = sDef & " 		,IsNull(A.A10_Spe_1,0) 			as Afdc "
	
	'/******* 기타소득
	ElseIf Tax_Sub = "16" Then
		sDef = sDef & " 		,IsNull(A.A40_AddKasan,0)		as Dedu "
		sDef = sDef & " 		,0  							as Afdc"
	
	'/******* 퇴직소득
	ElseIf Tax_Sub = "21" Then	
		sDef = sDef & " 		,IsNull(A.A20_AddKasan,0)		as Dedu "
		sDef = sDef & " 		,0  							as Afdc"
	
	'/******* 법인원천
	ElseIf Tax_Sub = "31" Then	
		sDef = sDef & " 		,IsNull(A.A80_AddKasan,0) 		as Dedu "
		sDef = sDef & " 		,0 								as Afdc"
	
	'/******* 기타 에러방지
	Else 
		sDef = sDef & " 		,0					 			as Dedu "
		sDef = sDef & " 		,0 								as Afdc"
	End If
	
	sDef = sDef & "				,Case When IsNull(C.Fac_Front_Name,'') = '' or A.Fac_Code = 'ALL' Then B.Com_Name Else C.Fac_Front_Name End	as Com_Name "
	sDef = sDef & "				,Case When IsNull(C.Fac_Boss_Name,'') = ''	or A.Fac_Code = 'ALL' Then B.Boss_Name Else C.Fac_Boss_Name End 	as Boss_Name "
	sDef = sDef & "				,B.Com_Tel "
	sDef = sDef & "				,Case When IsNull(C.Fac_Regi_No,'') = '' or A.Fac_Code = 'ALL' Then B.Regi_No Else C.Fac_Regi_No End 	as Regi_No "
	sDef = sDef & "				,Case When IsNull(C.Address,'') = '' or A.Fac_Code = 'ALL' Then B.Address Else C.Address End 	as Com_Addr "
	sDef = sDef & "				,Case When A.Fac_Code = 'ALL' Then '"& Tax_Name_Default &"' Else D.Tax_Name End 					as Tax_Name  "
	' 세무서 코드 추가 
	sDef = sDef & "				,Case When A.Fac_Code = 'ALL' Then '"& Tax_Code_Default &"' Else D.Tax_Code End 					as Tax_Code  "	
	sDef = sDef & "				,Case When A.Fac_Code = 'ALL' Then '"& Tax_Account_Default &"' Else D.Tax_Account End 					as Tax_Account  "	
	
	'/***** 세목명 ******/
	sDef = sDef & " 		,E.Small_Name as Tax_Sub_Name"
	sDef = sDef & " From "
	sDef = sDef & " 		TB2141 A"
	
	sDef = sDef & "		Left Outer Join asp_Common.dbo.TB7001 B "
	sDef = sDef & "		On 	A.Com_Code = B.Com_Code "
	
	sDef = sDef & "		Left Outer Join asp_Common.dbo.TB7002 C"
	sDef = sDef & "		On 	B.Com_Code = C.Com_Code "
	sDef = sDef & "		And	A.Fac_Code = C.Fac_Code "

	sDef = sDef & " 	Left Outer Join asP_Common.dbo.TB7037 D "
	sDef = sDef & "		On  C.Fac_Tax_Office = D.Tax_Code "

	sDef = sDef & "		Left outer Join asp_Common.dbo.TB7030 E "
	sDef = sDef & "		On E.Com_Code = 'Pubc'			    "
	sDef = sDef & "		And E.Large_Code = 'Tax_Sub'			    "
	sDef = sDef & "		And E.Small_Code = '"&Tax_Sub& "' 		    "

	sDef = sDef & " Where	1=1				"			
	sDef = sDef & " 	And A.Com_Code = '"& Com_Code &"'"
	sDef = sDef & " 	And A.Print_Date = '"& Print_Date &"'"
	sDef = sDef & " 	And A.Fac_Code = '"& Fac_Code &"'"

	Set Rs = Dbcon.Execute(sDef)

	Response.Write "<?xml version=""1.0"" encoding=""EUC-KR"" ?>" & vbcrlf
	Response.Write "<root>" & vbcrlf

	While Not Rs.EOF 


		Jiguk_Yymm = Mid(Replace(Rs("Jiguk_Yymm"),"-",""),3,2) & Mid(Replace(Rs("Jiguk_Yymm"),"-",""),5,2)
		Base_Yymm = Rs("Base_Yymm")
		Base_Yymm1 = Mid(Replace(Rs("Base_Yymm"),"-",""),1,4) & "년 귀속"
		Base_Yymm2 = Mid(Replace(Rs("Base_Yymm"),"-",""),5,2) & "월"		
		
		Temp_Dedu  = Rs("Dedu")
		Temp_Afdc  = Rs("Afdc")
		Temp_Tot   = CDbl(Temp_Dedu) + CDbl(Temp_Afdc)	
		Tax_Sub_Name = Rs("Tax_Sub_Name")

		Com_Name = Trim(Rs("Com_Name"))
		Boss_Name = Trim(Rs("Boss_Name"))
		Com_Tel = Trim(Rs("Com_Tel"))
		Fac_Regi_No = Trim(Rs("Regi_No"))
		Fac_Addr = Trim(Rs("Com_Addr"))
		Tax_Name = Rs("Tax_Name")
		Tax_Code = Rs("Tax_Code")
		Tax_Account= Rs("Tax_Account")				

		Temp_Dedu = String(13-Len(Temp_Dedu),"-") & Temp_Dedu
		Temp_Afdc = String(13-Len(Temp_Afdc),"-") & Temp_Afdc 
		Temp_Tot  =  String(13-Len(Temp_Tot ),"-") & Temp_Tot
		Temp_Tax_Limit = Rs("Jiguk_Yymm") & "-10"
		'Base_Yymm = Left(Temp_Tax_Limit,7)

		'Response.Write "Temp_Tax_Limit :" & Temp_Tax_Limit 
		'Response.End 

		'/**************************************** 납부기한 ***************************************************/
		
		If WeekDay(Temp_Tax_Limit) > 1 and WeekDay(Temp_Tax_Limit) < 7 Then
				Temp_Tax_Limit = Mid(Temp_Tax_Limit,1,4) & Mid(Temp_Tax_Limit,6,2) & Mid(Temp_Tax_Limit,9,2)
		ElseIf WeekDay(Temp_Tax_Limit) = 7 Then
				Temp_Tax_Limit = DateAdd("d",2,Temp_Tax_Limit)
				Temp_Tax_Limit = Mid(Temp_Tax_Limit,1,4) & Mid(Temp_Tax_Limit,6,2) & Mid(Temp_Tax_Limit,9,2)
		ElseIf WeekDay(Temp_Tax_Limit) = 1 Then
				Temp_Tax_Limit = DateAdd("d",1,Temp_Tax_Limit)
				Temp_Tax_Limit = Mid(Temp_Tax_Limit,1,4) & Mid(Temp_Tax_Limit,6,2) & Mid(Temp_Tax_Limit,9,2)
		End If
		
		'/**************************************** 문자나누기 **************************************************/

		ReDim Dedu(14)	,Afdc(14)	,Tot(14)	,Tax_Limit(9)
		
		For i = 1 To 13
			Dedu(i) = Replace(Mid(Temp_Dedu,i,1),"-"," ")
		Next	
		
		For i = 1 To 13
			Afdc(i) = Replace(Mid(Temp_Afdc,i,1),"-","")
		Next	
		
		For i = 1 To 13
			Tot(i) = Replace(Mid(Temp_Tot,i,1),"-","")
		
		Next	
		
		For i = 1 To 8
			Tax_Limit(i) = Mid(Temp_Tax_Limit,i,1)
		Next 
		
		'/**************************************** 세목명 **************************************************/
		'납부일자 기입해서 넘어오는 경우는 기존 제출일자에서 변경
		
		If Print_Front_Date <> "" Then
			Print_Date = Print_Front_Date
		End If

		'===================================================
	 For i =1 To 3 
	
	If i = "1" Then
		Title_Gubun = "영 수 필 통 지 서"
		Rcpt_Gubun = "(징수기관용)"
		Page_Gubun = "(1면)"
	ElseIf i = "2" Then
		Title_Gubun = "납    부    서"
		Rcpt_Gubun = "(수납기관용)"
		Page_Gubun = "(2면)"
	Else
		Title_Gubun = "영  수  증  서"
		Rcpt_Gubun = "(납세자용)"
		Page_Gubun = "(3면)"
	End If	
	%>
	<Tax_Data>
		<Com_Name><%="<![CDATA[" & Com_Name & "]]>"%></Com_Name>
		<Fac_Regi_No><%=Fac_Regi_No%></Fac_Regi_No>
		<Boss_Name><%=Boss_Name%></Boss_Name>
		<Fac_Addr><%=Fac_Addr%></Fac_Addr>
		<Com_Tel><%=Com_Tel%></Com_Tel>
		<Com_Tel><%=Com_Tel%></Com_Tel>		
		<Title_Gubun><%=Title_Gubun%></Title_Gubun>
		<Rcpt_Gubun><%=Rcpt_Gubun%></Rcpt_Gubun>
		<Page_Gubun><%=Page_Gubun%></Page_Gubun>
		<Jiguk_Yymm><%=Jiguk_Yymm%></Jiguk_Yymm>
		<Base_Year><%=Left(Print_Date,4)%>	</Base_Year>
		<Base_Yymm1><%=Base_Yymm1%></Base_Yymm1>
		<Base_Yymm2><%=Base_Yymm2%></Base_Yymm2>
		<Print_Date><%=Print_Date%></Print_Date>		
		<Tax_Sub><%=Tax_Sub%></Tax_Sub>
		<Tax_Name><%=Tax_Name%>	</Tax_Name>
		<Tax_Code><%=Tax_Code%>	</Tax_Code>
		<Tax_Account><%=Tax_Account%>	</Tax_Account>
		<Tax_Sub_Name><%="<![CDATA[" & Tax_Sub_Name & "]]>"%>	</Tax_Sub_Name>
		<Dedu1><%=Dedu(1)%>   </Dedu1>     
		<Dedu2><%=Dedu(2)%>   </Dedu2>     
		<Dedu3><%=Dedu(3)%>   </Dedu3>     
		<Dedu4><%=Dedu(4)%>   </Dedu4>     
		<Dedu5><%=Dedu(5)%>   </Dedu5>     
		<Dedu6><%=Dedu(6)%>   </Dedu6>     
		<Dedu7><%=Dedu(7)%>   </Dedu7>     
		<Dedu8><%=Dedu(8)%>   </Dedu8>     
		<Dedu9><%=Dedu(9)%>   </Dedu9>     
		<Dedu10><%=Dedu(10)%> </Dedu10>      
		<Dedu11><%=Dedu(11)%> </Dedu11>      
		<Dedu12><%=Dedu(12)%> </Dedu12>      
		<Dedu13><%=Dedu(13)%> </Dedu13>      
		<Afdc1><%=Afdc(1)%>   </Afdc1>     
		<Afdc2><%=Afdc(2)%>   </Afdc2>     
		<Afdc3><%=Afdc(3)%>   </Afdc3>     
		<Afdc4><%=Afdc(4)%>   </Afdc4>     
		<Afdc5><%=Afdc(5)%>   </Afdc5>     
		<Afdc6><%=Afdc(6)%>   </Afdc6>     
		<Afdc7><%=Afdc(7)%>   </Afdc7>     
		<Afdc8><%=Afdc(8)%>   </Afdc8>     
		<Afdc9><%=Afdc(9)%>   </Afdc9>     
		<Afdc10><%=Afdc(10)%> </Afdc10>      
		<Afdc11><%=Afdc(11)%> </Afdc11>      
		<Afdc12><%=Afdc(12)%> </Afdc12>      
		<Afdc13><%=Afdc(13)%> </Afdc13>      
		<Tot1><%=Tot(1)%>   </Tot1>     
		<Tot2><%=Tot(2)%>   </Tot2>     
		<Tot3><%=Tot(3)%>   </Tot3>     
		<Tot4><%=Tot(4)%>   </Tot4>     
		<Tot5><%=Tot(5)%>   </Tot5>     
		<Tot6><%=Tot(6)%>   </Tot6>     
		<Tot7><%=Tot(7)%>   </Tot7>     
		<Tot8><%=Tot(8)%>   </Tot8>     
		<Tot9><%=Tot(9)%>   </Tot9>     
		<Tot10><%=Tot(10)%> </Tot10>      
		<Tot11><%=Tot(11)%> </Tot11>      
		<Tot12><%=Tot(12)%> </Tot12>      
		<Tot13><%=Tot(13)%> </Tot13>      
		<Tax_Limit1><%=Tax_Limit(1)%></Tax_Limit1>
		<Tax_Limit2><%=Tax_Limit(2)%></Tax_Limit2>
		<Tax_Limit3><%=Tax_Limit(3)%></Tax_Limit3>
		<Tax_Limit4><%=Tax_Limit(4)%></Tax_Limit4>
		<Tax_Limit5><%=Tax_Limit(5)%></Tax_Limit5>
		<Tax_Limit6><%=Tax_Limit(6)%></Tax_Limit6>
		<Tax_Limit7><%=Tax_Limit(7)%></Tax_Limit7>
		<Tax_Limit8><%=Tax_Limit(8)%></Tax_Limit8>			
	</Tax_Data>
	
	<% Next
	Rs.MoveNext 
wEnd

Set Rs = Nothing	
 %>
</root>
<!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
