<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%
'XML 객체 생성
Set Doc = Server.CreateObject("MSXML2.DomDocument")

'Base_Yymm = Mid(Request("Base_Yymm"),1,Len(Request("Base_Yymm"))-1)
Base_Yymm = Left(Request("Base_Yymm"),7)

Emp_No = Request("Emp_No")
If Request("Rcpt_Gubun") = "A001" Then
	Rcpt_Gubun = "( 발행자 보고용 )" 
ElseIf Request("Rcpt_Gubun") = "A002" Then
	Rcpt_Gubun = "( 소득자 보관용 )"
ElseIf Request("Rcpt_Gubun") = "A003" Then
	Rcpt_Gubun = "( 발행자 보관용 )"
End If

Print_Date = Request("Print_Date")
Print_Date = Left(Print_Date,4) & " 년    " & Mid(Print_Date,6,2) & " 월    " & Right(Print_Date,2) & " 일 "



'징수의무자 정보 가지고 오는방식 변경 
'2008-07-17 권철규 
'해당사원의 사업장정보에 징수의무자 정보가 있는지 먼저 파악하고 
'없으면 회원사 정보의 징수의무자 정보를 찍어준다.
'법인(주민)번호는 기존 법인번호에서 대표자 주민등록번호로 변경
sDef = ""
sDef = sDef & " Select"
'sDef = sDef & "     A.Bubin_Num,"
sDef = sDef & "			 Case When IsNull(C.Fac_Boss_Jumin,'') = '' Then IsNull(A.Boss_Jumin,'') Else IsNull(C.Fac_Boss_Jumin,'') End 			as Bubin_Num, "
sDef = sDef & "     Case When C.Fac_Regi_No='' Then A.Regi_No Else C.Fac_Regi_No End  as Regi_No,"
sDef = sDef & "			C.Address,"
sDef = sDef & "     Case When C.Fac_Front_Name ='' Then A.Com_Name Else C.Fac_Front_Name End as Com_Name,"
'sDef = sDef & "     A.Boss_Name,"
sDef = sDef & "	    Case When IsNull(C.Fac_Boss_Name,'') = '' Then IsNull(A.Boss_Name,'') Else IsNull(C.Fac_Boss_Name,'') End 			as Boss_Name ,"
sDef = sDef & "		B.Enter_Date"
sDef = sDef & " From "
sDef = sDef & "         ASP_Common.dbo.TB7001 A"
sDef = sDef & "		Left Outer Join "
sDef = sDef & "			TB1001 B"
sDef = sDef & "		On A.Com_code = B.Com_Code"
sDef = sDef & "		Left Outer Join "
sDef = sDef & "			ASP_Common.dbo.TB7002 C"
sDef = sDef & "		On A.Com_Code = C.Com_code"
sDef = sDef & "		and B.Fac_Code = C.Fac_Code"
	
sDef = sDef & " Where"
sDef = sDef & "     A.Com_Code = '" & Com_Code & "'"
sDef = sDef & "    	and B.Emp_No = '" & Emp_No & "'"


Set Rs = Dbcon.execute(sDef)

If Not Rs.BOF And Not Rs.EOF Then
	Regi_No = Rs("Regi_No")
	Com_Name = Rs("Com_Name")
	Boss_Name = Rs("Boss_Name")
	Bubin_Num = Rs("Bubin_Num")
	Address = Rs("Address")
	Enter_Date = Rs("Enter_Date")
Else
	Regi_No = ""
	Com_Name = ""
	Boss_Name = ""
	Bubin_Num = ""
	Fac_Addr = ""
	EnterDate = ""
End If

'실퇴사일 경우 명퇴수당이 있는지 확인
sDef = ""
sDef = sDef & "	Select "
sDef = sDef & "			A.Cur_Honr_Gpay"
sDef = sDef & "	From "
sDef = sDef & "			TB5001 A"
sDef = sDef & "			Left Outer Join"
sDef = sDef & "			TB1001 B"
sDef = sDef & "		On  A.Com_Code = B.Com_Code"
sDef = sDef & "		and A.Emp_No = B.Emp_No"
sDef = sDef & "	Where "
sDef = sDef & "			A.Com_Code = '"& Com_Code &"'"
sDef = sDef & "		and A.Emp_No = '"& Emp_No &"'"
sDef = sDef & "		and A.Retire_Date = IsNull(B.Retire_Date,'')"
sDef = sDef & "		and A.Base_Yymm = '"& Base_Yymm &"'"

Set Rs1 = Dbcon.Execute(sDef)

If Not Rs1.BOF or Not Rs1.EOF Then
	Cur_Honr_Gpay = Rs1(0)
Else
	Cur_Honr_Gpay = 0
End If

Set Rs1 = Nothing

'******************************************************************************************************************

sDef = ""
sDef = sDef & " Select "
sDef = sDef & " 		B.K_Name, "
sDef = sDef & " 		B.Jumin_No1 + '-' + B.Jumin_No2 as Jumin_No,"
sDef = sDef & " 		B.Address,"
sDef = sDef & " 		A.Cur_Month,"
sDef = sDef & " 		A.Pay_Total,"
sDef = sDef & " 		A.Cur_Honr_Gpay "
sDef = sDef & "			+IsNull(Ad_Notice_Allow,0)	as	Cur_Honr_Gpay	,"			
sDef = sDef & " 		A.Cur_Gpay, "
sDef = sDef & " 		A.Retire_Insur,"
sDef = sDef & " 		A.Gpay,"
sDef = sDef & " 		A.Retire_Earn,"
sDef = sDef & " 		A.Tax_Stan,"
sDef = sDef & " 		A.Tax_Stan_Avg,"
sDef = sDef & " 		A.Tax_Year_Avg,"
sDef = sDef & " 		A.Calcu_Tax,"
sDef = sDef & " 		A.Tax_Dedu,"
sDef = sDef & " 		A.Deci_Income,"
sDef = sDef & " 		A.Deci_Jumin,"
sDef = sDef & " 		A.Deci_Tax,"
sDef = sDef & " 		A.Actual_Amt,"
sDef = sDef & " 		A.Prev_Month,"
sDef = sDef & " 		A.Total_Year,"
sDef = sDef & " 		A.Paid_Afdc,"
sDef = sDef & " 		A.Bal_Income,"
sDef = sDef & " 		A.Bal_Jumin,"
sDef = sDef & " 		A.Bal_Afdc,"
sDef = sDef & " 		A.Enter_Date, "
sDef = sDef & " 		A.Retire_Date, "
sDef = sDef & " 		A.End_Date, "
sDef = sDef & " 		A.Old_Com_Name_1, "
sDef = sDef & " 		A.Old_Regi_Num_1, "
sDef = sDef & " 		A.Old_Gpay_1, "
sDef = sDef & " 		A.Old_Honr_Gpay_1, "
sDef = sDef & " 		A.Old_Com_Name_2, "
sDef = sDef & " 		A.Old_Regi_Num_2, "
sDef = sDef & " 		A.Old_Gpay_2, "
sDef = sDef & " 		A.Old_Honr_Gpay_2, "
sDef = sDef & " 		A.Paid_Income, "
sDef = sDef & " 		A.Paid_Jumin, "
sDef = sDef & " 		A.Old_Enter_Date_1,"
sDef = sDef & " 		A.Old_Retire_Date_1,"
sDef = sDef & " 		A.Old_Enter_Date_2,"
sDef = sDef & " 		A.Old_Retire_Date_2"
sDef = sDef & "			,Enter_Date_LE"			'법정외 입사일자				ExLaw_Enter_Date"
sDef = sDef & "			,Retire_Date_LE"		'법정외 퇴사일자				ExLaw_Retire_Date"
sDef = sDef & "			,Work_Month_LE"			'법정외 근속월수				ExLaw_Work_Month"
sDef = sDef & "			,Work_Year_LE"			'법정외 근속년수				ExLaw_Work_Year"
sDef = sDef & "			,Retire_Earn_LE"		'법정외 소득공제				ExLaw_Retire_Earn"
sDef = sDef & "			,Tax_Stan_LE"			'법정외 과세표준				ExLaw_Tax_Stan"
sDef = sDef & "			,Tax_Stan_Avg_LE"		'법정외 연평균과표				ExLaw_Tax_Stan_Avg"
sDef = sDef & "			,Tax_Year_Avg_LE"		'법정외 산출세액				ExLaw_Tax_Year_Amt"
sDef = sDef & "			,Calcu_Tax_LE"			'법정외 연평균 산출세액			ExLaw_Calcu_Tax"
sDef = sDef & "			,Tax_Dedu_LE"			'법정외 세액공제				ExLaw_Tax_Dedu"
sDef = sDef & "			,Deci_Tax_LE"			'법정외 결정세액				ExLaw_Deci_Income"
sDef = sDef & "			,IsNull(Ad_Notice_Allow,0)	as	Ad_Notice_Allow"			
sDef = sDef & "  From "
sDef = sDef & " 		TB5001 A "
sDef = sDef & " 		Left Outer Join TB1001 B "
sDef = sDef & " 	On  A.Com_Code=B.Com_Code "
sDef = sDef & " 	and A.Emp_No=B.Emp_No "
sDef = sDef & "			Left Outer Join	ASP_Common.dbo.TB7002 C "
sDef = sDef & " 	On  A.Com_Code=C.Com_Code "
sDef = sDef & "		and B.Fac_Code = C.Fac_Code"
sDef = sDef & " Where  "
sDef = sDef & " 		A.Com_Code = '" & Com_Code & "' "
sDef = sDef & "		and A.Emp_No = '" & Emp_No & "' "
sDef = sDef & "		and A.Base_Yymm = '" & Base_Yymm & "' "
	

'******************************************************************************************************************

Set Rs = Dbcon.Execute(sDef)

Rs.Save Doc, 1 'adPersistXML
'===================================================
' 응답 속성 설정
'===================================================
Response.ContentType = "text/xml"

'===================================================
' 출력
'===================================================
Response.Write "<?xml version=""1.0"" encoding=""EUC-KR"" ?>" & vbcrlf

'===================================================
' 응답을 위한 DOMDoc으로부터 XML 전송
'===================================================
'Response.Write Doc.xml
'response.write sdef
'response.end

If (Rs.EOF and Rs.BOF) Then
	K_Name = ""
	Jumin_No = ""
	Address = ""
	Retire_Date = ""
	End_Date = ""
	Old_Com_Name_1 = ""
	Old_Com_Name_2 = ""
	Old_Regi_Num_1 = ""
	Old_Regi_Num_2 = ""
	Cur_Gpay = ""
	Old_Gpay_1 = ""
	Old_Gpay_2 = ""
	Gpay_Sum = ""
	Cur_Honr_Gpay = ""
	Old_Honr_Gpay_1 = ""
	Old_Honr_Gpay_2 = ""
	Honr_Gpay_Sum = ""
	Temp_Gpay = ""
	Retire_Insur = ""	
	Old_Sum1 = ""
	Old_Sum2 = ""
	Total_Sum = ""
	ReturnDate = ""
	Cur_Month = ""
	Old_Enter_Date_1 = ""
	Old_Retire_Date_1 = ""
	Old_Enter_Date_2 = ""
	Old_Retire_Date_2 = ""
	Old_Enter_Date = ""
	Old_Retire_Date = ""
	Prev_Month = ""
	Total_Year = ""
	GPay = ""
	Retire_Earn = ""
	Tax_Stan = ""
	Tax_Stan_Avg = ""
	Tax_Year_Avg = ""
	Calcu_Tax = ""
	Tax_Dedu = ""
	Deci_Tax = ""
	Deci_Income = ""
	Deci_Jumin = ""
	Deci_Sum = ""
	Paid_Income = ""
	Paid_Jumin = ""
	Paid_Afdc = ""
	Paid_Sum = ""
	Bal_Income = ""
	Bal_Jumin = ""
	Bal_Afdc = ""
	Bal_Sum = ""
	Enter_Date_LE = ""
	Retire_Date_LE = ""
	Work_Month_LE = ""
	Work_Year_LE = ""
	Retire_Earn_LE = ""
	Tax_Stan_LE = ""
	Tax_Stan_Avg_LE = ""
	Tax_Year_Avg_LE = ""
	Calcu_Tax_LE = ""
	Tax_Dedu_LE = ""
	Deci_Tax_LE = ""
	Ad_Notice_Allow = 0 
Else
	K_Name = Rs("K_Name")
	Jumin_No = Rs("Jumin_No")
	Address = Rs("Address")
	Retire_Date = Rs("Retire_Date")
	End_Date = Rs("End_Date")
	Old_Com_Name_1 = Rs("Old_Com_Name_1")
	Old_Com_Name_2 = Rs("Old_Com_Name_2")
	Old_Regi_Num_1 = Rs("Old_Regi_Num_1")
	Old_Regi_Num_2 = Rs("Old_Regi_Num_2")
	Cur_Gpay = Rs("Cur_Gpay") 
	Temp_Gpay = Rs("Cur_Gpay") 
	Retire_Insur = Rs("Retire_Insur")
	Old_Gpay_1 = Rs("Old_Gpay_1")
	Old_Gpay_2 = Rs("Old_Gpay_2")
	Cur_Honr_Gpay = Rs("Cur_Honr_Gpay")
	Old_Honr_Gpay_1 = Rs("Old_Honr_Gpay_1")
	Old_Honr_Gpay_2 = Rs("Old_Honr_Gpay_2")
	Cur_Month = Rs("Cur_Month")
	
	Old_Enter_Date_1 = Rs("Old_Enter_Date_1")
	Old_Retire_Date_1 = Rs("Old_Retire_Date_1")
	Old_Enter_Date_2 = Rs("Old_Enter_Date_2")
	Old_Retire_Date_2 = Rs("Old_Retire_Date_2")
	Ad_Notice_Allow = Rs("Ad_Notice_Allow")

	If Old_Enter_Date_1 <> "" And Old_Enter_Date_2 <> "" Then
	
		If Old_Enter_Date_1 > Old_Enter_Date_2 Then
			Old_Enter_Date = Old_Enter_Date_2
		Else
			Old_Enter_Date = Old_Enter_Date_1
		End If
	ElseIf Old_Enter_Date_1 = "" Then
		Old_Enter_Date = Old_Enter_Date_2
	Else
		Old_Enter_Date = Old_Enter_Date_1
	End If
	
	If Old_Retire_Date_1 <> "" And Old_Retire_Date_2 <> "" Then
		If Old_Retire_Date_1 > Old_Retire_Date_2 Then
			Old_Retire_Date = Old_Retire_Date_1
		Else
			Old_Retire_Date = Old_Retire_Date_2
		End If
	ElseIf Old_Retire_Date_1 = "" Then
		Old_Retire_Date = Old_Retire_Date_2
	Else
		Old_Retire_Date = Old_Retire_Date_1
	End If
		
	Prev_Month = Rs("Prev_Month")
	Total_Year = Rs("Total_Year")
	Deci_Income = Rs("Deci_Income")
	Deci_Jumin = Rs("Deci_Jumin")
	Paid_Income = Rs("Paid_Income")
	Paid_Jumin = Rs("Paid_Jumin")
	Paid_Afdc = Rs("Paid_Afdc")
	Bal_Income = Rs("Bal_Income")
	Bal_Jumin = Rs("Bal_Jumin")
	Bal_Afdc = Rs("Bal_Afdc")
	
	GPay = Rs("GPay")
	Retire_Earn = Rs("Retire_Earn")
	Tax_Stan = Rs("Tax_Stan")
	Tax_Stan_Avg = Rs("Tax_Stan_Avg")
	Tax_Year_Avg = Rs("Tax_Year_Avg")
	Calcu_Tax = Rs("Calcu_Tax")
	Tax_Dedu = Rs("Tax_Dedu")
	Deci_Tax = Rs("Deci_Tax")
	Deci_Income = Rs("Deci_Income")
	Deci_Jumin = Rs("Deci_Jumin")
	
	Enter_Date_LE = Rs("Enter_Date_LE")
	Retire_Date_LE = Rs("Retire_Date_LE")
	Work_Month_LE = Rs("Work_Month_LE")
	Work_Year_LE = Rs("Work_Year_LE")
	Retire_Earn_LE = Rs("Retire_Earn_LE")
	Tax_Stan_LE = Rs("Tax_Stan_LE")
	Tax_Stan_Avg_LE = Rs("Tax_Stan_Avg_LE")
	Tax_Year_Avg_LE = Rs("Tax_Year_Avg_LE")
	Calcu_Tax_LE = Rs("Calcu_Tax_LE")
	Tax_Dedu_LE = Rs("Tax_Dedu_LE")
	Deci_Tax_LE = Rs("Deci_Tax_LE")

'	Cur_Gpay = CDbl(Cur_Gpay) - CDbl(Cur_Honr_Gpay) - CDbl(Retire_Insur)
	Cur_Gpay = CDbl(Cur_Gpay) - CDbl(Cur_Honr_Gpay)
	Retire_Insur_Sum = CDbl(Retire_Insur)
	Gpay_Sum = CDbl(Cur_Gpay) + CDbl(Old_Gpay_1) + CDbl(Old_Gpay_2)
	Honr_Gpay_Sum =  CDbl(Cur_Honr_Gpay) + CDbl(Old_Honr_Gpay_1) + CDbl(Old_Honr_Gpay_2)
	Total_Sum = CDbl(Gpay_Sum) + CDbl(Honr_Gpay_Sum)
'	Total_Sum = CDbl(Gpay_Sum) + CDbl(Honr_Gpay_Sum) + CDbl(Retire_Insur_Sum )
	Temp_Gpay = CDbl(Temp_Gpay)						
	Old_Sum1 = CDbl(Old_Gpay_1) + CDbl(Old_Honr_Gpay_1)
	Old_Sum2 = CDbl(Old_Gpay_2) + CDbl(Old_Honr_Gpay_2)
	Deci_Sum = CDbl(Deci_Income) + CDbl(Deci_Jumin)
	Paid_Sum = CDbl(Paid_Income) + CDbl(Paid_Jumin) + CDbl(Paid_Afdc)
	Bal_Sum = CDbl(Bal_Income) + CDbl(Bal_Jumin) + CDbl(Bal_Afdc)
	GPay_Tot = CDbl(GPay) + CDbl(Cur_Honr_Gpay)
	Retire_Earn_Tot = CDbl(Retire_Earn) + CDbl(Retire_Earn_LE)
	Tax_Stan_Tot = CDbl(Tax_Stan) + CDbl(Tax_Stan_LE)
	Tax_Stan_Avg_Tot = CDbl(Tax_Stan_Avg) + CDbl(Tax_Stan_Avg_LE)
	Tax_Year_Avg_Tot = CDbl(Tax_Year_Avg) + CDbl(Tax_Year_Avg_LE)
	Calcu_Tax_Tot = CDbl(Calcu_Tax) + CDbl(Calcu_Tax_LE)
	Tax_Dedu_Tot = CDbl(Tax_Dedu) + CDbl(Tax_Dedu_LE)
	'Deci_Tax_Tot = CDbl(Deci_Tax) + CDbl(Deci_Tax_LE)
	
	If Left(Retire_Date,4) = Left(Enter_Date,4) Then
		ReturnDate = Left(Enter_Date,4) & "년 " & Mid(Enter_Date,6,2) & "월 " & Right(Enter_Date,2) & "일     " & "부터     " & Left(Retire_Date,4) & "년 " & Mid(Retire_Date,6,2) & "월 " & Right(Retire_Date,2) & "일" & "     까지"
	Else
		If Retire_Date <> End_Date Then
			ReturnDate = Left(End_Date,4) & "년 01월 01일     " & "부터     " & Left(End_Date,4) & "년 " & Mid(End_Date,6,2) & "월 " & Right(End_Date,2) & "일" & "     까지"
		Else
			ReturnDate = Left(Retire_Date,4) & "년 01월 01일     " & "부터     " & Left(Retire_Date,4) & "년 " & Mid(Retire_Date,6,2) & "월 " & Right(Retire_Date,2) & "일" & "     까지"
		End If
	End If
	Enter_Date = Rs("Enter_Date")
	Retire_Date = Rs("Retire_Date")


End If

Set Rs = Nothing
%>

<root>
	<퇴직소득원천징수영수증>
		<문서형태><%=Rcpt_Gubun%></문서형태>
		<사업자등록번호><%=Regi_No%></사업자등록번호>
		<법인명><%=Com_Name%></법인명>
		<대표자><%=Boss_Name%></대표자>
		<법인등록번호><%=Bubin_Num%></법인등록번호>
		<소재지><%=Fac_Addr%></소재지>
		<소득자성명><%=K_Name%></소득자성명>
		<소득자주민번호><%=Jumin_No%></소득자주민번호>
		<소득자주소><%=Address%></소득자주소>
		<귀속년도><%=ReturnDate%></귀속년도>
		<지급처명101><%=Com_Name%></지급처명101>
		<지급처명102><%=Old_Com_Name_1%></지급처명102>
		<지급처명103><%=Old_Com_Name_2%></지급처명103>
		<사업자등록번호101><%=Regi_No%></사업자등록번호101>
		<사업자등록번호102><%=Old_Regi_Num_1%></사업자등록번호102>
		<사업자등록번호103><%=Old_Regi_Num_2%></사업자등록번호103>
		<퇴직급여101><%=Cur_Gpay%></퇴직급여101>
		<퇴직급여102><%=Old_Gpay_1%></퇴직급여102>
		<퇴직급여103><%=Old_Gpay_2%></퇴직급여103>
		<퇴직급여합계><%=Gpay_Sum%></퇴직급여합계>
		<명예퇴직수당101><%=Cur_Honr_Gpay%></명예퇴직수당101>
		<명예퇴직수당102><%=Old_Honr_Gpay_1%></명예퇴직수당102>
		<명예퇴직수당103><%=Old_Honr_Gpay_2%></명예퇴직수당103>
		<명예퇴직수당합계><%=Honr_Gpay_Sum%></명예퇴직수당합계>
		<퇴직보험금><%=Retire_Insur%></퇴직보험금>
		<퇴직보헙금합계><%=Retire_Insur_Sum %></퇴직보헙금합계>
		<계101><%=Temp_Gpay%></계101>
		<계102><%=Old_Sum1%></계102>
		<계103><%=Old_Sum2%></계103>
		<합계계><%=Total_Sum%></합계계>
		<현근무지입사연월일><%=Enter_Date%></현근무지입사연월일>
		<현근무지퇴사연월일><%=Retire_Date%></현근무지퇴사연월일>
		<현근무지근속월수><%=Cur_Month%></현근무지근속월수>
		<전근무지입사연월일><%=Old_Enter_Date%></전근무지입사연월일>
		<전근무지퇴사연월일><%=Old_Retire_Date%></전근무지퇴사연월일>
		<전근무지근속월수><%=Prev_Month%></전근무지근속월수>
		<근속연수><%=Total_Year%></근속연수>
		<퇴직급여액><%=Gpay_Sum%></퇴직급여액>
		<퇴직소득공제><%=Retire_Earn%></퇴직소득공제>
		<퇴직소득과세표준><%=Tax_Stan%></퇴직소득과세표준>
		<연평균과세표준><%=Tax_Stan_Avg%></연평균과세표준>
		<연평균산출세액><%=Tax_Year_Avg%></연평균산출세액>
		<산출세액><%=Calcu_Tax%></산출세액>
		<세액공제><%=Tax_Dedu%></세액공제>
		<결정세액26-27><%=Deci_Tax%></결정세액26-27>
		<결정세액28소득세><%=Deci_Income%></결정세액28소득세>
		<결정세액28지방소득세><%=Deci_Jumin%></결정세액28지방소득세>
		<결정세액28계><%=Deci_Sum%></결정세액28계>
		<전근무지기납부세액소득세><%=Paid_Income%></전근무지기납부세액소득세>
		<전근무지기납부세액지방소득세><%=Paid_Jumin%></전근무지기납부세액지방소득세>
		<전근무지기납부세액농어촌특별세><%=Paid_Afdc%></전근무지기납부세액농어촌특별세>
		<전근무지기납부세액계><%=Paid_Sum%></전근무지기납부세액계>
		<차감원천징수세액소득세><%=Bal_Income%></차감원천징수세액소득세>
		<차감원천징수세액지방소득세><%=Bal_Jumin%></차감원천징수세액지방소득세>
		<차감원천징수세액농어촌특별세><%=Bal_Afdc%></차감원천징수세액농어촌특별세>
		<차감원천징수세액계><%=Bal_Sum%></차감원천징수세액계>
		<날짜><%=Print_Date%></날짜>
		<징수의무자><%=Com_Name&"   "&Boss_Name%></징수의무자>
		<법정외입사일자><%=Enter_Date_LE%></법정외입사일자>
		<법정외퇴사일자><%=Retire_Date_LE%></법정외퇴사일자>
		<법정외근속월수><%=Work_Month_LE%></법정외근속월수>
		<법정외근속년수><%=Work_Year_LE%></법정외근속년수>
		<법정외소득공제><%=Retire_Earn_LE%></법정외소득공제>
		<법정외과세표준><%=Tax_Stan_LE%></법정외과세표준>
		<법정외연평균과표><%=Tax_Stan_Avg_LE%></법정외연평균과표>
		<법정외산출세액><%=Calcu_Tax_LE%></법정외산출세액>
		<법정외연평균산출세액><%=Tax_Year_Avg_LE%></법정외연평균산출세액>
		<법정외세액공제><%=Tax_Dedu_LE%></법정외세액공제>
		<법정외결정세액><%=Deci_Tax_LE%></법정외결정세액>
		<퇴직급여액계><%=GPay%></퇴직급여액계>
		<퇴직소득공제계><%=Retire_Earn_Tot%></퇴직소득공제계>
		<퇴직소득과세표준계><%=Tax_Stan_Tot%></퇴직소득과세표준계>
		<연평균과세표준계><%=Tax_Stan_Avg_Tot%></연평균과세표준계>
		<연평균산출세액계><%=Tax_Year_Avg_Tot%></연평균산출세액계>
		<산출세액계><%=Calcu_Tax_Tot%></산출세액계>
		<세액공제계><%=Tax_Dedu_Tot%></세액공제계>
		<결정세액26-27계><%=Deci_Income%></결정세액26-27계>
	</퇴직소득원천징수영수증>
</root>
<%
Set Doc = Nothing
%><!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
