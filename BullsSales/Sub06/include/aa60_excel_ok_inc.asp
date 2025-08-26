<body>
<table  border=1 cellpadding=0 cellspacing=0 width=320 style="display:none;" id ="testTbl">
	<tr height=18 style='height:13.5pt'>
							<th>고객사</th>
							<th>부서명</th>
							<th>매니져</th>
							<th>사원번호</th>
							<th>성명</th>
							<th>출근일</th>
							<th>출근시간</th>
							<th>출근지</th>
							<th>퇴근시간</th>
							<th>퇴근지</th>
							<th>연장시작</th>
							<th>연장종료</th>
							<th>연장시간</th>
							<th>근무상태</th>
							<th>직무상태</th>
							<th>출근장비</th>
							<th>마감상태</th>

	</tr>

<%
	sdprCd = request("emp_sdprCd")
	empCd = request("empCd")
'Response.write "aa" & bonsa
	nmKrn = request("nmKrn")
	popYn = Request("popYn")
	wrkToday = Trim(Request("wrkToday"))

	If wrkToday = "" Then
		wrkToday = Date()
	End If

	wrkToday1 = Trim(Request("wrkToday1"))

	If wrkToday1 = "" Then
		wrkToday1 = Date()
	End If

	dept = Request("dept")

					sDef = ""
					sDef = sDef & " Select "
					sDef = sDef & " a.empCd	as	empCd1 "
					sDef = sDef & " ,a.cmpCd as cmpCd "
					sDef = sDef & " ,a.nmKrn as strNm "
					sDef = sDef & " ,a.enter_date "
					sDef = sDef & " ,a.job "
					sDef = sDef & " ,isnull(c.gngHour,'') as	gngHour "
					sDef = sDef & " ,isnull(cc.qtngTime,'') as	qtngTime "
					sDef = sDef & " ,isnull(c.addsTime,'') as	addsTime "
					sDef = sDef & " ,isnull(c.addeTime,'') as	addeTime "
					sDef = sDef & " ,isnull(c.wrkToday,'')	as	wrkToday "
					sDef = sDef & " ,case when isnull(c.addsTime,'')<>'' then convert(varchar(10),datediff(hour,isnull(c.addsTime,''),isnull(c.addeTime,'')))	else '' end as	c "
					sDef = sDef & " ,isnull(c.workPatten,'')	as	workPatten "
					sDef = sDef & " ,isnull(c.workPattenbuf,'')	as	workPattenbuf "
					sDef = sDef & " ,isnull(c.finishYn,'')	as	finishYn "
					sDef = sDef & " ,b.cmpGngHour as	cmpGngHour "
					sDef = sDef & " ,b.cmpQtngHour as	cmpQtngHour "
					sDef = sDef & " ,d.fctNm as	fctNm "
					sDef = sDef & " ,isnull(e.scmpNm,'') as	scmpNm "
					sDef = sDef & " ,isnull(ee.scmpNm,'') as	scmpNm1 "
					sDef = sDef & " ,isnull(AA.nmKrn,'') as manager1 "
					sDef = sDef & " ,C.crtMng as		crtMng "
					sDef = sDef & " ,isnull(C.latitude,'') as		latitude "
					sDef = sDef & " ,isnull(C.longitude,'') as		longitude "
					sDef = sDef & " ,isnull(CC.latitude,'') as		latitude1 "
					sDef = sDef & " ,isnull(CC.longitude,'') as		longitude1 "
					sDef = sDef & " ,isnull(C.idx,999999) as		idx "
					sDef = sDef & " ,isnull(CC.idx,999999) as		iidx "
					sDef = sDef & " ,isnull(C.goMethod,'') as		goMethod "
					sDef = sDef & " ,CCC1.cnt as		cnt "
					sDef = sDef & " ,f.dprNm as		dprNm "
					sDef = sDef & " From tbl_t_baab a "
					sDef = sDef & " Left Outer Join tbl_t_baab aa on a.cmpCd = aa.cmpCd and a.manager1=aa.empCd"
'출근데이타
						sDef = sDef & " Left Outer Join "
						sDef = sDef & " (select cmpCd,empCd,wrkToday "
						sDef = sDef & " ,min(idx) as idx,count(*) as cnt "
						sDef = sDef & " from absnAndTrdn Where cmpCd = '" & session("cmpCd") & "' And wrkToday between '"& wrkToday &"' and '"& wrkToday1 &"'  and isnull(gngHour,'')<>'0' "
						sDef = sDef & " group by cmpCd,empCd,wrkToday )		 "			
						sDef = sDef & " c1 on a.cmpCd = c1.cmpCd and a.empCd = c1.empCd "

						sDef = sDef & " left outer Join absnAndTrdn c on c1.idx = c.idx "
'퇴근데이타
						sDef = sDef & " Left Outer Join "
						sDef = sDef & " (select cmpCd,empCd,wrkToday "
						sDef = sDef & " ,max(idx) as idx ,count(*) as cnt"
						sDef = sDef & " from absnAndTrdn Where cmpCd = '" & session("cmpCd") & "' And wrkToday between '"& wrkToday &"' and '"& wrkToday1 &"' and isnull(gngHour,'')='0'"
						sDef = sDef & " group by cmpCd,empCd,wrkToday )		 "			
						sDef = sDef & " cc1 on a.cmpCd = cc1.cmpCd and a.empCd = cc1.empCd  and c1.wrkToday=cc1.wrkToday"

						sDef = sDef & " left outer Join absnAndTrdn cc on cc1.idx = cc.idx "
'전체데이타
						sDef = sDef & " Left Outer Join "
						sDef = sDef & " (select cmpCd,empCd,wrkToday "
						sDef = sDef & " ,max(idx) as idx ,count(*) as cnt"
						sDef = sDef & " from absnAndTrdn Where cmpCd = '" & session("cmpCd") & "' And wrkToday between '"& wrkToday &"' and '"& wrkToday1 &"'"
						sDef = sDef & " group by cmpCd,empCd,wrkToday )		 "			
						sDef = sDef & " ccc1 on a.cmpCd = ccc1.cmpCd and a.empCd = ccc1.empCd  and c1.wrkToday=ccc1.wrkToday"

						sDef = sDef & " left outer Join absnAndTrdn ccc on ccc1.idx = ccc.idx "

					sDef = sDef & " Left Outer Join tbl_m_haab b on a.cmpCd = b.cmpCd "
					sDef = sDef & " Left Outer Join tbl_m_haac d on a.cmpCd = d.cmpCd and a.fctCd=d.fctCd"
					sDef = sDef & " Left Outer Join tbl_m_haah e on a.cmpCd = e.cmpCd and c.scmpCd=e.scmpCd"'출근매장
					sDef = sDef & " Left Outer Join tbl_m_haah ee on a.cmpCd = ee.cmpCd and cc.scmpCd=ee.scmpCd"'퇴근근매장
					sDef = sDef & " Left Outer Join tbl_m_haad f on a.cmpCd = f.cmpCd and a.dprCd=f.dprCd"
					sDef = sDef & " Where a.cmpCd = '" & session("cmpCd") & "'"
					sDef = sDef & " And c.wrkToday between '"& wrkToday &"' and '"& wrkToday1 &"' "' and isnull(a.work_state,'')<>'A005' "' and len(a.empCd)='7'"
					
					If session("idLev")="A003" Then'매니져권한
					sDef = sDef & " and A.dprCd='"&session("dprCd")&"'"
					Else
					If sdprCd<>"" Then
					sDef = sDef & " and A.dprCd='"&sdprCd&"'"
					End if
					End If
					'If session("userId")="C107033" Then
					'sDef = sDef & " and A.dprCd in ('A033','A039')"
					'End if
					If session("userId")="C107061" Then
					sDef = sDef & " and A.dprCd in ('A055','A061')"
					End if
					If session("userId")="C107001" Then
					sDef = sDef & " and A.fctCd in ('A002','A003','A007','A013')"
					End if
					If session("userId")="C107002" Then
					sDef = sDef & " and A.fctCd in ('A011')"
					End If
If session("userId")="C107000" Then
sDef = sDef & " and A.fctCd in ('A002','A003','A004','A005','A006','A007','A011')"
End If		
					If emp_sdprCd<>"" Then
						sDef = sDef & " And a.dprCd = '"& emp_sdprCd &"'"
					End if

					
					If empCd <> "" Then
						sDef = sDef & " And a.empCd = '"& empCd &"'"
					End If

If request.servervariables("remote_addr")=session("ip") then
'Response.write sDef
'Response.end
End if					
					Set Rs = Dbcon.Execute(sDef)
If Not(Rs.eof And Rs.bof) Then
Do Until Rs.eof
						
						fYn=Rs("finishYn")
						If fYn="Y" Then
							indiYn="Y"
						End if
						workPatten=Rs("workPatten")
						workPattenbuf=Rs("workPattenbuf")
						goMethod=Rs("goMethod")
						

						'sDef=""
						'sDef=sDef&" select * from vctList where cmpCd='C107' "
						'sDef=sDef&" and empCd='"&Rs("empCd1")&"' "
						'sDef=sDef&" and startDt >='"&Rs("wrkToday")&"' and endDt <='"&Rs("wrkToday")&"'"
						'sDef=sDef&" and acpt='Y'"

						'Set iRs = dbcon.execute(sDef)


						'If Not(iRs.eof And iRs.bof) Then
							'If iRs("holyType")="A001" Then
							'workPatten="연차"
							'End if
							'If iRs("holyType")="A002" Then
							'workPatten="반차(오전)"
							'End if
							'If iRs("holyType")="A003" Then
							'workPatten="반차(오후)"
							'End if
							'If iRs("holyType")="A004" Then
							'workPatten="포상"
							'End if
							'If iRs("holyType")="A005" Then
							'workPatten="공가"
							'End if
							'If iRs("holyType")="A006" Then
							'workPatten="경조"
							'End if
							'If iRs("holyType")="A007" Then
							'workPatten="기타"
							'End if
						'End If
						'iRs.close
						'Set iRs = nothing
'출근지 2024-07-29 유준상
						scmpNm=Rs("scmpNm")
						latitude=Rs("latitude")
						longitude=Rs("longitude")
						If scmpNm="" Then
						a = latitude & "/" & longitude
						Else
						a=scmpNm
						End If
'퇴근지 2024-07-29 유준상
						scmpNm1=Rs("scmpNm1")
						latitude1=Rs("latitude1")
						longitude1=Rs("longitude1")
						If scmpNm1="" Then
						b = latitude1 & "/" & longitude1
						Else
						b=scmpNm1
						End If
'연장시간2024-07-29 유준상
						c=Rs("c")
						
						Select Case UCase(workPattenbuf)
						Case "팀장"
							workPattenbufNm="sp팀장"
						Case "K행"
							workPattenbufNm="KA행사"
						Case "K순"
							workPattenbufNm="KA순회"
						Case "K고"
							workPattenbufNm="KA고정"
						Case "D순"
							workPattenbufNm="DB순회"
						Case "일반"
							workPattenbufNm="일반"
						Case Else
							workPattenNm=""
						End Select

						If fYn="Y" Then
							fYnNm="마감"
						else
							fYnNm="N"
						End if
							

%>



	<tr height=18 style='height:13.5pt'>
							
							<td><%=Rs("fctNm")%></td>
							<td><%=Rs("dprNm")%></td>
							<td><%=Rs("manager1")%></td>
							<td><%=Rs("empCd1")%></td>
							<td><%=Rs("strNm")%> </td>
							<td><%=Rs("wrkToday")%></td>
							<td><%=Rs("gngHour")%> </td>
							<td><%=a%> </td>
							<td><%=Rs("qtngTime")%></td>
							<td><%=b%> </td>
							<td><%=Rs("addsTime")%></td>
							<td><%=Rs("addeTime")%></td>
							<td><%=c%></td>
							<td><%=workPatten%></td>
							<td><%=workPattenbufNm%></td>
							<td><%=goMethod%></td>
							<td><%=fYnNm%></td>
	</tr>
	<%
Rs.movenext
Loop
End if
	%>
<!--#include virtual="/include/dbClose.html" -->
</table>
</body>
