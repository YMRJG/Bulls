<%
	sfctCd = Request("sfctCd")
If sfctCd<>"" Then
	session("fctCd")=sfctCd
End if
'If session("idLev")="A003" Then
'sfctCd=session("fctCd")
If sfctCd="C200" or sfctCd="D200" or sfctCd="ymrjg" or sfctCd="cu5" Then
sfctCd=""
End if
	sRetire_date = Request("sRetire_date")
	tRetire_date = Request("tRetire_date")
 
	If Request("Page") = "" Then
		Page = "1"
	Else
		Page = Request("Page")
	End If
	bsYr=request("bsYr")
	If bsYr="" Then
		bsYr=Left(Date(),4)
	End If
	gubun=request("gubun")
	empCd=request("empCd")
	nmKrn=request("nmKrn")

			sDef = ""
			sDef = sDef & " Select "
			sDef = sDef & " 		 A.empCd			,A.nmKrn			,A.idNmb "
			sDef = sDef & " 		,A.dprNm 		,A.pst_Name		,A.Enter_Date "
			sDef = sDef & "			,Isnull(A.Hand_Phone,'')		As Hand_Phone "
			sDef = sDef & " 		,A.Retire_Date		,A.Address			,E.fctNm"
			sDef = sDef & " 		,Case When Substring(A.idNmb,8,1) in ('1','3','5') Then '남'"
			sDef = sDef & " 		 	  When Substring(A.idNmb,8,1) in ('2','4','6') Then '여'"
			sDef = sDef & " 		 	  Else '' End as Gender "
			sDef = sDef & "			,B.smlNm			as JikMu "
			sDef = sDef & "			,D.smlNm			as bank "
			sDef = sDef & "			,C.bankNmb		as bankNmb ,F.bubNm,isnull(E.aptscale1,'') as aptScale1,count(*) over() as cnt"
			sDef = sDef & " From "
			sDef = sDef & " 		viewbaab A"
			sDef = sDef & "			Left Outer Join tbl_m_hada B ON B.cmpCd = 'Pubc' And B.lrgCd = 'job' And A.job = B.smlCd"
			sDef = sDef & "			Left Outer Join tbl_t_caab C ON A.cmpCd = C.cmpCd And A.empCd = C.empCd "
			sDef = sDef & "			Left Outer Join tbl_m_hada D ON D.cmpCd = 'Pubc' And D.lrgCd = 'bank_code' And C.bankCd = D.smlCd"
			sDef = sDef & "			inner Join tbl_d_haac E ON A.cmpCd = E.cmpCd and a.fctCd=E.fctCd"
			sDef = sDef & "			left outer Join tbl_d_haad F ON A.cmpCd = F.cmpCd and a.dprCd=F.bubCd"
			sDef = sDef & " Where "
	'		sDef = sDef & "			E.Group_Code = '"&cmpCd&"' "
			sDef = sDef & "			a.cmpCd = '"&session("cmpCd")&"' 	and	A.work_state = 'A005' and isnull(retire_date,'') >= '2022-01-01'"
			


			If  (empCd <> ""  And nmKrn <> "") Then
				sDef = sDef & "	and A.empCd='"&empCd&"' "
			End If
			If  (sfctCd <> "" ) Then
				sDef = sDef & "	and A.fctCd='"&sfctCd&"' "
			End If

			If  (sRetire_date <> ""  And tRetire_date <> "") Then
				sDef = sDef & "	and A.Retire_Date Between '"&sRetire_date&"' And '"&tRetire_date&"' "
			End If

			sDef=sDef&" order by retire_date desc;"



		If (Request.ServerVariables("REMOTE_ADDR") = session("ip"))  Then
			'Response.write "sDef = " & sDef & "<br>"
		End if 
	
			 
		Set Rs = dbcon.execute(sDef)

%>
<body>
<table  border=1 cellpadding=0 cellspacing=0 width=320 style='display:none;' id ="testTbl">
							<tr>
								<th>법인</th>
								<th>사업장</th>
								<th>인사코드</th>
								<th>성 명</th>
								<th>주민등록번호</th>
								<th>과세총액</th>
								<th>비과세</th>
								<th>결정소득세</th>
								<th>결정주민세</th>
								<th>차감소득세</th>
								<th>차감주민세</th>
								<th>입사일자</th>
								<th>퇴직일자</th>
								<th>서울지사여부</th>
							</tr>
<%
Do Until Rs.eof
						If Rs("aptScale1")<>"" Then
						jisaYn="Y"
						Else
						jisaYn="N"
						End if

						sDef=""
						sDef=sDef&" select 'deduAmt'+convert(char,item_sqnNmb) from tbl_m_hacb where cmpCd = '"&session("cmpCd")&"' and dedu_type='A009' "

						Set oRs = dbcon.execute(sDef)
						If Not(oRs.eof And oRs.bof) Then
						deduName = oRs(0)
						Else
						deduname="deduAmt1"
						End If
						oRs.close

						sDef=""
						sDef=sDef&" select * from tbl_t_cbaf where cmpCd='"&session("cmpCd")&"' and empCd='"&Rs("empCd")&"' and prvYymm='"&Left(Rs("retire_date"),7)&"' and "&deduname&"<>1"
						'Response.write sDef & "<br>"
						Set oRs=dbcon.execute(sDef)
						pindi=0
						If Not(oRs.eof And oRs.bof) Then
						pindi=1'급여예외
						End if

If (gubun="Y" And pindi=1) Or gubun="" Or (gubun="N" And pindi=0)Then

						sDef=""
						sDef=""
						sDef=sDef&" select * "
						sDef=sDef&" ,ISNULL(A.NOW_FRGN_TF_AMT_M02, 0) "
						sDef=sDef&" + ISNULL(A.NOW_NGT_WRK_TF_AMT, 0) "
						sDef=sDef&" + ISNULL(A.NOW_UPBRING_TF_AMT, 0) "
						sDef=sDef&" + ISNULL(A.NOW_FRGN_WRK_TF_AMT, 0) "
						sDef=sDef&" + ISNULL(A.NOW_RD_TF_AMT, 0) "
						sDef=sDef&" + ISNULL(A.NOW_RD_TF_AMT_H07, 0) "
						sDef=sDef&" + ISNULL(A.NOW_RD_TF_AMT_H10, 0) "
						sDef=sDef&" + ISNULL(A.NOW_SCHOOL_TF_AMT, 0) "
						sDef=sDef&" + ISNULL(A.NOW_FOOD_TF_AMT, 0)  AS all_tf_amt			"			
						sDef=sDef&" from tb6002 A where cmpCd='"&session("cmpCd")&"' and empCd='"&Rs("empCd")&"' and bsYr='"&bsYr&"'"
						Set oRs=dbcon.execute(sDef)
						indi=0
						If Not(oRs.eof And oRs.bof) Then
						indi=1
						NOW_ALL_AMT=oRs("NOW_ALL_AMT")
						all_tf_amt=oRs("all_tf_amt")
						ngt_wrk_tf_AMT=oRs("ngt_wrk_tf_AMT")
						bal_income=oRs("bal_income")
						bal_jumin=oRs("bal_jumin")
						deci_income=oRs("deci_income")
						deci_jumin=oRs("deci_jumin")
						End If
%>
							<tr>
								<td class="text-center"><%=rs("bubNm")%></td>
								<td class="text-center"><%=rs("fctNm")%></td>
								<td class="text-center"><%=rs("empCd")%></td>
								<td class="text-center"><%=rs("nmKrn")%></td>
								<td class="text-center"><%=rs("idNmb")%></td>
								<td class="text-center"><%=NOW_ALL_AMT%></td>
								<td class="text-center"><%=all_tf_amt%></td>
								<td class="text-center"><%=deci_income%></td>
								<td class="text-center"><%=deci_jumin%></td>
								<td class="text-center"><%=bal_income%></td>
								<td class="text-center"><%=bal_jumin%></td>
								<td class="text-center"><%=rs("Enter_Date")%></td>
								<td class="text-center"><%=rs("Retire_Date")%></td>
								<td class="text-center"><%=jisaYn%></td>
							</tr><%
End If
NOW_ALL_AMT=0
deci_income=0
deci_jumin=0
bal_income=0
bal_jumin=0
Rs.movenext
Loop
Rs.close
Set Rs = nothing
%>
<!--#include virtual="/include/dbClose.html" -->
</table>
</body>
