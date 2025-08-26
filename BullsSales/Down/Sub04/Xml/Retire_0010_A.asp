<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%
'XML 객체 생성
Set Doc = Server.CreateObject("MSXML2.DomDocument")

Emp_No = Request("Emp_No")
K_Name = Request("K_Name")

Base_Yymm = Left(Request("Base_Yymm"),7)
Retire_Date = Left(Request("Base_Yymm"),10)

'기본데이타 가져오기 포뮬라

sDef = ""
sDef = sDef & " Select "
sDef = sDef & "			 IsNull(D.Enter_Date,'')	as Enter_Date "
sDef = sDef & "			,IsNull(D.Retire_Date,'')	as Retire_Date "
sDef = sDef & "			,IsNull(B.Small_Name,'')	as Jik_We_Name "
sDef = sDef & "			,IsNull(C.Dept_Name,'')		as Dept_Name "
sDef = sDef &"			,IsNull(E.Bank_No1,'') + '   ' + IsNull(F.Small_Name,'') 		as Bank_No "
sDef = sDef & " From "
sDef = sDef & "			TB1001 A"

sDef = sDef & "			Left Outer Join ASP_Common.dbo.TB7030 B"
sDef = sDef & "		On 	A.Com_Code = B.Com_Code"
sDef = sDef & "		And B.Large_Code = 'Jik_We'"
sDef = sDef & "		And A.Jik_We = B.Small_Code"

sDef = sDef & "			Left Outer Join ASP_Common.dbo.TB7003 C "
sDef = sDef & "		On 	A.Com_Code = C.Com_Code "
sDef = sDef & "		And A.Dept_Code = C.Dept_Code"

sDef = sDef & "			Left Outer Join TB5001 D"
sDef = sDef & "		On 	A.Com_Code = D.Com_Code"
sDef = sDef & "		And A.Emp_No = D.Emp_No"
sDef = sDef & "		And D.Base_Yymm = '"& Base_Yymm &"'"
sDef = sDef & "		And D.Retire_Date = '"& Retire_Date &"'"

sDef = sDef &"			Left Outer Join TB2001 E"
sDef = sDef &"		On	A.Com_Code = E.Com_Code"
sDef = sDef &"		And	A.Emp_No = E.Emp_No"

sDef = sDef &"			Left Outer Join ASP_Common.dbo.TB7030 F"
sDef = sDef &"		On	F.Com_Code = 'Pubc'"
sDef = sDef &"		And	F.Large_Code = 'Bank_Code'"
sDef = sDef &"		And	F.Small_Code = E.Bank_Code1"
sDef = sDef & "	Where "
sDef = sDef & "			A.Com_Code = '"& Com_Code &"'"
sDef = sDef & "		And A.Emp_No = '"& Emp_No &"'"

Set Rs = Dbcon.Execute(sDef)

If Not (Rs.EOF and Rs.BOF) Then
	Enter_Date = Rs("Enter_Date")
	Retire_Date = Rs("Retire_Date")
	Jik_We = Rs("Jik_We_Name")
	Dept_Name = Replace(Rs("Dept_Name"),"&","&#38;")
	Bank_No = Rs("Bank_No")
End If
	
Rs.Close
Set Rs = Nothing

'회사명

sDef = ""
sDef = sDef & " Select "
sDef = sDef & "			Com_Name "
sDef = sDef & " From "
sDef = sDef & "			ASP_Common.dbo.TB7001 "
sDef = sDef & " Where "
sDef = sDef & " 		Com_Code = '"& Com_Code &"'"

Set ComRs = Dbcon.Execute(sDef)
	Com_Name = ComRs(0)

ComRs.Close
Set ComRs = Nothing

'-----------------------------------------------------------구간 가져오기---
sDef = ""
sDef = sDef & " Select "
sDef = sDef & "			Gugan1_From,		Gugan1_To,		Gugan2_From,		Gugan2_To,"
sDef = sDef & "			Gugan3_From,		Gugan3_To,		Gugan4_From,		Gugan4_To"
sDef = sDef & " From "
sDef = sDef & "			TB5001"
sDef = sDef & " Where "
sDef = sDef & "			Com_Code = '"& Com_Code &"'"
sDef = sDef & "		And Base_Yymm = '"& Base_Yymm &"'"
sDef = sDef & "		And Emp_No = '"& Emp_No &"'"
sDef = sDef & "		And Retire_Date = '"& Retire_Date &"'"
	
Set Rs = Dbcon.Execute(sDef)
	
	Gugan1_From = Rs("Gugan1_From")
	Gugan1_To = Rs("Gugan1_To")
	Gugan2_From = Rs("Gugan2_From")
	Gugan2_To = Rs("Gugan2_To")
	Gugan3_From = Rs("Gugan3_From")
	Gugan3_To = Rs("Gugan3_To")
	Gugan4_From = Rs("Gugan4_From")
	Gugan4_To = Rs("Gugan4_To")
	
Set Rs = Nothing

'-----------------------------------------------------------------------------

'GooutData_Detail 테이블하구 GooutData_BonusDetail 테이블 레코드 수 가져오기

sDef = ""
sDef = sDef & " Select "
sDef = sDef & "			Count(Emp_No) "
sDef = sDef & " From "
sDef = sDef & " 		TB5002 "
sDef = sDef & " Where "
sDef = sDef & "			Com_Code = '"& Com_Code &"'"
sDef = sDef & "		And Retire_Yymm = '"& Base_Yymm &"'"
sDef = sDef & "		And Emp_No = '"& Emp_No &"'"
sDef = sDef & "		And Retire_Date = '"& Retire_Date &"'"

Set Rs = Dbcon.Execute(sDef)

	PayNum = Rs(0)

Rs.Close	
Set Rs = Nothing

sDef = ""
sDef = sDef & " Select "
sDef = sDef & "			Count(Emp_No) "
sDef = sDef & " From "
sDef = sDef & " 		TB5003 "
sDef = sDef & " Where "
sDef = sDef & "			Com_Code = '"& Com_Code &"'"
sDef = sDef & "		And Retire_Yymm = '"& Base_Yymm &"'"
sDef = sDef & "		And Emp_No = '"& Emp_No &"'"
sDef = sDef & "		And Retire_Date = '"& Retire_Date &"'"

Set Rs = Dbcon.Execute(sDef)

	BonusNum = Rs(0)

Rs.Close	
Set Rs = Nothing

'*****************************************************************메인쿼리 시작***************************************************************
'No.8720 퇴직위로금,해고예고수당 분리 -2010.08.11- 이웅

sDef = ""
sDef = sDef & " Select "
sDef = sDef & "			 Gugan1_Pay "
sDef = sDef & "			,Gugan2_Pay "
sDef = sDef & "			,Gugan3_Pay "
sDef = sDef & "			,Gugan4_Pay"
sDef = sDef & "			,Pay_Total "
sDef = sDef & "			,Bonus_Total "
sDef = sDef & "			,Yyam_Total "
sDef = sDef & "			,Total_Amt "
sDef = sDef & "			,Avg_Amt "
sDef = sDef & "			,Tong_Amt "
'2009-01-09 퇴직금 금액에서 해고예고수당도제외 권철규
'sDef = sDef & "			Cur_Gpay - Cur_Honr_Gpay			as Goout_Pay,"
sDef = sDef & "			,IsNull(Cur_Gpay,0) - IsNull(Cur_Honr_Gpay,0) - IsNull(Ad_Notice_Allow,0)			as Goout_Pay"
sDef = sDef & "			,Cur_Honr_Gpay "
sDef = sDef & "			,Ad_Notice_Allow "
If Left(Base_Yymm,4)<"2013" then
sDef = sDef & "			,Bal_Income		as Dedu1"
sDef = sDef & "			,Bal_Jumin		as Dedu2"
Else
sDef = sDef & "			,Bal_Income2013		as Dedu1"
sDef = sDef & "			,Bal_Jumin2013		as Dedu2"
End if
sDef = sDef & "			,Retire_Convert_Amt "
sDef = sDef & "			,Retire_Insur "
sDef = sDef & "			,Dedu_Amt1 "
sDef = sDef & "			,Dedu_Amt2 "
sDef = sDef & "			,Dedu_Amt3 "
sDef = sDef & "			,Dedu_Amt4 "
sDef = sDef & "			,Dedu_Name1 "
sDef = sDef & "			,Dedu_Name2 "
sDef = sDef & "			,Dedu_Name3 "
sDef = sDef & "			,Dedu_Name4 "
If Left(Base_Yymm,4)<"2013" then
	sDef = sDef & "			,Actual_Amt  as Actual_Amt"
Else
	sDef = sDef & "			,Actual_Amt2013  as Actual_Amt"
End if
sDef = sDef & "			,Type_Date "
sDef = sDef & "	From "
sDef = sDef & "			TB5001 "
sDef = sDef & " Where "
sDef = sDef & "			Com_Code = '"& Com_Code &"'"
sDef = sDef & "		And Base_Yymm = '"& Base_Yymm &"'"
sDef = sDef & "		And Emp_No = '"& Emp_No &"'"
sDef = sDef & "		And Retire_Date = '"& Retire_Date &"'"

'*****************************************************************메인쿼리 끝***************************************************************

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

If Not(Rs.EOF or Rs.BOF) Then
	Gugan1_Pay = Rs("Gugan1_Pay")
	Gugan2_Pay = Rs("Gugan2_Pay")
	Gugan3_Pay = Rs("Gugan3_Pay")
	Gugan4_Pay = Rs("Gugan4_Pay")
	Pay_Total = Rs("Pay_Total")
	Bonus_Total = Rs("Bonus_Total")
	Yyam_Total = Rs("Yyam_Total")
	Total_Amt = Rs("Total_Amt")
	Avg_Amt = Rs("Avg_Amt")
	Tong_Amt = Rs("Tong_Amt")
	Goout_Pay = Rs("Goout_Pay")
	Cur_Honr_Gpay = Rs("Cur_Honr_Gpay")
	Ad_Notice_Allow = Rs("Ad_Notice_Allow")
	Dedu1 = Rs("Dedu1")
	Dedu2 = Rs("Dedu2")
	Retire_Convert_Amt = Rs("Retire_Convert_Amt")
	Retire_Insur = Rs("Retire_Insur")
	Dedu_Amt1 = Rs("Dedu_Amt1")
	Dedu_Amt2 = Rs("Dedu_Amt2")
	Dedu_Amt3 = Rs("Dedu_Amt3")
	Dedu_Amt4 = Rs("Dedu_Amt4")
	Dedu_Name1 = Rs("Dedu_Name1")
	Dedu_Name2 = Rs("Dedu_Name2")
	Dedu_Name3 = Rs("Dedu_Name3")
	Dedu_Name4 = Rs("Dedu_Name4")
	Actual_Amt = Rs("Actual_Amt")
	Type_Date = Rs("Type_Date")
	
	
	If Cur_Honr_Gpay = "0" Then Cur_Honr_Gpay = "0" Else Cur_Honr_Gpay = FormatNumber(Cur_Honr_Gpay,0) End If
	If Ad_Notice_Allow = "0" Then Ad_Notice_Allow = "0" Else Ad_Notice_Allow = FormatNumber(Ad_Notice_Allow,0) End If
	Honr_Allow = Cur_Honr_Gpay & " / " & Ad_Notice_Allow
Else
	Gugan1_Pay = ""
	Gugan2_Pay = ""
	Gugan3_Pay = ""
	Gugan4_Pay = ""
	Pay_Total = ""
	Bonus_Total = ""
	Yyam_Total = ""
	Total_Amt = ""
	Avg_Amt = ""
	Tong_Amt = ""
	Goout_Pay = ""
	Honr_Gpay = ""
	Ad_Notice_Allow = ""
	Retire_Insur = ""
	Dedu1 = ""
	Dedu2 = ""
	Retire_Tran_Amt = ""
	Dedu_Amt1 = ""
	Dedu_Amt2 = ""
	Dedu_Amt3 = ""
	Dedu_Amt4 = ""
	Dedu_Name1 = ""
	Dedu_Name2 = ""
	Dedu_Name3 = ""
	Dedu_Name4 = ""
	Actual_Amt = ""
	Type_Date = ""
	
	Cur_Honr_Gpay	= ""
	Ad_Notice_Allow	= ""
End If

Set Rs = Nothing

sDef = ""
sDef = sDef & " Select "
sDef = sDef & "			Item_Seq_No,"
sDef = sDef & "			Item_Name, "
sDef = sDef & "			Pay1,"
sDef = sDef & "			Pay2,"
sDef = sDef & "			Pay3,"
sDef = sDef & "			Pay4,"
sDef = sDef & "			Pay1 + Pay2 + Pay3 + Pay4	as Tot_Pay"
sDef = sDef & "	From "
sDef = sDef & "			TB5002"
sDef = sDef & "	Where "
sDef = sDef & "			Com_Code = '"& Com_Code &"'"
sDef = sDef & "		And Emp_No = '"& Emp_No &"'"
sDef = sDef & "		And Retire_Yymm = '"& Base_Yymm &"'"
sDef = sDef & "		And Retire_Date = '"& Retire_Date &"'"
	
For J = PayNum to 9
	OrderName = OrderName & "z"
	
	sDef = sDef & "	UNION "
	sDef = sDef & "			Select '" & OrderName & "','',0,0,0,0,0"
		
Next
Set Rs = Dbcon.Execute(sDef)

sDef = ""
sDef = sDef & " Select "
sDef = sDef & "			Retire_Yymm,"
sDef = sDef & "			Jiguk_Yymm, "
sDef = sDef & "			Jiguk_Name,"
sDef = sDef & "			Bonus_Amt"
sDef = sDef & "	From "
sDef = sDef & "			TB5003"
sDef = sDef & "	Where "
sDef = sDef & "			Com_Code = '"& Com_Code &"'"
sDef = sDef & "		And Emp_No = '"& Emp_No &"'"
sDef = sDef & "		And Retire_Yymm = '"& Base_Yymm &"'"
sDef = sDef & "		And Retire_Date = '"& Retire_Date &"'"
if Com_Code="A027" and UCase(Session("USER_GUBUN")) = "A001" then
	sDef = sDef & "		And 1=2"
end if
For J = BonusNum to 8
	OrderName = OrderName & "z"
	
	sDef = sDef & "	UNION "
	sDef = sDef & "			Select '" & OrderName & "','','',0"
		
Next

Set Rs1 = Dbcon.Execute(sDef)

%>
<root>
	<Emp_List id="<%=Emp_No%>">
		<Emp_No><%=Emp_No%></Emp_No>
		<K_Name><%=K_Name%></K_Name>
		<Dept_Name><%=Dept_Name%></Dept_Name>
		<Bank_No><%=Bank_No%></Bank_No>
		<Jik_We><%=Jik_We%></Jik_We>
		<Enter_Date><%=Enter_Date%></Enter_Date>
		<Retire_Date><%=Retire_Date%></Retire_Date>
		<Type_Date><%=Type_Date%></Type_Date>
		<Gugan1_Sdate><%=Gugan1_From%></Gugan1_Sdate>
		<Gugan1_Edate><%=Gugan1_To%></Gugan1_Edate>
		<Gugan2_Sdate><%=Gugan2_From%></Gugan2_Sdate>
		<Gugan2_Edate><%=Gugan2_To%></Gugan2_Edate>
		<Gugan3_Sdate><%=Gugan3_From%></Gugan3_Sdate>
		<Gugan3_Edate><%=Gugan3_To%></Gugan3_Edate>
		<Gugan4_Sdate><%=Gugan4_From%></Gugan4_Sdate>
		<Gugan4_Edate><%=Gugan4_To%></Gugan4_Edate>
		<jiguk id="<%=Emp_No%>">
		<%
			While Not (Rs.Bof or Rs.Eof) 
		%>
			<jiguk_Sub1>
				<jiguk_Item_Name><%=Rs(1)%></jiguk_Item_Name>
				<jiguk_Pay1><%=Rs(2)%></jiguk_Pay1>
				<jiguk_Pay2><%=Rs(3)%></jiguk_Pay2>
				<jiguk_Pay3><%=Rs(4)%></jiguk_Pay3>
				<jiguk_Pay4><%=Rs(5)%></jiguk_Pay4>
				<jiguk_Tot_Pay><%=Rs(6)%></jiguk_Tot_Pay>
			</jiguk_Sub1>
		<%
				Rs.movenext
			Wend
			Set Rs = Nothing
		%>
		</jiguk>
		<Bonus id="<%=Emp_No%>">
		<%
			While Not (Rs1.Bof or Rs1.Eof) 
		%>
			<Bonus_Sub1>
				<Jiguk_Yymm><%=Rs1(1)%></Jiguk_Yymm>
				<Jiguk_Name><%=Rs1(2)%></Jiguk_Name>
				<Bonus_Amt><%=Rs1(3)%></Bonus_Amt>
			</Bonus_Sub1>
		<%
				Rs1.movenext
			Wend
			Set Rs1 = Nothing
		%>	
		</Bonus>
		
		<Gugan1_Pay><%=Gugan1_Pay%></Gugan1_Pay>
		<Gugan2_Pay><%=Gugan2_Pay%></Gugan2_Pay>
		<Gugan3_Pay><%=Gugan3_Pay%></Gugan3_Pay>
		<Gugan4_Pay><%=Gugan4_Pay%></Gugan4_Pay>
		<Pay_Total><%=Pay_Total%></Pay_Total>
		<Bonus_Total><%=Bonus_Total%></Bonus_Total>
		<Yyam_Total><%=Yyam_Total%></Yyam_Total>
		<Total_Amt><%=Total_Amt%></Total_Amt>
		<Avg_Amt><%=Avg_Amt%></Avg_Amt>
		<Tong_Amt><%=Tong_Amt%></Tong_Amt>
		<Goout_Pay><%=Goout_Pay%></Goout_Pay>
		<Honr_Allow><%=Honr_Allow%></Honr_Allow>
		<Cur_Honr_Gpay><%=Cur_Honr_Gpay%></Cur_Honr_Gpay>
		<Ad_Notice_Allow><%=Ad_Notice_Allow%></Ad_Notice_Allow>				
		<Dedu1><%=Dedu1%></Dedu1>
		<Dedu2><%=Dedu2%></Dedu2>
		<Retire_Convert_Amt><%=Retire_Convert_Amt%></Retire_Convert_Amt>
		<Retire_Insur><%=Retire_Insur%></Retire_Insur>
		<Dedu_Amt1><%=Dedu_Amt1%></Dedu_Amt1>
		<Dedu_Amt2><%=Dedu_Amt2%></Dedu_Amt2>
		<Actual_Amt><%=Actual_Amt%></Actual_Amt>
		<Dedu_Amt3><%=Dedu_Amt3%></Dedu_Amt3>
		<Dedu_Amt4><%=Dedu_Amt4%></Dedu_Amt4>
		<Dedu_Name1><%=Dedu_Name1%></Dedu_Name1>
		<Dedu_Name2><%=Dedu_Name2%></Dedu_Name2>
		<Dedu_Name3><%=Dedu_Name3%></Dedu_Name3>
		<Dedu_Name4><%=Dedu_Name4%></Dedu_Name4>		
	</Emp_List>
	<Com_Name><%=Com_Name%></Com_Name>
</root>
<%
Set Doc = Nothing
%><!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
