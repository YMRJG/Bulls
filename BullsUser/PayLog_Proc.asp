<!--#include virtual="/UniqueInc/dbcon.asp"-->
<% 
	Session.CodePage = 65001
	Response.Charset = "utf-8"
	Response.Expires = 0 
%>
<% Response.Buffer = true %>

<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />

<%

	Dim Rs			,sDef						,ChRs			,mRs 
	Dim 	idNmb1		,idNmb2		,Pay_Pass		
	',Session_Basic_DB,Dbcon,cmpCd
	Dim Pay_Use		,RedirectPage, Login_Type
	Dim base_year , asp_jump
'################################################################################################뉴추가s					
'################################################################################################뉴추가s		
' 설정 값
maxAttempts = 5 ' 최대 로그인 시도 횟수
lockDuration = 15 ' 계정 잠금 시간 (분)
'################################################################################################뉴추가e					
'################################################################################################뉴추가e		
	asp_jump = Request("asp_jump")

	Session("platform") = Trim(request("platform"))

	Session("cmpCd") = ""
	Session("empCd") = ""
	Session("nmKrn") = ""
	Session("Session_Basic_DB") = ""
	Session("Serv_Type") = ""
	Session("ModYN") = ""
	Session("Email") = ""

	'Dim HelloTypeDB
	HelloTypeDB = "ASP_Common"

	TargetGubun = Request("TargetGubun")

	'##### Request 및 비정상접속 체킹 #####/
	 
	Call http_Referer

	cmpCd = UCase(Request("cmpCd"))

	Call Search_Check(cmpCd)

	nmKrn = Request("nmKrn")
	email = Replace(Trim(Request.Form("email")),"-","")

'Response.write nmKrn
'Response.end
	saveid = Trim(request("saveid"))

	idNmb1 = Request("idNmb1")
	Call Search_Check(idNmb1)


	Pay_Pass = UCase(Request.Form("Pay_Pass"))
	Call Search_Check(Pay_Pass)

	Ok_Flag = Request("Ok_Flag")
	Ok_Flag1 = Request("Ok_Flag1")
	Login_Type = Request("Login_Type")

	If Trim(Pay_Pass) = "" Then
		Pay_Pass = ""
	End If

%>


<form name="Check" method="post" action="index.exp">
<input type="hidden" name="cmpCd" value="<%=cmpCd%>">
<input type="hidden" name="empCd" value="<%=empCd%>">
<input type="hidden" name="nmKrn" value="<%=nmKrn%>">
<input type="hidden" name="email" value="<%'=email%>">
<input type="hidden" name="idNmb1" value="<%=idNmb1%>">
<input type="hidden" name="Pay_Pass" value="<%=Pay_Pass%>">
<input type="hidden" name="Ok_Flag" value="<%=Ok_Flag%>"> 
<input type="hidden" name="Ok_Flag1" value="">

</form>
<%

	ORI_TYPE_GUBUN = "Payroll"

	'SDEF = ""
	'SDEF = SDEF & " SELECT                               							  "
	'SDEF = SDEF & " 		   ISNULL(MAX(A.cmpCd),'')			AS	cmpCd      "
	'SDEF = SDEF & "      		,ISNULL(MAX(A.TYPE_GUBUN),'')		AS	TYPE_GUBUN    "
	'SDEF = SDEF & "      		,ISNULL(MAX(A.SERV_GUBUN),'')		AS	SERV_GUBUN    "
	'SDEF = SDEF & " FROM	                                                  		  "
	'SDEF = SDEF & " 		(                                                   	  "
	'SDEF = SDEF & " 				SELECT                                            "
	'SDEF = SDEF & " 						 cmpCd                                 "
	'SDEF = SDEF & " 						,'ASP1'				AS	TYPE_GUBUN        "
	'SDEF = SDEF & " 						,ISNULL(SERV_TYPE,'')	AS	SERV_GUBUN    "
	'SDEF = SDEF & " 				FROM	tbl_m_haab                     "
	'SDEF = SDEF & " 				WHERE	1=1                                       "
	'SDEF = SDEF & " 				AND		ISNULL(SERV_STATE,'') <> ''	              "
	'SDEF = SDEF & " 		) A                                                 	  "
	'SDEF = SDEF & " WHERE	1=1                                               		  "
	'SDEF = SDEF & " AND		cmpCd = '"& cmpCd &"'                               "

	'Set Chk_Rs = Dbcon.Execute(sDef)

	'If Not (Chk_Rs.BOF and Chk_Rs.EOF) Then
	'	TYPE_GUBUN = Chk_Rs("TYPE_GUBUN")
	'	SERV_GUBUN = Chk_Rs("SERV_GUBUN")
	'End IF

	'Set Chk_Rs = Nothing
	TYPE_GUBUN="Payroll"

	If TYPE_GUBUN = "" Then

%>

		<script language="javascript">
			alert("로그인 에러입니다. 기업 Code를 다시 확인 후 로그인 하여 주십시요");
			document.Check.submit();
		</script>

<%
	Response.End

	End If

'################################### 회사 Type 구분하기 ###################################

	sDef = ""
	sDef = sDef & " Select "
	sDef = sDef & "			'Payroll'		as Type_DB, "
	sDef = sDef & "			Serv_Type		as Serv_Type "
	sDef = sDef & " From "
	sDef = sDef & "			tbl_m_haab "
	sDef = sDef & " Where "
	'sDef = sDef & "			cmpCd = '"& cmpCd &"'"
	sDef = sDef & "			cmpCd = 'U001'"

	Set Rs = Dbcon.Execute(sDef)

	If Not (Rs.BOF and Rs.EOF) Then
		Session("Session_Basic_DB") = Rs("Type_DB")
		Session("Serv_Type") = Rs("Serv_Type")
	End IF

	Set Rs = Nothing

	If Session("Session_Basic_DB") = "" Then
%>
		<script language="javascript">
			alert("로그인 에러입니다. 기업 Code를 다시 확인 후 로그인 하여 주십시요");
			document.Check.submit();
		</script>
<%
	Else

		'################################### 회사정보 가져오기 ###################################

		sDef = ""
		sDef = sDef & " Select "
		sDef = sDef & "			Pay_Use,cmpNm "
		sDef = sDef & " From "
		sDef = sDef & "			tbl_m_haab "
		sDef = sDef & "	Where "
		sDef = sDef & "			cmpCd = 'U001' "
		sDef = sDef & "		and Serv_State <> 'A002'"

		Set ChRs = Dbcon.Execute(sDef)

		'******************************* 01. 기업코드 체크 *******************************

		If (ChRs.BOF and ChRs.EOF) Then
%>
			<script language="javascript">
				alert("기업코드가 정확하지 않습니다. 다시한번 확인하시고 로그인하여 주십시요")
				document.Check.submit();
	//			history.back();
			</script>
<%
		Else

			Pay_Use  = ChRs("Pay_Use")
			cmpNm = ChRs("cmpNm")

			If Serv_Type <> "A007" And Pay_Use <> "Y" Then 	'---------- payshow 미사용

%>
				<script language="javascript">
					alert("<%=cmpNm%>은(는) payshow.co.kr 사용 회사가 아닙니다.")
					document.Check.submit();
				</script>
<%
			End If



				sdef = ""

				sdef = sdef & "select top 1 a.empCd,a.cmpCd "
				sDef = sDef & " 		 ,isnull(LoginAttemps,0) as LoginAttemps "
				sDef = sDef & " 		 ,isnull(isLocked,0) as  isLocked "
				sDef = sDef & " 		 ,isnull(lastAttemps,'') as  lastAttemps "
				sDef = sDef & " 		 ,isnull(isLoggedIn,'0') as  isLoggedIn "
				sDef = sDef & " 		 ,isnull(isFirstLogin,'') as  isFirstLogin "

				sDef = sDef & " 		 from tbl_t_baab a "
				
				sdef = sdef & "				where 1=1 "

				sdef = sdef & " and a.cmpcd = 'C107' "
				
				'sdef = sdef & "				and (((work_state='A005' and isnull(retire_date,'') between convert(varchar(10),getdate(),121) and dateadd(MONTH, 1,convert(varchar(10),getdate(),121) ) ) )"
				sdef = sdef & "				and (((work_state='A005' and isnull(retire_date,'') >= convert(varchar(10),getdate(),121) ))"

				sdef = sdef & "				or ((work_state='A001' and isnull(enter_date,'') <= convert(varchar(10),getdate(),121) ) ))"

				sdef = sdef & "				and (a.empCd = '"&email& "' or a.reamil = '"&email& "')"


				'sdef = sdef & "				and a.pwd= '"&Pay_Pass&"'"
				sdef = sdef & " order by a.enter_date asc"
'response.write sdef
'Response.End 
				Set Rs = Dbcon.Execute(sDef)
			
			If (Rs.BOF and Rs.EOF) Then
%>
				<script language="javascript" charset='UTF-8'>
					alert("로그인에 실패하였습니다. 사원번호를 확인해 주세요.")
					document.Check.submit();
				</script>
<%
			else
  
			cmpCd = Rs("cmpCd")
			empCd = Rs("empCd")
'################################################################################################뉴추가s					
'################################################################################################뉴추가s					
			
			loginAttemps = Rs("LoginAttemps")
			isLocked = Rs("IsLocked")
			lastAttemps = Rs("lastAttemps")
			isLoggedIn = Rs("isLoggedIn")
			isFirstLogin = Rs("isFirstLogin")

inactiveDate = DateAdd("d", -90, Now())
'lastAttempst = DateAdd("d", -91, Now())
'Response.write "aa" & isLocked & "/" & lastAttempst &"/"& inactiveDate
'Response.end
''이미 로그인 상태
''이미 로그인 상태
''이미 로그인 상태
If isLoggedIn ="1" Then
%>
<script Language="javascript">
//alert("이미 로그인되어 있습니다.");
//location.href="/";
</script>
<%
End if
''이미 로그인 상태
''이미 로그인 상태
''이미 로그인 상태


If lastAttemps <= inactiveDate Then
%>
<script Language="javascript">
alert("마지막 로그인후 90일이 지나 계정이 잠겼습니다. 관리자에게 연락 바랍니다.");
location.href="/";
</script>
<%
End if
			' 계정 잠금 상태 확인
			If isLocked<>"0" Then
				If DateDiff("n", lastAttemps, cTime) < lockDuration Then
%>
<script Language="javascript">
alert("계정이 잠겼습니다1. 잠시 후 다시 시도하세요.");
location.href="/";
</script>
<%
				Else
					' 잠금 기간이 지났으면 잠금 해제
					sDef=""
					sDef = sDef & "	UPDATE tbl_t_baab SET isLocked = 0, loginAttemps = 0 "
					sDef = sDef & "	Where 	1=1 "
					sDef = sDef & "		and cmpCd = '"&cmpCd&"' "
					sDef = sDef & "		and (a.empCd = '"&email& "' or a.reamil = '"&email& "')"

					dbcon.Execute(sDef)
					loginAttemps = 0
					isLocked = 0
				End If
			End If

'################################################################################################뉴추가e					
'################################################################################################뉴추가e					
		
		
		
			'slevel = Rs("slevel")


					Rs.close
					Set Rs = Nothing
					'################################### 사원번호 구하기 끝###################################

					'******************************* 02. payshow 사용권한 체크 *******************************

					sDef = ""
					sDef = sDef & " Select"
					sDef = sDef & "			A.cmpCd,"
					sDef = sDef & "   		A.empCd,"
					sDef = sDef & "  		A.nmKrn,"
					sDef = sDef & "  		A.Email,"
					sDef = sDef & "  		A.pwd,"
					sDef = sDef & "  		A.managerGrade,"
					'sDef = sDef & "  		A.Basic_Date"
					sDef = sDef & "    		A.scmpCd,"
					sDef = sDef & "    		A.Hand_Phone "
		
					sDef = sDef & "    		,A.fctCd"	
					sDef = sDef & "    		,A.fctNm"	
					sDef = sDef & "    		,A.dprCd"	
					sDef = sDef & "    		,A.dprNm"	
					sDef = sDef & "    		,A.upmu"	
					sDef = sDef & "    		,A.jikmu"	
					sDef = sDef & "    		,A.dprLevel"	
					
					sDef = sDef & " From"
					sDef = sDef & "  		("
					sDef = sDef & " 		Select"
					sDef = sDef & "					Top 1"
					sDef = sDef & "					A.cmpCd,"
					sDef = sDef & "    				A.empCd,"
					sDef = sDef & "    				A.nmKrn,"
					sDef = sDef & "    				isnull(A.Email,'') as Email,"
					sDef = sDef & "    				A.pwd,"
					sDef = sDef & "    				isnull(A.managerGrade,'') as managerGrade,"
					sDef = sDef & "    				isnull(A.scmpCd,'') as scmpCd,"
					sDef = sDef & "    				A.Hand_Phone, "
					sDef = sDef & "    				A.fctCd, "	
					sDef = sDef & "    				c.fctNm, "	
					sDef = sDef & "    				A.dprCd, "	
					sDef = sDef & "    				d.dprNm,"	
					sDef = sDef & "    				a.upmu ,"	
					sDef = sDef & "    				a.jikmu, "	
					sDef = sDef & "    				d.dprLevel "'1 관리자 / 2는 KA  /3은 DB
				
					'sDef = sDef & "    				Case When Substring(IsNull(B.Payview014,'NN'),1,1) = 'Y' and  IsNull(A.Retire_Date,'') <> '' Then "
					'sDef = sDef & "    							DateAdd(day,-1,'" & Left(Now(),4) + 1 & "-01-01')"
					'sDef = sDef & "    				Else "
					'sDef = sDef & "  	Convert(Varchar(10),DateAdd(month,2,Case When A.Retire_Date = '' or A.Retire_Date is Null Then '" & Mid(Now(),1,10) & "'  Else A.Retire_Date End),120) "
					'sDef = sDef & "    				End as Basic_Date "
					sDef = sDef & "  		From"
					
					sDef = sDef & "    				tbl_t_baab A "
					
					sDef = sDef & "    				Left Outer Join tbl_m_jaad B "
					sDef = sDef & "    			On	A.cmpCd  = B.cmpCd "
					sDef = sDef & "    				Left Outer Join tbl_m_haac C "
					sDef = sDef & "    			On	A.cmpCd  = c.cmpCd and a.fctCd=c.fctCd"
					sDef = sDef & "    				Left Outer Join tbl_m_haad d "
					sDef = sDef & "    			On	A.cmpCd  = d.cmpCd and a.dprCd=d.dprCd"
					sDef = sDef & "  		Where"
					sDef = sDef & " 				A.empCd ='"& empCd &"'"
					sDef = sDef & " 			and	A.pwd = '"& Pay_Pass &"'"
					sDef = sDef & " 			and	A.cmpCd='"& cmpCd &"'"

					'If (cmpCd= "U018" And (empCd = "2017-001" Or empCd = "2017-009" Or empCd = "2017-021")) Or (cmpCd = "U028" And(empCd = "02509" Or empCd = "01918" Or empCd = "00064" Or empCd = "01396" Or empCd = "01254" Or empCd = "00966" Or empCd = "00069")) Or (cmpCd = "U029" And(empCd="217028G" Or empCd="217021")) Or(cmpCd="U025" And(empCd ="0020160303" Or empCd = "0020150323")) Then
					'Else
					'		sDef = sDef & " 			and	isnull(A.retire_date,'')=''"
					'End if

					sDef = sDef & " 		Order By"
					sDef = sDef & " 				A.Retire_Date"
					sDef = sDef & "  		) A"
					sDef = sDef & " Where 1=1"
					'sDef = sDef & "  	and	A.Basic_Date <> '" & Mid(Now(),1,10) & "'"
					'If cmpCd= "U001" And empCd = "000547" then
						'Response.write sDef
						'Response.end
					'End If
					
					Set Rs = Dbcon.Execute(sDef)

				'******************************* 03. 로그인 정보체크 *******************************

					If (Rs.BOF and Rs.EOF) Then
'################################################################################################뉴추가s					
'################################################################################################뉴추가s					
						   ' 로그인 실패
							loginAttemps = loginAttemps + 1
							If loginAttemps >= maxAttempts Then
								' 계정 잠금
								sDef=""
								sDef=sDef& " UPDATE tbl_t_baab SET IsLocked = 1, lastAttemps = '" & cTime & "', loginAttemps = " & loginAttemps & " "
								sDef = sDef & "	Where 	1=1 "
								sDef = sDef & "		and cmpCd = 'C165' "
								sDef = sDef & "		and userId = '"& userId &"' "

								dbcon.Execute(sDef)
								%>
								<script Language="javascript">
								alert("계정이 잠겼습니다2. 잠시 후 다시 시도하세요.");
								location.href="/";
								</script>
								<%
							Else
								' 로그인 시도 횟수 업데이트
								sDef=""
								sDef=sDef& " UPDATE tbl_t_baab SET loginAttemps = " & loginAttemps & ", lastAttemps = '" & cTime & "' "
								sDef = sDef & "	Where 	1=1 "
								sDef = sDef & "		and cmpCd = 'C165' "
								sDef = sDef & "		and userId = '"& userId &"' "

								dbcon.Execute(sDef)
								remainAttempts = maxAttempts - loginAttemps
					%>
					<script Language="javascript">
					alert("로그인 실패. 남은 시도 횟수: (<%=remainAttempts%>)");
					location.href="/";
					</script>
					<%
							End If
'################################################################################################뉴추가e					
'################################################################################################뉴추가e					
					Else
						Response.Cookies("site") = pcity
						Response.Cookies("site").expires = Date()+365

						If saveid = "saveid" Then
								Response.Cookies("mob_email") = Rs("Hand_Phone")
								Response.Cookies("mob_email").expires = Date()+1
						End If

						Session("cmpCd") = Rs("cmpCd")
						Session("empCd") = Rs("empCd")
						Session("User_Id") = Rs("empCd")
						Session("userId") = Rs("empCd")
						Session("nmKrn") = Rs("nmKrn")
						Session("userNm") = Rs("nmKrn")
						Session("Email") = Rs("Email")
						Session("Pay_Pass") = Rs("pwd")
						Session("managerGrade") = Rs("managerGrade")'A999슈퍼관리자
						scmpCd = rs("scmpCd")
						Session("fctCd") = Rs("fctCd")
						Session("fctNm") = Rs("fctNm")
						Session("dprCd") = Rs("dprCd")
						Session("upmu") = Rs("upmu")
						Session("dprLevel") = Rs("dprLevel")


						'	Session("slevel") = Rs("slevel")

						http_Len = LEN(REPLACE(UCASE(Request.ServerVariables("http_Referer")),UCASE(Request.ServerVariables("HTTP_HOST")),""))

						If InStr(UCase(Request.ServerVariables("http_Referer")),"INDEX.ASP") = 25 OR http_Len < 8 or Request("Mod_YN")<>"N" Then
							Session("ModYN") = "Y"
						Else
							Session("ModYN") = "N"
						End If

						Ip = Request("REMOTE_ADDR")
						SvIp = Request.ServerVariables("LOCAL_ADDR")

					'------------- 로그정보 넣기

						sDef = ""
						sDef = sDef & " Insert Into tbl_m_jaae("
						sDef = sDef & "						cmpCd,		empCd,			nmKrn,			Log_Date,	User_Ip, Server_Ip, user_agent)"
						sDef = sDef & "				Values("
						sDef = sDef & "						'"& cmpCd &"','"& Session("empCd") &"','"& Session("nmKrn") &"',GetDate(),'"& ip &"','"& SvIp &"','"& request.ServerVariables("http_user_agent") &"')"

						Dbcon.Execute(sDef)

						Dim MenuArray
						Redim MenuArray(14)

						MenuArray(0) = ""

						'############################################# 비밀번호 변경이력 체크 #############################################
						' IPAYVIEW 비밀번호찾기를 통해 부여받은 임시비밀번호(insert 할때 cdate 가  '' 으로 update한다)의 경우 로그인후 비밀번호변경화면으로 이동하도록 처리한다.
						' 환경설정에 비밀번호 변경주기가 지난 고객은 비밀번호 변경페이지로 이동을 하나 다음에 변경하기를 클릭할수 있다. X 로 구분한다.		
						' pwchange_ck 변수 값 : Y(9595에 cdate 없음) , X(변경날짜 6개월 지남) , W(바로가기로 넘어온 변수) , N(정상)
						' Y , X 는 비밀번호 변경 페이지로, W , N 은 연말정산페이지로 분기한다.

						sDef = "" 
						sDef = sDef & " 		Select	A.cmpCd,A.empCd "
						sDef = sDef & "		, case when isnull(pwd_date,'') = '' then 'Y'  "	
						sDef = sDef & "					when DATEADD(MONTH,6,isnull(A.pwd_date,'')) < CONVERT(VARCHAR(20), GETDATE(), 120)  then 'X' else 'N' end as PWChange_CK "
						sDef = sDef & " 		From	tbl_t_baab A  										"
						sDef = sDef & "					Left Outer Join tbl_m_haab B On A.cmpCd = B.cmpCd "
						sDef = sDef & " 		Where	1=1															"
						sDef = sDef & " 			And 	B.cmpCd = '"& cmpCd &"'								"
						sDef = sDef & " 			And		A.empCd ='"& Session("empCd") &"'							"					
						sDef = sDef & "			And 	(isnull(pwd_date,'') = '' or DATEADD(MONTH,1,isnull(A.pwd_date,'')) < CONVERT(VARCHAR(20), GETDATE(), 120))"	

						Set Rs4 = Dbcon.Execute(sDef)

						If Not (Rs4.BOF and Rs4.EOF)  Then
							PWChange_CK = Rs4("PWChange_CK")
						Else 
							PWChange_CK = "N"
						End If 	

						If StrComp(asp_jump,"asp") = 0 Then
							PWChange_CK = "W"
						End If
					
' 비번변경 권유
'					If PWChange_CK = "Y" Or PWChange_CK = "X" then   
'						rurl = "/Sub01/aa10.exp"
'						'rurl = "/Sub99/aa30.exp"
'					Else
'						rurl = "/Sub01/aa10.exp"
'						'rurl = "/Sub99/aa30.exp"
'
'					End if

						'############################################# 비밀번호 변경이력 체크 #############################################
					' 신세계용 계약을 안한사람은 로그인을 하면 전자계약쪽으로 이동 계약한사람은 출퇴근으로 이동.
						If cmpCd="C107" then
							sDef = "" 
							sDef = sDef & " 		Select	top 1 len(isnull(A.signImg,0)) as signLen "
							sDef = sDef & " 		From	tbl_t_contract A  										"
							sDef = sDef & "					Left Outer Join tbl_t_baab B On A.cmpCd = B.cmpCd and A.empCd=B.empCd "
							sDef = sDef & " 		Where	1=1															"
							sDef = sDef & " 			And 	A.cmpCd = '"& cmpCd &"'"
							sDef = sDef & " 			And		A.empCd ='"& Session("empCd") &"'"	
							sDef = sDef & "				and len(isnull(A.signImg,0))< 50"

							Set Rs5 = Dbcon.Execute(sDef)

							If Not (Rs5.BOF and Rs5.EOF)  Then
								signYN = "N"
							Else 
								signYN = "Y"
							End If 	
						Else'다른회사는 모두 출퇴근으로 이동
							signYN = "Y"
						End If

							If signYN="N" then
								'rurl = "/Sub10/contract_list.exp?gubun=New"
								rurl = "/Sub01/aa10.exp?scmpCd="&scmpCd&"&pcity="&pcity
							else
								rurl = "/Sub01/aa10.exp?scmpCd="&scmpCd&"&pcity="&pcity
							End if

						
						Set Rs = Nothing

					End If
					'*******************************// 03. 로그인 정보체크 끝 *******************************
				'*******************************// 01. 기업코드 체크 끝*******************************

			End If		'DB 선택 체크 끝
			End if
			Dbcon.Close
			Set Dbcon = Nothing
		End if
%>

<form name="form" method="post">
<input type="hidden" name="rurl" value="<%=rurl%>">
<input type="hidden" name="pcity" value="<%=pcity%>">
</form>

<script type="text/javascript">
// 모바일에서 로그인시 아이디체크 ---------------------------------------------------
//	var filter = "win16|win32|win64|mac|macintel";
//	var vWebType = "";

//	if (navigator.platform ) {
//		if (filter.indexOf(navigator.platform.toLowerCase()) < 0) {
//			vWebType = "MOBILE";
//		} else {
//			vWebType = "PC";
//		}
//	}else{
//		//혹시나 예외상황시 모바일로 설정
//		vWebType = "MOBILE";
//	}
	//vWebType = <%'=Session("platform")%>;

var frm = document.form;
frm.action="mainF.exp"
 
frm.submit();
	//document.location = "/mainF.exp?rurl=<%=rurl%>"
</script>
