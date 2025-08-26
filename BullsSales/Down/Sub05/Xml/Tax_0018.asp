<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%

'===================================================
' XML 객체 생성
'===================================================
Set Doc = Server.CreateObject("MSXML2.DomDocument")

'Com_Code = MyRequest(Request("Com_Code"),"x")
'idx = MyRequest(Request("idx"),9)
'Rcpt_Gubun = MyRequest(Request("Rcpt_Gubun"),"x")
'Fac_Code_To = MyRequest(Request("Fac_Code_To"),"x")
'Fac_Code_From = MyRequest(Request("Fac_Code_From"),"x")


idx = MyRequest(Request("idx"),"x")
idxArray = Split(idx, ",")
Base_Yymm = MyRequest(Request("Base_Yymm"),"x")
Fac_Code_To = MyRequest(Request("Fac_Code_To"),"x")
Fac_Code_From = MyRequest(Request("Fac_Code_From"),"x")
Rcpt_Gubun = MyRequest(Request("Rcpt_Gubun"),"x")
Fac_Code = MyRequest(Request("Fac_Code"),"x")

'/**** A001:발행자보고용 A002:소득자보관용 A003:발행자 보관용  ALL:모두출력 ****/

If Rcpt_Gubun = "" Then
	Rcpt_Gubun = "A001"
End If 

Up_Dir_Gif = "D:\My_App\Custom\images\Com_Sign\FD12\"&COM_CODE&"\A005\"&Com_Code&".gif"
Up_Dir_Jpg = "D:\My_App\Custom\images\Com_Sign\FD12\"&COM_CODE&"\A005\"&Com_Code&".jpg"

Set Fso = CreateObject("Scripting.FileSystemObject")

If (Fso.FileExists(Up_Dir_Gif)) Then
	Jik_In = "" & HelloURLPaycentero & "/images/Com_Sign/FD12/"&COM_CODE&"/A005/" & Com_Code & ".gif"
ElseIf (Fso.FileExists(Up_Dir_Jpg)) Then
	Jik_In = "" & HelloURLPaycentero & "/images/Com_Sign/FD12/"&COM_CODE&"/A005/" & Com_Code & ".jpg"
Else
	Jik_In = "" 
End If

Set Fso = Nothing

'***************************************************메인쿼리*****************************************************************
sDef = "" 												
sDef = sDef & "  SELECT											"
sDef = sDef & "  			  A.OBLIGATION_COM_NAME                                         "
sDef = sDef & "  			 ,A.OBLIGATION_BOSS_NAME                                        "
sDef = sDef & "  			 ,A.OBLIGATION_REGI_NO                                          "
sDef = sDef & "  			 ,CASE WHEN ISNULL(B.SMALL_CODE,'') = 'A002' THEN ''		"
sDef = sDef & "  			       ELSE ISNULL(A.OBLIGATION_BUBIN_NUM,'')			"
sDef = sDef & "  			  END				AS OBLIGATION_BUBIN_NUM		"
sDef = sDef & "  			 ,A.OBLIGATION_COM_ADDR                                         "
sDef = sDef & "  			,A.K_NAME                                                       "
sDef = sDef & "  			,Common.Dbo.F_Get_Decrypt_JuminNo(A.BRACKETS_ID_NO,'A010') 	AS BRACKETS_ID_NO  "
sDef = sDef & " 			,ISNULL(A.BRACKETS_BIRTH_DATE,'')		AS  BIRTH_DATE	"
sDef = sDef & "  			,A.ADDRESS                                                      "
sDef = sDef & "  			,CASE A.INOUT_GUBUN1 WHEN  'A001' THEN 'V'  ELSE '' END AS INOUT_GUBUN1 	"
sDef = sDef & "  			,CASE A.INOUT_GUBUN1 WHEN  'A002' THEN 'V'  ELSE '' END AS INOUT_GUBUN1_2 	"
sDef = sDef & "  			,COMMON.DBO.F_FINDCODE('AAAA','117',A.INCOME_SECTION)	AS TAX_CODE     	"
sDef = sDef & "  			,A.ACCOUNT                                                      "
sDef = sDef & "  			,CASE A.REAL_NAME_YN                                            "
sDef = sDef & "  			      WHEN 'Y' THEN '실명' ELSE '비실명' END AS REAL_NAME	"		 
sDef = sDef & "  		        ,A.JIGUK_DATE                                                   "	
sDef = sDef & "  		        ,SUBSTRING(REPLACE(A.JIGUK_DATE,'-',''),1,4) AS JIGUK_YEAR      "	
sDef = sDef & "  		        ,SUBSTRING(REPLACE(A.JIGUK_DATE,'-',''),5,2) AS JIGUK_MONTH     "	
sDef = sDef & "  		        ,SUBSTRING(REPLACE(A.JIGUK_DATE,'-',''),7,2) AS JIGUK_DAY       "	
sDef = sDef & "  		        ,A.BASE_YYMM                                                    "	
sDef = sDef & "  		        ,A.BRACKETS_SECTION                                             "
sDef = sDef & "  		        ,A.FINANCIAL_INSTRUMENTS                                        "
sDef = sDef & "  		        ,A.FINANCIAL_INSTRUMENTS_CODE                                   "
sDef = sDef & "  		        ,A.INTEREST_BEARING_OBLIGATION                                  "
sDef = sDef & "  		        ,A.SECURITY_STANDARD_CODE                                       "
sDef = sDef & "  		        ,A.DUTY_SECTION                                                 "
sDef = sDef & "  		        ,A.JIGUK_TOTAL						        "
sDef = sDef & "  		        ,A.INTEREST_PAYMENT_FROM                                        "
sDef = sDef & "  		        ,A.INTEREST_PAYMENT_TO                                          "
sDef = sDef & "  		        ,A.TAX_RATE                                                     "
sDef = sDef & "  		        ,A.DECI_INCOME                                                  "
sDef = sDef & "  		        ,A.DECI_JUMIN                                                   "
sDef = sDef & "  		        ,A.DECI_LAW                                                     "
sDef = sDef & "  		        ,A.DECI_AFDC                                                    "
sDef = sDef & "  		        ,A.DECI_INCOME +  A.DECI_JUMIN +  A.DECI_LAW  + A.DECI_AFDC AS DEDU_TOTAL   "
sDef = sDef & "  			,CASE A.INOUT_GUBUN3 WHEN  'A001' THEN 'V'  ELSE '' END AS INOUT_GUBUN3 "
sDef = sDef & "  			,CASE A.INOUT_GUBUN3 WHEN  'A002' THEN 'V'  ELSE '' END AS INOUT_GUBUN3_2 "
sDef = sDef & "  		       ,A.INOUT_GUBUN2                                                  "
sDef = sDef & "  		       ,COMMON.DBO.F_FINDCODE('AAAA','123',INOUT_GUBUN2)  AS  INOUT_GUBUN4	"      
'sDef = sDef & "  		       ,'( '+B.SMALL_NAME+' )'				  AS  RCPT_GUBUN	"      

sDef = sDef & "  		       ,B.SMALL_CODE				  AS  RCPT_GUBUN	"      
sDef = sDef & "  		       ,IsNull(A.INTEREST_RATE,0) AS INTEREST_RATE                                  "

sDef = sDef & "  FROM					                                                "
sDef = sDef & "  			TB2213 A                                                	"
sDef = sDef & "				RIGHT OUTER JOIN COMMON.DBO.TB7030 B				"
sDef = sDef & "  			ON	B.LARGE_CODE = '57'					"
sDef = sDef & "				AND B.COM_CODE = 'AAAA'						"

'/**** 모두출력인경우는 해당데이터를 발행자보고용,소득자보관용, 발행자보관용 모두 출력되게 한다. ****/
IF UCASE(Rcpt_Gubun ) <> "ALL" Then 
	sDef = sDef & "	AND B.SMALL_CODE = '"& RCPT_GUBUN &"'"
End If 

sDef = sDef & " WHERE	1 = 1"
sDef = sDef & " 	AND	A.COM_CODE = '"& COM_CODE &"'"

'/**** 검색조건 : 사업장 선택별로 출력 ****/
IF FAC_CODE <> "ALL" AND FAC_CODE <> "" AND IDX = "" THEN
	sDef = sDef & "	AND A.FAC_CODE = '"& Fac_Code &"'"
END IF

'/**** 검색조건 : 출력할 데이타 선택별로 출력 ****/
If idx <> "" Then 
	If UBound(idxArray) > 0 Then
		i = 0
		sDef = sDef & "	AND	A.IDX IN ("
		sDef = sDef & idxArray(i) 
			For i= 1 to (UBound(idxArray))
				sDef = sDef & "," & idxArray(i) 
			Next
		sDef = sDef & "						)"
	Else
		sDef = sDef & "	AND	A.IDX = " & idx
	
	End If	
End If

'/**** 검색조건 : 귀속년월 검색별로 출력 ****/
If Base_Yymm <> "" Then 
	sDef = sDef & "	AND BASE_YYMM = '"& Base_Yymm &"'"
End If




'/**** 모두출력인경우는 해당데이터를 발행자보고용,소득자보관용, 발행자보관용 모두 출력되게 한다. ****/
'IF UCASE(Rcpt_Gubun ) <> "ALL" Then 
'	sDef = sDef & "	AND B.SMALL_CODE = '"& RCPT_GUBUN &"'"
'End If 
'sDef = sDef & "  WHERE			1=1                                                             "
'sDef = sDef & "  AND			A.COM_CODE = '" & COM_CODE & "'                                 "
'sDef = sDef & "  AND			A.IDX = '" & IDX &"' 			                        "




'Response.Write sDef 
'Response.End 




'***************************************************메인쿼리끝***************************************************************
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
<%
 While Not Rs.EOF 

 %>
	<Tax_Data>
		<OBLIGATION_COM_NAME><%="<![CDATA[" & Rs("OBLIGATION_COM_NAME") & "]]>"%></OBLIGATION_COM_NAME>
		<OBLIGATION_BOSS_NAME><%="<![CDATA[" & Rs("OBLIGATION_BOSS_NAME") & "]]>"%></OBLIGATION_BOSS_NAME>
		<OBLIGATION_REGI_NO><%=Rs("OBLIGATION_REGI_NO")%></OBLIGATION_REGI_NO>
		<OBLIGATION_BUBIN_NUM><%=Rs("OBLIGATION_BUBIN_NUM")%></OBLIGATION_BUBIN_NUM>
		<OBLIGATION_COM_ADDR><%="<![CDATA[" & Rs("OBLIGATION_COM_ADDR") & "]]>"%></OBLIGATION_COM_ADDR>
		<K_NAME><%="<![CDATA[" & Rs("K_NAME") & "]]>"%></K_NAME>              
		<BRACKETS_ID_NO><%=Rs("BRACKETS_ID_NO")%></BRACKETS_ID_NO>
		<BIRTH_DATE><%=Rs("BIRTH_DATE")%></BIRTH_DATE>
		<ADDRESS><%="<![CDATA[" & Rs("ADDRESS") & "]]>"%></ADDRESS>
		<INOUT_GUBUN1><%=Rs("INOUT_GUBUN1")%></INOUT_GUBUN1>
		<INOUT_GUBUN1_1><%=Rs("INOUT_GUBUN1_2")%></INOUT_GUBUN1_1>
		<TAX_CODE><%=Rs("TAX_CODE")%></TAX_CODE>
		<ACCOUNT><%=Rs("ACCOUNT")%></ACCOUNT>
		<REAL_NAME><%=Rs("REAL_NAME")%></REAL_NAME>
		<JIGUK_DATE><%=Rs("JIGUK_DATE")%></JIGUK_DATE>
		<JIGUK_YEAR><%=Rs("JIGUK_YEAR")%></JIGUK_YEAR>
		<JIGUK_MONTH><%=Rs("JIGUK_MONTH")%></JIGUK_MONTH>
		<JIGUK_DAY><%=Rs("JIGUK_DAY")%></JIGUK_DAY>
		<BASE_YYMM><%=Rs("BASE_YYMM")%></BASE_YYMM>
		<BRACKETS_SECTION><%=Rs("BRACKETS_SECTION")%></BRACKETS_SECTION>
		<FINANCIAL_INSTRUMENTS><%=Rs("FINANCIAL_INSTRUMENTS")%></FINANCIAL_INSTRUMENTS>
		<FINANCIAL_INSTRUMENTS_CODE><%=Rs("FINANCIAL_INSTRUMENTS_CODE")%></FINANCIAL_INSTRUMENTS_CODE>
		<INTEREST_BEARING_OBLIGATION><%=Rs("INTEREST_BEARING_OBLIGATION")%></INTEREST_BEARING_OBLIGATION>
		<SECURITY_STANDARD_CODE><%=Rs("SECURITY_STANDARD_CODE")%></SECURITY_STANDARD_CODE>
		<DUTY_SECTION><%=Rs("DUTY_SECTION")%></DUTY_SECTION>
		
		<INTEREST_RATE><%=Rs("INTEREST_RATE")%></INTEREST_RATE>		
		
		<JIGUK_TOTAL><%=Rs("JIGUK_TOTAL")%></JIGUK_TOTAL>
		<INTEREST_PAYMENT_FROM><%=Rs("INTEREST_PAYMENT_FROM")%></INTEREST_PAYMENT_FROM>
		<INTEREST_PAYMENT_TO><%=Rs("INTEREST_PAYMENT_TO")%></INTEREST_PAYMENT_TO>
		<TAX_RATE><%=Rs("TAX_RATE")%></TAX_RATE>
		<DECI_INCOME><%=Rs("DECI_INCOME")%></DECI_INCOME>
		<DECI_JUMIN><%=Rs("DECI_JUMIN")%></DECI_JUMIN>
		<DECI_LAW><%=Rs("DECI_LAW")%></DECI_LAW>
		<DECI_AFDC><%=Rs("DECI_AFDC")%></DECI_AFDC>	
		<DEDU_TOTAL><%=Rs("DEDU_TOTAL")%></DEDU_TOTAL>	
		<INOUT_GUBUN3><%=Rs("INOUT_GUBUN3")%></INOUT_GUBUN3>
		<INOUT_GUBUN3_2><%=Rs("INOUT_GUBUN3_2")%></INOUT_GUBUN3_2>
		<INOUT_GUBUN2><%=Rs("INOUT_GUBUN2")%></INOUT_GUBUN2>
		<INOUT_GUBUN4><%=Rs("INOUT_GUBUN4")%></INOUT_GUBUN4>
		<RCPT_GUBUN><%=Rs("RCPT_GUBUN")%></RCPT_GUBUN>
		<Com_Print>징수(보고)의무자  <%="<![CDATA[" & Rs("OBLIGATION_BOSS_NAME") & "]]>"%> (서명 또는 인)</Com_Print>
		<Jik_In><%=Jik_In%></Jik_In></Tax_Data><% Rs.MoveNext 
wEnd %></root><%
Set Rs = Nothing
Set Doc = Nothing
%><!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
