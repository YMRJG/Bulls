<!--#include virtual="/COMMON/DBConnect.asp"-->
<!--#include virtual="/COMMON/BoraScript.asp"-->
<!--#include file="YearAcc_bsYr.asp"-->
<script LANGUAGE="javascript" src="/Boraj/juminCheck.js"></script>
<html>
<head>
<title>주택자금소득공제</title>
<link href="/common/basic.css" rel="stylesheet" type="text/css">
<meta http-equiv="Content-Type" content="text/html; charset=euc-kr">

<%
	'DIM CMPCD	,BSYR	,EMPCD		,SEARCH_GUBUN		,HOUSEHOLDER
	DIM AP_RECV_DATE
	DIM CMPCD	,BSYR	,EMPCD		,SEARCH_GUBUN,	BEFORE_HOUSEDEDU_YN,	CONTRACT_YEAR_CHECK
	Dim HOUSE_DEDU1      ,HOUSE_DEDU2      ,HOUSE_DEDU2_1      ,HOUSE_DEDU3      ,HOUSE_DEDU3_1      ,HOUSE_DEDU4      ,HOUSE_DEDU5
	Dim HOUSE_DEDU6      ,HOUSE_DEDU7      ,HOUSE_DEDU8      ,HOUSE_DEDU9,HOUSE_DEDU91,HOUSE_DEDU92,HOUSE_DEDU93,a015_amt, a020_amt,a015_amt1, a020_amt1
	
	Dim Chk_Rslt_Yn1	,Chk_Rslt_Yn2		,Chk_Rslt_Yn3		,Chk_Rslt_Yn4
	Dim Chk_Rslt_Yn5	,Chk_Rslt_Yn6		,Chk_Rslt_Yn7

	Dim HOUSE_DEDU_ITEM11,	HOUSE_DEDU_ITEM12,	HOUSE_DEDU_ITEM13 ,HOUSE_DEDU_ITEM21,	HOUSE_DEDU_ITEM22,	HOUSE_DEDU_ITEM24
	DIM DISPLAY_OFFTYPE,PRINT_YN,HOUSEHOLDER
	a015_amt=0
	a015_amt1=0
	a020_amt=0
	a020_amt1=0

	CMPCD = BORACOMCODE

	IF CMPCD = "" THEN
		CMPCD = BoraGetValue(BoraInit, "CMPCD")
	END IF

	EMPCD =BoraGetValue(BoraInit, "EMPCD")
	If empCd = "" Then
		EMPCD =REQUEST("EMPCD")
	End If

	BSYR =BoraGetValue(BoraInit, "BSYR")
	IF BSYR = "" THEN
		BSYR = REQUEST("BSYR")
	END IF
	IF BSYR = "" THEN
		BSYR = YearAcc_bsYr.asp

	END IF

	SEARCH_GUBUN =BoraGetValue(BoraInit, "SEARCH_GUBUN")
	IF SEARCH_GUBUN = "" THEN
		SEARCH_GUBUN = REQUEST("SEARCH_GUBUN")
	END IF
	IF SEARCH_GUBUN = "" THEN
		SEARCH_GUBUN = "A001"
	END IF

	sDef = ""
	sDef = sDef & " SELECT 	 														"
	sDef = sDef & "			ISNULL(HOUSEHOLDER,'N')	AS	HOUSEHOLDER					"
	sDef = sDef & " FROM 	TB6001 													"
	sDef = sDef & " WHERE 	1=1														"
	sDef = sDef & "	AND		CMPCD = '" & cmpCd & "' 							"
	sDef = sDef & "	AND 	EMPCD = '" & empCd & "'								"
	sDef = sDef & "	AND 	BSYR = '" & bsYr & "' 						"

	Set Rs = Dbcon.Execute (sDef)

	If Not (Rs.EOF and Rs.BOF) Then
		HOUSEHOLDER = Rs("HOUSEHOLDER")
	End If

	Rs.Close

	'=== 추가서류 검토일이 끝나면 아르바이트 수정 제한 ===
	sDef = ""
	sDef = sDef & " SELECT AP_RECV_DATE "
	sDef = sDef & " FROM 	TBL_M_HAAB "
	sDef = sDef & "	WHERE 	CMPCD = '"& cmpCd &"'"

	Set Rs = Dbcon.Execute(sDef)

	If Not (Rs.EOF and Rs.BOF) Then
		AP_RECV_DATE = Rs("AP_RECV_DATE")
	End If

	Rs.Close
	'=== 문진표 대상여부 가져오기 ===
	sDef = ""
	sDef = sDef & " Select "
	sDef = sDef & " 	HOUSE_DEDU1 "
	sDef = sDef & " 	,HOUSE_DEDU2 "
	sDef = sDef & " 	,HOUSE_DEDU3 "
	sDef = sDef & " 	,HOUSE_DEDU2_1 "
	sDef = sDef & " 	,HOUSE_DEDU6 "
	sDef = sDef & " 	,HOUSE_DEDU3_1 "
	sDef = sDef & " 	,HOUSE_DEDU4 "
	sDef = sDef & " 	,HOUSE_DEDU5 "
	sDef = sDef & " 	,HOUSE_DEDU7 "
	sDef = sDef & " 	,HOUSE_DEDU8 "
	sDef = sDef & " 	,HOUSE_DEDU9 "
	sDef = sDef & " 	,HOUSE_DEDU91 "
	sDef = sDef & " 	,HOUSE_DEDU92 "
	sDef = sDef & " 	,HOUSE_DEDU93 "
	sDef = sDef & " 	,HOUSE_DEDU_ITEM11 "
	sDef = sDef & " 	,HOUSE_DEDU_ITEM12 "
	sDef = sDef & " 	,HOUSE_DEDU_ITEM13 "
	sDef = sDef & " 	,HOUSE_DEDU_ITEM21 "
	sDef = sDef & " 	,HOUSE_DEDU_ITEM22 "
	sDef = sDef & " 	,HOUSE_DEDU_ITEM24 "
	sDef = sDef & " From "
	sDef = sDef & "		TB6801 A "
	sDef = sDef & " Where 1=1 "
	sDef = sDef & "		AND A.cmpCd = '" & cmpCd & "'"
	sDef = sDef & "		AND A.EMPCD = '" & EMPCD & "'"
	sDef = sDef & "		AND A.BSYR = '" & BSYR & "'"
	If cmpCd="T999" Then
	'Response.write sDef
	End if
	Set Rs = DbCon.Execute(sDef)
	
	If Not (Rs.EOF and Rs.BOF) Then
		HOUSE_DEDU1      	= Trim(Rs("HOUSE_DEDU1"))
		HOUSE_DEDU2      	= Trim(Rs("HOUSE_DEDU2"))
		HOUSE_DEDU3      	= Trim(Rs("HOUSE_DEDU3"))
		HOUSE_DEDU2_1      	= Trim(Rs("HOUSE_DEDU2_1"))
		HOUSE_DEDU3_1      	= Trim(Rs("HOUSE_DEDU3_1"))
		HOUSE_DEDU4      	= Trim(Rs("HOUSE_DEDU4"))
		HOUSE_DEDU5      	= Trim(Rs("HOUSE_DEDU5"))
		HOUSE_DEDU6      	= Trim(Rs("HOUSE_DEDU6"))
		HOUSE_DEDU7      	= Trim(Rs("HOUSE_DEDU7"))
		HOUSE_DEDU8      	= Trim(Rs("HOUSE_DEDU8"))
		HOUSE_DEDU9      	= Trim(Rs("HOUSE_DEDU9"))	
		HOUSE_DEDU91      	= Trim(Rs("HOUSE_DEDU91"))	
		HOUSE_DEDU92      	= Trim(Rs("HOUSE_DEDU92"))	
		HOUSE_DEDU93      	= Trim(Rs("HOUSE_DEDU93"))	
		HOUSE_DEDU_ITEM11   = Trim(Rs("HOUSE_DEDU_ITEM11"))	
		HOUSE_DEDU_ITEM12   = Trim(Rs("HOUSE_DEDU_ITEM12"))	
		HOUSE_DEDU_ITEM13   = Trim(Rs("HOUSE_DEDU_ITEM13"))	
		HOUSE_DEDU_ITEM21   = Trim(Rs("HOUSE_DEDU_ITEM21"))	
		HOUSE_DEDU_ITEM22   = Trim(Rs("HOUSE_DEDU_ITEM22"))	
		HOUSE_DEDU_ITEM24   = Trim(Rs("HOUSE_DEDU_ITEM24"))	
		Chk_Rslt_Yn1 = "N"
		Chk_Rslt_Yn2 = "N"
		Chk_Rslt_Yn3 = "N"
		Chk_Rslt_Yn4 = "N"
		Chk_Rslt_Yn5 = "N"
		Chk_Rslt_Yn6 = "N"
		Chk_Rslt_Yn7 = "N"
	
			'20141030유준상 변경================================================================================================================================================================
			If HOUSE_DEDU_ITEM11 = "Y" Or  HOUSE_DEDU_ITEM12 = "Y" THEN

				'If  HOUSE_DEDU1 = "Y" And HOUSE_DEDU2_1 = "Y" And HOUSE_DEDU3 = "Y1" And (HOUSE_DEDU3_1 = "Y1" Or HOUSE_DEDU3_1 = "Y2") AND HOUSE_DEDU5 ="Y" AND HOUSE_DEDU91 ="Y1"  Then
				If  HOUSE_DEDU1 = "Y" And HOUSE_DEDU2_1 = "Y" And HOUSE_DEDU3 = "Y1" AND HOUSE_DEDU5 ="Y" AND HOUSE_DEDU91 ="Y1"  Then
				'세대주/거주여부/주택소유/보유주택수/주택규모/주택종류
					Chk_Rslt_Yn1 = "Y"
					Chk_Rslt_Yn2 = "Y"
					'Chk_Rslt_Yn3 = "해당없음"
				ELSEIf  HOUSE_DEDU1 = "Y" And HOUSE_DEDU2_1 = "Y" And HOUSE_DEDU3 = "Y1" AND HOUSE_DEDU5 ="Y" AND HOUSE_DEDU91 ="Y2"  And HOUSE_DEDU92 ="Y" Then
				'세대주/거주여부/주택소유/보유주택수/주택규모/주택종류/기준일
					Chk_Rslt_Yn1 = "Y"
					Chk_Rslt_Yn2 = "Y"
					'Chk_Rslt_Yn3 = "해당없음"
				ElseIf  HOUSE_DEDU1 = "N" And HOUSE_DEDU2 = "N" And HOUSE_DEDU2_1 = "Y" AND HOUSE_DEDU3 ="Y1"  AND HOUSE_DEDU5 ="Y" AND HOUSE_DEDU91 ="Y1"  Then'구성원
				'세대주/세대주공제/거주여부/주택소유/보유주택수/주택규모/주택종류/기준일
					Chk_Rslt_Yn1 = "Y"
					Chk_Rslt_Yn2 = "Y"
					'Chk_Rslt_Yn3 = "해당없음"
				ElseIf  HOUSE_DEDU1 = "N" And HOUSE_DEDU2 = "N" And HOUSE_DEDU2_1 = "Y" AND HOUSE_DEDU3 ="Y1" AND HOUSE_DEDU5 ="Y" AND HOUSE_DEDU91 ="Y2" AND HOUSE_DEDU92 ="Y"  Then'구성원
					'세대주/세대주공제/거주여부/주택소유/보유주택수/주택규모/주택종류/기준일

					Chk_Rslt_Yn1 = "Y"
					Chk_Rslt_Yn2 = "Y"
				Else
					Chk_Rslt_Yn1 = "N"
					Chk_Rslt_Yn2 = "N"
				End IF
			End if
					
					'Response.write "**1" & HOUSE_DEDU1 & "**2" & HOUSE_DEDU2 & "**3" & HOUSE_DEDU3 & "**31" & HOUSE_DEDU3_1  & "**5" & HOUSE_DEDU5  & "**8"  & HOUSE_DEDU8  & "**9"  & HOUSE_DEDU9  & "**93"  & HOUSE_DEDU93
					'Response.end
					'장기주택저당차입금이자상환 경우1
			'		If HOUSE_DEDU1 = "Y" Then
			'		If HOUSE_DEDU6 = "Y1" And (HOUSE_DEDU3 = "Y1" OR HOUSE_DEDU3 = "Y2") And HOUSE_DEDU3_1 = "Y2" AND HOUSE_DEDU5 = "Y" AND HOUSE_DEDU8 = "Y" AND HOUSE_DEDU9 = "Y" AND HOUSE_DEDU93 = "Y" Then
			'			Chk_Rslt_Yn3 = "Y"
			'		ElseIf HOUSE_DEDU6 = "Y2" AND (HOUSE_DEDU2 = "N" OR HOUSE_DEDU2 = "Z") AND (HOUSE_DEDU3 = "Y1" OR HOUSE_DEDU3 = "Y2") And HOUSE_DEDU3_1 = "Y2" AND HOUSE_DEDU5 = "Y"	AND HOUSE_DEDU7 = "Y" AND HOUSE_DEDU8 = "Y" AND HOUSE_DEDU9 = "Y" AND HOUSE_DEDU93 = "Y" Then
			'			Chk_Rslt_Yn3 = "Y"
			'			Else
			'				Chk_Rslt_Yn3 = "N"
			'			End If
					'장기주택저당차입금이자상환 경우2
			'		ElseIf HOUSE_DEDU1 = "N" Then
			'		If HOUSE_DEDU6 = "Y1" AND (HOUSE_DEDU2 = "N" OR HOUSE_DEDU2 = "Z") And (HOUSE_DEDU3 = "Y1" OR HOUSE_DEDU3 = "Y2") AND HOUSE_DEDU3_1 = "Y2" AND HOUSE_DEDU5 = "Y" AND HOUSE_DEDU8 = "Y" AND HOUSE_DEDU9 = "Y" AND HOUSE_DEDU93 = "Y" 	Then
			'			Chk_Rslt_Yn3 = "Y"
			'		ElseIf HOUSE_DEDU6 = "Y2" AND (HOUSE_DEDU2 = "N" OR HOUSE_DEDU2 = "Z") AND (HOUSE_DEDU3 = "Y1" OR HOUSE_DEDU3 = "Y2") AND HOUSE_DEDU3_1 = "Y2" AND HOUSE_DEDU5 = "Y" AND HOUSE_DEDU7 = "Y" AND HOUSE_DEDU8 = "Y" AND HOUSE_DEDU9 = "Y" AND HOUSE_DEDU93 = "Y" 	Then
			'			Chk_Rslt_Yn3 = "Y"
			'			Else
			'				Chk_Rslt_Yn3 = "N"
			'			End If
			'		Else
			'			Chk_Rslt_Yn3 = "N"
			'		End If
							'Response.write Chk_Rslt_Yn3
			If HOUSE_DEDU_ITEM13 = "Y" THEN
				If HOUSE_DEDU1 = "Y" Then'세대주
			'	Response.WRITE "a**" & HOUSE_DEDU3 & "b*" & HOUSE_DEDU6 & "c*" & HOUSE_DEDU3_1 & "d*" & HOUSE_DEDU5 & "e*" & HOUSE_DEDU7 & "f*" &  HOUSE_DEDU8 & "g*" & HOUSE_DEDU9 & "h*" & HOUSE_DEDU93
					If (HOUSE_DEDU3 = "Y1" OR HOUSE_DEDU3 = "Y2") And (HOUSE_DEDU6 = "Y1") And (HOUSE_DEDU3_1 = "Y1" Or HOUSE_DEDU3_1 = "Y2") AND HOUSE_DEDU5 = "Y" And HOUSE_DEDU8 = "Y" AND HOUSE_DEDU9 = "Y" AND HOUSE_DEDU93 = "Y" Then
			'주택소유/취득시기
						Chk_Rslt_Yn3 = "Y"
					ElseIf  (HOUSE_DEDU3 = "Y1" OR HOUSE_DEDU3 = "Y2") And (HOUSE_DEDU6 = "Y2") And (HOUSE_DEDU3_1 = "Y1" Or HOUSE_DEDU3_1 = "Y2") AND HOUSE_DEDU5 = "Y" AND  (HOUSE_DEDU7 = "Y1") And HOUSE_DEDU8 = "Y" AND HOUSE_DEDU9 = "Y" AND HOUSE_DEDU93 = "Y" Then
			'주택소유/취득시기
						Chk_Rslt_Yn3 = "Y"
					ElseIf (HOUSE_DEDU3 = "Y1" OR HOUSE_DEDU3 = "Y2") And (HOUSE_DEDU6 = "Y3") AND  (HOUSE_DEDU7 = "Y1" Or HOUSE_DEDU7 = "Y2") And HOUSE_DEDU8 = "Y" AND HOUSE_DEDU9 = "Y" AND HOUSE_DEDU93 = "Y" Then
						Chk_Rslt_Yn3 = "Y"
					ELSE
						Chk_Rslt_Yn3 = "N"
					End If
				ElseIf HOUSE_DEDU1 = "N" Then'세대원
'	Response.WRITE "a**" & HOUSE_DEDU3 & "b*" & HOUSE_DEDU6 & "c*" & HOUSE_DEDU3_1 & "d*" & HOUSE_DEDU5 & "e*" & HOUSE_DEDU7 & "f*" &  HOUSE_DEDU8 & "g*" & HOUSE_DEDU9 & "h*" & HOUSE_DEDU93
					If (HOUSE_DEDU2 = "N") And  (HOUSE_DEDU2_1 = "Y") And  (HOUSE_DEDU3 = "Y1" OR HOUSE_DEDU3 = "Y2") And (HOUSE_DEDU6 = "Y1") And (HOUSE_DEDU3_1 = "Y1" Or HOUSE_DEDU3_1 = "Y2") AND HOUSE_DEDU5 = "Y" And HOUSE_DEDU8 = "Y" AND HOUSE_DEDU9 = "Y" AND HOUSE_DEDU93 = "Y" Then
			'주택소유/취득시기
						Chk_Rslt_Yn3 = "Y"
					ElseIf  (HOUSE_DEDU2 = "N") And  (HOUSE_DEDU2_1 = "Y") and (HOUSE_DEDU3 = "Y1" OR HOUSE_DEDU3 = "Y2") And (HOUSE_DEDU6 = "Y2") And (HOUSE_DEDU3_1 = "Y1" Or HOUSE_DEDU3_1 = "Y2") AND HOUSE_DEDU5 = "Y" AND  (HOUSE_DEDU7 = "Y1") And HOUSE_DEDU8 = "Y" AND HOUSE_DEDU9 = "Y" AND HOUSE_DEDU93 = "Y" Then
			'주택소유/취득시기
						Chk_Rslt_Yn3 = "Y"
					ElseIf  (HOUSE_DEDU2 = "N") And  (HOUSE_DEDU2_1 = "Y") and (HOUSE_DEDU3 = "Y1" OR HOUSE_DEDU3 = "Y2") And (HOUSE_DEDU6 = "Y3") AND  (HOUSE_DEDU7 = "Y1" Or HOUSE_DEDU7 = "Y2") And HOUSE_DEDU8 = "Y" AND HOUSE_DEDU9 = "Y" AND HOUSE_DEDU93 = "Y" Then
						Chk_Rslt_Yn3 = "Y"					
					ELSE
						Chk_Rslt_Yn3 = "N"
					End IF	
				End If
			End If

					'청약저축, 주택마련저축, 장기주택마련저축 경우1
			'		If HOUSE_DEDU3 = "Y1" Then
			'			If HOUSE_DEDU1 = "Y" Then
			'				Chk_Rslt_Yn4 = "Y"
			'				Chk_Rslt_Yn5 = "Y"
			'				Chk_Rslt_Yn6 = "Y"
			'			Else
			'				Chk_Rslt_Yn4 = "N"
			'				Chk_Rslt_Yn5 = "N"
			'				Chk_Rslt_Yn6 = "N"
			'			End IF
			'		'청약저축, 주택마련저축, 장기주택마련저축 경우1
			'		ElseIf HOUSE_DEDU3 = "Y2" Then
			'			If HOUSE_DEDU1 = "Y" AND HOUSE_DEDU5 = "Y" AND HOUSE_DEDU7 = "Y" Then
			'				Chk_Rslt_Yn4 = "Y"
			'				Chk_Rslt_Yn5 = "Y"
			'				Chk_Rslt_Yn6 = "Y"
			'			Else
			'				Chk_Rslt_Yn4 = "N"
			'				Chk_Rslt_Yn5 = "N"
			'				Chk_Rslt_Yn6 = "N"
			'			End IF
			'		Else
			'			Chk_Rslt_Yn4 = "N"
			'			Chk_Rslt_Yn5 = "N"
			'			Chk_Rslt_Yn6 = "N"
			'		End If
					
					'주택총합청약저축
			'		If HOUSE_DEDU1 = "Y" AND HOUSE_DEDU3 = "Y1" Then
			'			Chk_Rslt_Yn7 = "Y"
			'		Else
			'			Chk_Rslt_Yn7 = "N"
			'		End If		
			'	Else
			'		Chk_Rslt_Yn1 = "N"
			'		Chk_Rslt_Yn2 = "N"
			'		Chk_Rslt_Yn3 = "N"
			'		Chk_Rslt_Yn4 = "N"
			'		Chk_Rslt_Yn5 = "N"
			'		Chk_Rslt_Yn6 = "N"
			'		Chk_Rslt_Yn7 = "N"
			'	End If
			'청약저축
			If HOUSE_DEDU_ITEM21 = "Y" Then


				If HOUSE_DEDU1 = "Y" Then'세대주
					If (HOUSE_DEDU3 = "Y1") Then
						Chk_Rslt_Yn4 = "Y"
					ELSEIf (HOUSE_DEDU3 = "Y2") And HOUSE_DEDU3_1 = "Y1" Then
						Chk_Rslt_Yn4 = "Y"
					ELSEIf (HOUSE_DEDU3 = "Y2") And HOUSE_DEDU3_1 = "Y2" And HOUSE_DEDU5 ="Y" And HOUSE_DEDU7 ="Y1" Then
						Chk_Rslt_Yn4 = "Y"
					Else
						Chk_Rslt_Yn4 = "N"
					End IF
				ELSE
					If HOUSE_DEDU1 <> "Y" Then
						Chk_Rslt_Yn4 = "N"
					End If	
				End IF
			End IF
				'근로자마련저축1
			If HOUSE_DEDU_ITEM22 = "Y" Then
				If HOUSE_DEDU1 = "Y" Then'세대주
					If (HOUSE_DEDU3 = "Y2" Or HOUSE_DEDU3 = "Y1") And (HOUSE_DEDU3_1 = "Y1" Or HOUSE_DEDU3_1 = "Y2")  And HOUSE_DEDU5 ="Y" Then
						Chk_Rslt_Yn5 = "Y"
					Else
						Chk_Rslt_Yn5 = "N"
					End IF
				ELSE
						If HOUSE_DEDU1 <> "Y" Then
							Chk_Rslt_Yn5 = "N"
						End If	
					
				End IF
			End IF
				'주택총합청약저축
			If HOUSE_DEDU_ITEM24 = "Y" Then
				If HOUSE_DEDU1 = "Y" Then'세대주
					If (HOUSE_DEDU3 = "Y1") Then
						Chk_Rslt_Yn7 = "Y"
					Else
						Chk_Rslt_Yn7 = "N"
					End IF
				ELSE
						If HOUSE_DEDU1 <> "Y" Then
							Chk_Rslt_Yn7 = "N"
						End If	
				End IF
			End IF	
			'================================================================================================================================	
	Else
		Chk_Rslt_Yn1 = "N"
		Chk_Rslt_Yn2 = "N"
		Chk_Rslt_Yn3 = "N"
		Chk_Rslt_Yn4 = "N"
		Chk_Rslt_Yn5 = "N"
		Chk_Rslt_Yn6 = "N"
		Chk_Rslt_Yn7 = "N"
	End IF
'================================================================================================================================
	Rs.Close
%>

<script language="javascript">

/******* 자료사전 *******/
function dataViewerSet(fieldName)
{
		/**** 사원번호자료사전 *****/
		if(fieldName == "S2_IDNMB"){
			var BoraData = new DataDictionary("D_TB6004_2");
			BoraData.addCondition(new Condition("A.BSYR", OPERATION_EQUALS,"'" + getValue("S1_BSYR") + "'"));
			BoraData.addQuery("(A.RELATION = 'A000')");
			BoraData.addPara("PARA1", getValue("S1_BSYR"));
			BoraData.addPara("EMPCD",getValue("S1_EMPCD"));
			BoraData.addMapping("S2_IDNMB", "IDNMB");
			BoraData.addMapping("S2_NMKRN", "NMKRN");
			BoraData.addMapping("S2_TAX_DEDU_NUM", "NUM");

//			BoraData.addCurrentField("A.IDNMB");
			BoraData.addCurrentField("COMMON.DBO.F_GET_DECRYPT_JUMINNO_OLD_BACKUP(ISNULL(A.IDNMB,''),'A010')");

			BoraData.addSecondField("A.NMKRN");

			BoraData.addSheetWidth("420");
			BoraData.addSheetHeight("500");
			return BoraData;
		}

}

function beforeSearchData(){
	return true;
}

function beforeSendData(){	
	var Chk_Rslt_Yn1 = "<%=Chk_Rslt_Yn1%>";
	var Chk_Rslt_Yn2 = "<%=Chk_Rslt_Yn2%>";
	var Chk_Rslt_Yn3 = "<%=Chk_Rslt_Yn3%>";
	var Chk_Rslt_Yn4 = "<%=Chk_Rslt_Yn4%>";
	var Chk_Rslt_Yn5 = "<%=Chk_Rslt_Yn5%>";
	var Chk_Rslt_Yn6 = "<%=Chk_Rslt_Yn6%>";
	var Chk_Rslt_Yn7 = "<%=Chk_Rslt_Yn7%>";

	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	err_Msg = "";	
	
	for(var i=1;i<=rcnt;i++){
		var conf = getFieldValue("S2_BORA_CONFIRM",i);
		var mode = getFieldValue("S2_BORA_MODE",i);
		var idx = getFieldValue("S2_IDX",i);		 
		var jumin = getFieldValue("S2_IDNMB",i);		
		var nmKrn = getFieldValue("S2_NMKRN",i); 		
		var TaxDeduNum = getFieldValue("S2_TAX_DEDU_NUM",i);
		var e_file_yn = getFieldValue("S2_E_FILE_YN",i);	
			
		var tamt = delComma(getFieldValue("S2_PAYMENT",i));			
		var Detail_Gubun = getFieldValue("S2_DETAIL_GUBUN",i);				
		var NtsDataGubun = getFieldValue("S2_NTS_DATA_GUBUN",i);
		//var HouseHolder= getFieldValue("S2_HOUSEHOLDER",i);	
		
		var tamt_exc_1 = delComma(getFieldValue("S2_PAYMENT_EXC_1",i));		
		var tamt_exc_2 = delComma(getFieldValue("S2_PAYMENT_EXC_2",i));		
		var CONTRACT_YEAR_CHECK = "<%=CONTRACT_YEAR_CHECK%>";
		var BEFORE_HOUSEDEDU_YN = "<%=BEFORE_HOUSEDEDU_YN%>";			
		var tax_dedu_num  = getFieldValue("S2_TAX_DEDU_NUM",i);
		
		var Loan_Date = getFieldValue("S2_LOAN_DATE",i);
		var Interest_Method = getFieldValue("S2_INTEREST_METHOD",i);
		var Repay_Method = getFieldValue("S2_REPAY_METHOD",i);
				
		var e_file_Check = "";
		var Err_Gubun = "";
		
		if ( tamt == "" ) tamt = "0";	
		if ( tamt_exc_1 == "" ) tamt_exc_1 = "0";
		if ( tamt_exc_2 == "" ) tamt_exc_2 = "0";			
		
		if (tamt < 0){
			alert("납입금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S2_PAYMENT").focus();
			return;	
		}
		
		if (tamt_exc_1 < 0){
			alert("미근로기간 제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S2_PAYMENT_EXC_1").focus();
			return;	
		}
		
		if (tamt_exc_2 < 0){
			alert("기타제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S2_PAYMENT_EXC_2").focus();
			return;	
		}
		//alert(tamt);
		if ((conf=="Y") || (e_file_yn == "Y")) {		
			if ((Detail_Gubun=="A015" || Detail_Gubun=="A020") && (tamt==0))
			{
			e_file_yn="N";
			//setFieldValue("S2_BORA_CONFIRM",i,"N");
			}

			//전자파일인 경우.
			if (e_file_yn == "Y") {			
				e_file_Check = "True"	
				
				if ((CONTRACT_YEAR_CHECK == "Y_TEMP") && (BEFORE_HOUSEDEDU_YN  == "")) {
					e_file_Check = "False"			
					
					if (Err_Gubun == "Family") {
						Err_Gubun = Err_Gubun												
					} else {
						Err_Gubun = "Etc";													
					}		
					
					err_Msg = err_Msg+"[오류내역]소득공제 신고서의 [주택자금공제] ==> [전년도 공제여부]를 입력하신 후 전자파일 내역을 저장하여 주시기 바랍니다.\n\n"										
				}

				//주민번호빈값이고 성명만 있을 경우 저장안함
				if ((jumin == "") && (nmKrn != "")) {
					e_file_Check = "False"
					
					if (Err_Gubun == "Family") {
						Err_Gubun = Err_Gubun												
					} else {
						Err_Gubun = "Etc";													
					}											
					
					err_Msg = err_Msg+"[대상자 성명] "+nmKrn+", [오류내역] 부양가족에 등록되지 않은 대상자가 있습니다.\n대상이 아닌 해당 내역을 삭제해 주시기 바랍니다.\n\n"						
				}
				
				if (jumin != "") {				
					//근로자 본인인 경우만 공제대상
					if (TaxDeduNum != 0) {
						e_file_Check = "False"
						
						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}											
						
						err_Msg = err_Msg+"[대상자 성명] "+nmKrn+", [오류내역] 주택자금소득공제는 근로자 본인인 경우만 공제 가능 합니다.\n대상이 아닌 해당 내역을 삭제해 주시기 바랍니다.\n\n"						
					}					
					
					
					//저축구분이 비었을 경우 저장안함
					if (Detail_Gubun == "") {
						e_file_Check = "False"
						
						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}											
						
						err_Msg = err_Msg+"[대상자 성명] "+nmKrn+", [오류내역] 저축구분이 선택되지 않은 데이터가 있습니다.\n\n"						
					}					
					
					//불입금액 0인경우 저장 안함
					if ((eval(tamt) == 0 )) {
						e_file_Check = "False"	
						
						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}											
						
						err_Msg = err_Msg+"[대상자 성명] "+nmKrn+", [오류내역] 불입금액이 입력되지 않은 데이터가 있습니다.\n\n"											
					}	
					
					if (eval(tamt) < eval(tamt_exc_1) + eval(tamt_exc_2)) {
						e_file_Check = "False"	
						
						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}											
						
						err_Msg = err_Msg+"[대상자 성명] "+nmKrn+", [오류내역] 제외금액의 합이 불입금액 금액을 초과 하였습니다. \n\n"
					}						
					
					//국세청 자료구분이 비었을 경우 저장안함
					if (NtsDataGubun == "") {
						e_file_Check = "False"	
						
						if (Err_Gubun == "Family") {
							Err_Gubun = Err_Gubun												
						} else {
							Err_Gubun = "Etc";													
						}											
						
						err_Msg = err_Msg+"[대상자 성명] "+nmKrn+", [오류내역] 국세청 자료구분을 등록하여 주시기 바랍니다.\n\n"									
					}								
				}
				
				if (e_file_Check == "True") {
					setFieldValue("S2_BORA_CONFIRM", i, "Y");
					setFieldValue("S2_BORA_MODE", i, "UPD");
					//setFieldValue("S2_APPLY_YN", i, "Y");				
				} else {				
					setFieldValue("S2_BORA_CONFIRM", i, "Y");
					setFieldValue("S2_BORA_MODE", i, "UPD");
					//setFieldValue("S2_APPLY_YN", i, "N");								
				}
				
			//전자 파일이 아닌 경우(수기입력)
			} else {			
				if ((jumin == "") || (tax_dedu_num == "")) {																		
					alert("대상자 주민등록 번호는 필수 입력 사항 입니다.")
					document.getElementById("S2_TROW" + i + "_IDNMB").focus();		
					return false;			
				} 

				if(Jumin_Check(jumin)){
				}else{
					alert("주민번호가 잘못되었습니다");		
					document.getElementById("S2_TROW" + i + "_IDNMB").focus();		
					return false;			
				}

//				if (HouseHolder == "N") {
//					alert("주택자금공제는 근로자 본인이 세대주인 경우에만 공제 가능 합니다.")
//					document.getElementById("S2_TROW" + i + "_IDNMB").focus();		
//					return false;			
//				}
				
				if (Detail_Gubun == "") {
					alert("공제구분은 필수 입력 사항 입니다.")
					document.getElementById("S2_TROW" + i + "_DETAIL_GUBUN").focus();		
					return false;			
				} 	
/*				
				if (((Detail_Gubun == "A010") && (Chk_Rslt_Yn1 == "N")) || ((Detail_Gubun == "A015") && (Chk_Rslt_Yn1 == "N")) || ((Detail_Gubun == "A020") && (Chk_Rslt_Yn2 == "N")) || ((Detail_Gubun == "A030") && (Chk_Rslt_Yn3 == "N")) || ((Detail_Gubun == "A040") && (Chk_Rslt_Yn3 == "N")) || ((Detail_Gubun == "A050") && (Chk_Rslt_Yn3 == "N"))) {
					<% IF Session("Serv_Type") <> "A008" THEN %>
					alert("공제대상이 아닙니다. 주택자격확인서 내역을 확인하시기 바랍니다.");
					document.getElementById("S2_TROW" + i + "_DETAIL_GUBUN").focus();
					return false;
					<% END IF %>
				}						
*/				
				if ((Loan_Date == "") && ((Detail_Gubun == "A030")||(Detail_Gubun == "A040")||(Detail_Gubun == "A050"))) {
					alert("대출기간은 필수 입력 사항 입니다.")
					document.getElementById("S2_TROW" + i + "_LOAN_DATE").focus();
					return false;
				}
//2016				
//				if ((Loan_Date >= "2012-01-01") && (Detail_Gubun == "A030")) {
//					alert("2012년 1월 1일 이후 대출은 상환기간 15년 이상만 공제 가능 합니다. 공제구분을 확인하여 주시기 바랍니다.");
//					document.getElementById("S2_TROW" + i + "_DETAIL_GUBUN").focus();
//					return false;
//				}	
				
				if ( (Loan_Date >= "2012-01-01") && (Interest_Method == "") && ((Detail_Gubun == "A040")||(Detail_Gubun == "A050")) ){
					alert("금리방식은 필수 입력 사항 입니다.")
					document.getElementById("S2_TROW" + i + "_INTEREST_METHOD").focus();
					return false;
				}
				
				if ( (Loan_Date >= "2012-01-01") && (Repay_Method == "") && ((Detail_Gubun == "A040")||(Detail_Gubun == "A050")) ){
					alert("상환방식은 필수 입력 사항 입니다.")
					document.getElementById("S2_TROW" + i + "_REPAY_METHOD").focus();
					return false;
				}
					
				if (Loan_Date >= <%=Left(bsYr,4) + 1%> + "-01-01") {
					alert(<%=Left(bsYr,4) + 1%> + "년 납입금액은 공제 대상이 아닙니다.");
					document.getElementById("S2_TROW" + i + "_LOAN_DATE").focus();
					return false;
				}		

				if ((eval(tamt) == 0 )) {
					alert("납입금액은 필수 입력 사항 입니다.");		
					document.getElementById("S2_TROW" + i + "_PAYMENT").focus();		
					return false;		
				}
				
				if (eval(tamt) < eval(tamt_exc_1) + eval(tamt_exc_2)) {
					alert("제외금액의 합이 납입금액을 초과 하였습니다.");		
					document.getElementById("S2_TROW" + i + "_PAYMENT_EXC_1").focus();		
					return false;										
				}						
		
				if (NtsDataGubun == "") {
					alert("국세청 자료 구분은 필수 입력 사항 입니다.")
					document.getElementById("S2_TROW" + i + "_NTS_DATA_GUBUN").focus();		
					return false;			
				}

				setFieldValue("S2_E_FILE_YN", i, "N");	
				//setFieldValue("S2_APPLY_YN", i, "Y");				
				
			}// 전자파일 여부 체크 끝			
		}// 수정여부 체크 끝
	}// FOR문 끝

	//월세상세 저장 로직20141030유준상================================================================================================================================

		var rcnt = BoraScreen.getScreenInfo(4, "record_counter");
		err_Msg = "";	
		
		for(var i=1;i<=rcnt;i++){
			var conf = getFieldValue("S4_BORA_CONFIRM",i);
			var mode = getFieldValue("S4_BORA_MODE",i);
			//alert(mode);
			var idx = getFieldValue("S4_IDX",i);		 
			var jumin = getFieldValue("S4_HOUSE_DEDU_JUMINNO",i);		
			var nmKrn = getFieldValue("S4_HOUSE_DEDU_OWNER",i); 		
			var jumin1 = getFieldValue("S4_HOUSE_DEDU_JUMINNO1",i);		
			var nmKrn1 = getFieldValue("S4_HOUSE_DEDU_OWNER1",i); 		
			//var TaxDeduNum = getFieldValue("S4_TAX_DEDU_NUM",i);
			//var e_file_yn = getFieldValue("S4_E_FILE_YN",i);	

		if (jumin.length==13)
		{
		jumin=jumin.substring(0,6)+"-"+jumin.substring(6,13);
		}
		if (jumin.length==10)
		{
		jumin=jumin.substring(0,3)+"-"+jumin.substring(3,5)+"-"+jumin.substring(5,10);
		}
		//aler(jumin);
		if (jumin1.length==13)
		{
		jumin1=jumin1.substring(0,6)+"-"+jumin1.substring(6,13);
		}
		if (jumin1.length==10)
		{
		jumin1=jumin1.substring(0,3)+"-"+jumin1.substring(3,5)+"-"+jumin1.substring(5,10);
		}
				
			var tamt = delComma(getFieldValue("S4_HOUSE_DEDU_AMT",i));			
			var tamt1 = delComma(getFieldValue("S4_HOUSE_DEDU_AMT1",i));			
			var tamt11 = delComma(getFieldValue("S4_HOUSE_DEDU_AMT11",i));			
			var Detail_Gubun = getFieldValue("S4_DETAIL_GUBUN",i);				
			//var NtsDataGubun = getFieldValue("S4_NTS_DATA_GUBUN",i);
			var CONTRACT_YEAR_CHECK = "<%=CONTRACT_YEAR_CHECK%>";
			var BEFORE_HOUSEDEDU_YN = "<%=BEFORE_HOUSEDEDU_YN%>";			
			
			var HOUSE_DEDU_SDATE = getFieldValue("S4_HOUSE_DEDU_SDATE",i);
			var HOUSE_DEDU_EDATE = getFieldValue("S4_HOUSE_DEDU_EDATE",i);
			var HOUSE_DEDU_SDATE1 = getFieldValue("S4_HOUSE_DEDU_SDATE1",i);
			var HOUSE_DEDU_EDATE1 = getFieldValue("S4_HOUSE_DEDU_EDATE1",i);
			var HOUSE_DEDU_RATE = getFieldValue("S4_HOUSE_DEDU_RATE",i);
			var HOUSE_DEDU_PROFIT = getFieldValue("S4_HOUSE_DEDU_PROFIT",i);
			var HOUSE_DEDU_TOT = getFieldValue("S4_HOUSE_DEDU_TOT",i);
			var house_kind = getFieldValue("S4_HOUSE_KIND",i);
			var house_area = getFieldValue("S4_HOUSE_AREA",i);
					
					//alert(HOUSE_DEDU_RATE);
			//var e_file_Check = "";
			
			if ( tamt == "" ) tamt = "0";	
			
			if (tamt < 0){
				alert("납입금액은 마이너스를 입력하실 수 없습니다.");
				document.getElementById("S4_HOUSE_DEDU_AMT").focus();
				return;	
			}
		
			if ((conf=="Y")) {		
				//전자파일인 경우.
							
					if (Detail_Gubun == "") {
						alert("공제구분은 필수 입력 사항 입니다.")
						document.getElementById("S4_TROW" + i + "_DETAIL_GUBUN").focus();		
						return false;			
					} 	
					
					if (Detail_Gubun=="A020") {
						if (nmKrn1 == "") {																		
							alert("임대인 성명 필수 입력 사항 입니다.")
							document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_JUMINNO1").focus();		
							return false;			
						} 
						if (jumin1 == "") {																		
							alert("임대인 주민등록(사업자) 번호는 필수 입력 사항 입니다.")
							document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_JUMINNO1").focus();		
							return false;			
						} 
						if ((HOUSE_DEDU_SDATE1 == "" || HOUSE_DEDU_EDATE1 == "")) {
							alert("임대차계약기간은 필수 입력 사항 입니다.")
							document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_SDATE1").focus();
							return false;
						} else {
							if ((HOUSE_DEDU_SDATE1 > HOUSE_DEDU_EDATE1 )) {
								alert("시작일이 종료일보다 클수 없습니다.")
								document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_EDATE1").focus();
								return false;
							}
						}
						if (jumin1.length!=12)
						{
							if(Jumin_Check(jumin1)){
							}else{
								alert("주민번호가 잘못되었습니다");		
								document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_JUMINNO1").focus();		
								return false;			
							}
						}
						if (jumin1.length==12)
						{
							if(Regi_Check(jumin1)){
							}else{
								alert("사업자등록번호가 잘못되었습니다");		
								document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_JUMINNO1").focus();		
								return false;			
							}
						}
						//if (((Detail_Gubun == "A010") && (Chk_Rslt_Yn1 == "N")) || ((Detail_Gubun == "A020") && (Chk_Rslt_Yn2 == "N"))) {
						//	<%' IF Session("Serv_Type") <> "A008" THEN %>
						//	alert("공제대상이 아닙니다. 주택자격확인서 내역을 확인하시기 바랍니다.");
						//	document.getElementById("S4_TROW" + i + "_DETAIL_GUBUN").focus();
						//	return false;
						//	<% 'END IF %>
						//}						
						if ((eval(tamt11) == 0 || tamt11=="" )) {
							alert("월세액은 필수 입력 사항 입니다.");		
							document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT11").focus();		
							return false;		
						}
						var HOUSE_DEDU_ADDR = getFieldValue("S4_HOUSE_DEDU_ADDR",i);
							if ((nmKrn!="" || nmKrn1!="") && HOUSE_DEDU_ADDR ==""){
							alert("계약서상 주소는 필수 사항입니다.");
							document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_ADDR").focus();
							return;	
							}
						
					} else {

						if (nmKrn == "") {																		
							alert("채권자 성명 필수 입력 사항 입니다.")
							document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_OWNER").focus();		
							return false;			
						} 
						if ( jumin == "") {																		
							alert("채권자 주민등록 번호는 필수 입력 사항 입니다.")
							document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_JUMINNO").focus();		
							return false;			
						} 
						//alert(jumin.length);
						if (jumin.length==14)
						{
						//alert(jumin);
							if(Jumin_Check(jumin)){
							}else{
								alert("주민번호가 잘못되었습니다");		
								document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_JUMINNO1").focus();		
								return false;			
							}
						}
						if (jumin.length==12)
						{
							if(Regi_Check(jumin)){
							}else{
								alert("사업자등록번호가 잘못되었습니다");		
								document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_JUMINNO1").focus();		
								return false;			
							}
						}
					//	if (((Detail_Gubun == "A010") && (Chk_Rslt_Yn1 == "N")) || ((Detail_Gubun == "A020") && (Chk_Rslt_Yn2 == "N"))) {
					//		<%' IF Session("Serv_Type") <> "A008" THEN %>
					//		alert("공제대상이 아닙니다. 주택자격확인서 내역을 확인하시기 바랍니다.");
					//		document.getElementById("S4_TROW" + i + "_DETAIL_GUBUN").focus();
					//		return false;
					//		<% 'END IF %>
					//	}						
						
						if ((HOUSE_DEDU_SDATE == "" || HOUSE_DEDU_EDATE == "")) {
							alert("계약기간은 필수 입력 사항 입니다.")
							document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_SDATE").focus();
							return false;
						} else {
							if ((HOUSE_DEDU_SDATE > HOUSE_DEDU_EDATE )) {
								alert("시작일이 종료일보다 클수 없습니다.")
								document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_EDATE").focus();
								return false;
							}
						}
						
						
						if ((eval(HOUSE_DEDU_RATE) == 0 || HOUSE_DEDU_RATE=="")) {
							alert("이자율은 필수 입력 사항 입니다.");		
							document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_RATE").focus();		
							return false;		
						}


						//if ((eval(tamt) == "" )) {
						//	alert("원금은 필수 입력 사항 입니다.");		
						//	document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT").focus();		
						//	return false;		
						//}
						if ((eval(tamt) < 0 )) {
							alert("원금은 마이너스금액이 될 수 없습니다.");		
							document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT").focus();		
							return false;		
						}


					//if (HOUSE_DEDU_SDATE >= "2013-01-01" && HOUSE_DEDU_EDATE <= "2013-02-22") {
					if ( HOUSE_DEDU_SDATE <= "2013-02-22") {
					   if (HOUSE_DEDU_RATE < 4.0) {
						alert("금전소비대차계약 시작일이  2013.02.22이전인 경우\n\n 4%이상만 공제 가능 합니다.");		
						document.getElementById("S3_TROW" + i + "_HOUSE_DEDU_RATE").focus();		
						return false;		
					   }
					}
					if (HOUSE_DEDU_SDATE < "2014-03-14" && HOUSE_DEDU_SDATE >= "2013-02-23") {
					   if (HOUSE_DEDU_RATE < 3.4) {
						alert("금전소비대차계약 시작일이 2013.02.23이후인 경우\n\n 3.4%이상만 공제 가능 합니다.");		
						document.getElementById("S3_TROW" + i + "_HOUSE_DEDU_RATE").focus();		
						return false;		
					   }
					}
					if (HOUSE_DEDU_SDATE <= "2015-03-12" && HOUSE_DEDU_SDATE >= "2014-03-15") {
					   if (HOUSE_DEDU_RATE < 2.9) {
						alert("금전소비대차계약 시작일이 2014.03.14이후인 경우\n\n 2.9%이상만 공제 가능 합니다.");		
						document.getElementById("S3_TROW" + i + "_HOUSE_DEDU_RATE").focus();		
						return false;		
					   }
					}
					if (HOUSE_DEDU_SDATE >= "2015-03-13") {
					   if (HOUSE_DEDU_RATE < 2.5) {
						alert("금전소비대차계약 시작일이 2015.03.13이후인 경우\n\n 2.5%이상만 공제 가능 합니다.");		
						document.getElementById("S3_TROW" + i + "_HOUSE_DEDU_RATE").focus();		
						return false;		
					   }
					}
						if ((house_kind=="")) {
							alert("주택유형은 필수 입력 사항 입니다.");		
							document.getElementById("S4_TROW" + i + "_HOUSE_KIND").focus();		
							return false;		
						}
						if ((house_area=="")) {
							alert("주택면적은 필수 입력 사항 입니다.");		
							document.getElementById("S4_TROW" + i + "_HOUSE_AREA").focus();		
							return false;		
						}
						//alert(HOUSE_DEDU_PROFIT);
						if ((eval(delComma(HOUSE_DEDU_PROFIT)) == 0 || HOUSE_DEDU_PROFIT=="")) {
							alert("이자는 필수 입력 사항 입니다.");		
							document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_PROFIT").focus();		
							return false;		
						}
						if (nmKrn1 == "") {																		
							alert("임대인 성명 필수 입력 사항 입니다.")
							document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_OWNER1").focus();		
							return false;			
						} 
						if (jumin1 == "") {																		
							alert("임대인 주민등록(사업자) 번호는 필수 입력 사항 입니다.")
							document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_JUMINNO1").focus();		
							return false;			
						} 
						if (jumin1.length!=12)
						{
							if(Jumin_Check(jumin1)){
							}else{
								alert("주민번호가 잘못되었습니다");		
								document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_JUMINNO1").focus();		
								return false;			
							}
						}
						if (jumin1.length==12)
						{
							if(Regi_Check(jumin1)){
							}else{
								alert("사업자등록번호가 잘못되었습니다");		
								document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_JUMINNO1").focus();		
								return false;			
							}
						}
						if ((HOUSE_DEDU_SDATE1 == "" || HOUSE_DEDU_EDATE1 == "")) {
							alert("임대차계약기간은 필수 입력 사항 입니다.")
							document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_SDATE1").focus();
							return false;
						} else {
							if ((HOUSE_DEDU_SDATE1 > HOUSE_DEDU_EDATE1 )) {
								alert("시작일이 종료일보다 클수 없습니다.")
								document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_EDATE1").focus();
								return false;
							}
						}
						//20140206 전진우 주석처리
						//if (((Detail_Gubun == "A010") && (Chk_Rslt_Yn1 == "N")) || ((Detail_Gubun == "A020") && (Chk_Rslt_Yn2 == "N"))) {
						//	<%' IF Session("Serv_Type") <> "A008" THEN %>
						//	alert("공제대상이 아닙니다. 주택자격확인서 내역을 확인하시기 바랍니다.");
						//	document.getElementById("S4_TROW" + i + "_DETAIL_GUBUN").focus();
						//	return false;
						//	<% 'END IF %>
						//}						
						if ((eval(tamt1) == 0 || tamt1=="")) {
							alert("보증금은 필수 입력 사항 입니다.");		
							document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT1").focus();		
							return false;		
						}
						var HOUSE_DEDU_ADDR = getFieldValue("S4_HOUSE_DEDU_ADDR",i);
							if ((nmKrn!="" || nmKrn1!="") && HOUSE_DEDU_ADDR ==""){
							alert("계약서상 주소는 필수 사항입니다..");
							document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_ADDR").focus();
							return;	
							}

						//if (NtsDataGubun == "") {
						//	e_file_Check = "False"	
						//	
						//	if (Err_Gubun == "Family") {
						//		Err_Gubun = Err_Gubun												
						//	} else {
						//		Err_Gubun = "Etc";													
						//	}											
							
						//	err_Msg = err_Msg+"[대상자 성명] "+nmKrn+", [오류내역] 국세청 자료구분을 등록하여 주시기 바랍니다.\n\n"									
						//}								
					//setFieldValue("S4_E_FILE_YN", i, "N");	
					//setFieldValue("S4_APPLY_YN", i, "Y");				
					
				}// 전자파일 여부 체크 끝			
			} // 수정여부 체크 끝
		}// FOR문 끝

var ccnt015=0;
var sccnt015=0;
var ccnt020=0;
var sccnt020=0;

var rcnt = BoraScreen.getScreenInfo(2, "record_counter");

for(var i=1;i<=rcnt;i++){
	var Detail_Gubun = getFieldValue("S2_DETAIL_GUBUN",i);
	//alert(Detail_Gubun);
	if (Detail_Gubun=="A015") {
		var ccnt015 = ccnt015 + 1;
	}
	if (Detail_Gubun=="A020") {
		var ccnt020 = ccnt020 + 1;
	}
}
var rcnt = BoraScreen.getScreenInfo(4, "record_counter");

for(var i=1;i<=rcnt;i++){
	var Detail_Gubun = getFieldValue("S4_DETAIL_GUBUN",i);
	//alert(Detail_Gubun);
	if (Detail_Gubun=="A015") {
		var sccnt015 = sccnt015 + 1;
	}
	if (Detail_Gubun=="A020") {
		var sccnt020 = sccnt020 + 1;
	}
}

if (ccnt015!=sccnt015)
{
alert("주택임차차입금(개인대출) 세부입력을\n\n입력하지 않았거나,\n\n주택자금소득공제 화면과 세부입력 화면의 \n\n금액이 다르오니 확인하시기 바랍니다.");
return false;
}
if (ccnt020!=sccnt020)
{
alert("월세 세부입력을\n\n입력하지 않았거나,\n\n주택자금소득공제 화면과 세부입력 화면의 \n\n금액이 다르오니 확인하시기 바랍니다.");
return false;
}	
	if (err_Msg != "") {
		if (Err_Gubun != "Family") { 		
			err_Msg = "등록된 내용 중 처리결과 [오류] 건이 존재합니다.\n처리결과 [오류]건은 연말정산에 반영되지 않으니 확인하여 주시기 바랍니다.\n\n"+err_Msg
			alert(err_Msg);
			return false;		
		} else {	
			err_Msg = "등록된 내용 중 처리결과 [오류] 건이 존재합니다.\n처리결과 [오류]건은 연말정산에 반영되지 않으니 확인하여 주시기 바랍니다.\n\n"+err_Msg+"부양가족 등록 화면으로 이동 하시겠습니까?";
	
			if (confirm(err_Msg)) {
				opener.form.Etc_Info.value = "Open";
				self.close();
			}
			return false;
		}
	}	
	//월세상세 제어 끝
	return true;
}
// 사업자등록번호 체크
function Regi_Check(Regi_Num) {

	var cdV = Regi_Num.replace("-","");
	var cdV = cdV.replace("-","");
	var calStr1 = "13713713", biVal = 0, tmpCal;
	var calLast = cdV.substring(9,10);
	
	if (cdV == "0000000000") {
		return false;	
	} else if (cdV == "000000000") { 
		return false;	
	}

	for (i=0; i < 8; i++) {
		biVal = biVal + (parseFloat(cdV.substring(i,i+1)) * parseFloat(calStr1.substring(i,i+1))) % 10;
	}

	tmpCal = parseFloat(cdV.substring(8,9)) * 5 + "0";
	chkVal = parseFloat(tmpCal.substring(0,1)) + parseFloat(tmpCal.substring(1,2));

	chkDigit = (10 - (biVal + chkVal) % 10) % 10;

	if (calLast != chkDigit) {
		return false;
	} else {
		return true;
	}

	return;
}
	
function afterDeleteData(){
	meUnload();
	//meDelete();
	SearchData();
	return true;
}

function afterSendData(){
	meUnload();			
	SearchData();
	return true;
}

function addComma(pay){
	var minus;
	var idx=0;
	pay = pay.replace(",","");
	if(pay.indexOf("-")==0 ){
		if(pay.length==1){
			pay=0;
			minus="";
		}else{
			pay=pay.replace("-","");
			minus="-";
		}
	}else{
		minus=""
	}
	arrRev = new Array();
	var lpay = '';
	pay = pay.toString();
	arr = pay.split('');

	for(i = arr.length; i > 0 ; i--){
	   arrRev[idx] = arr[i-1];

	   idx++;
	   if((idx%4 ==3) && (i != 1)){
	       arrRev[idx] = ',';
	       idx++;
	   }
	}
	for(i=arrRev.length; i>0; i--){
	   lpay += arrRev[i-1];
	}
	lpay = minus + lpay;
	return lpay;
}

function meUnload(){
		var openerPage = opener.location;
		var openerPageStr = openerPage.toString();
		var openerPageDim = openerPageStr.split("/");
		var openerPageName = openerPageDim[openerPageDim.length-1].split("?");

		var ActionUrl = openerPageName[0].toUpperCase();
		var ActionUrl = ActionUrl.replace(".ASP","_PROC.ASP");
		var ActionUrl = ActionUrl.replace(".HTML","_PROC.HTML");

		ActionUrl = ActionUrl + "?Open_Ref=human"
		opener.form.action=ActionUrl;
		opener.form.submit();
}
function meDelete(){
	//var openerPage = opener.location;
	//var openerPageStr = openerPage.toString();
	//var openerPageDim = openerPageStr.split("/");
	//var openerPageName = openerPageDim[openerPageDim.length-1].split("?");

	//var ActionUrl = openerPageName[0].toUpperCase();	
	//var ActionUrl = ActionUrl.replace(".ASP","_PROC.ASP");	
	//var ActionUrl = ActionUrl.replace(".HTML","_PROC.HTML");
	
	//ActionUrl = "fd11030_del.asp?cmpCd=<%=cmpCd%>&bsYr=<%=bsYr%>&empCd=<%=empCd%>";
	//location.href = "fd11348_del.asp?cmpCd=<%=cmpCd%>&bsYr=<%=bsYr%>&empCd=<%=empCd%>";
	//Human_Add.location.href="/FD11/FD11_YearBasicDataF.asp?cmpCd=<%=cmpCd%>&empCd=<%=empCd%>&bsYr=<%=bsYr%>"
	//return true;
	//opener.form.action=ActionUrl;
	//opener.form.submit();
}

function delComma(Amt){

	while(Amt.indexOf(",")!=-1){
			Amt= Amt.replace(",","");
	}

	return Amt;

}

function afterinitializeScreen(){
	var CONTRACT_YEAR_CHECK = "<%=CONTRACT_YEAR_CHECK%>";
	var BEFORE_HOUSEDEDU_YN = "<%=BEFORE_HOUSEDEDU_YN%>";			

	if ((CONTRACT_YEAR_CHECK == "Y_TEMP") && (BEFORE_HOUSEDEDU_YN  == "")) {	
		alert("기초자료 등록화면의 [주택자금공제] ==> [전년도 공제여부]를 선택 후 기초자료 등록화면의 저장 버튼을 클릭하시기 바랍니다.\n확인을 버튼을 클릭하시면 현재 보고있는 창이 닿친 후 기초자료등록 화면으로 이동합니다.");
		opener.document.form.Before_Housededu_Yn.focus();
		self.close();
	}
	
	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	//화면에서 디폴트로 5행(RowCnt_basic)의 입력행을 만들어 준다.
	//var Display_OffType = getValue("S1_DISPLAY_OFFTYPE");

	var RowCnt_basic = 5;
	var RowCnt = getCurrentRowCnt(2);
	var RowCnt2 = RowCnt_basic - parseInt(RowCnt);
	var RowCnt_focus = parseInt(RowCnt) + 1;

	if (RowCnt < RowCnt_basic) {	
		for(var kk = 1; kk <= RowCnt2; kk++) {
			BoraTable.RowInsert(2);
		}

		if(RowCnt == 1){
			//document.getElementById("S2_TROW"+"1"+"_DETAIL_GUBUN").focus();
		}else{
			document.getElementById("S2_TROW"+RowCnt_focus+"_DETAIL_GUBUN").focus();
		}
	}
	
	for(var i=1;i<=rcnt;i++){
		var Detail_Gubun = getFieldValue("S2_DETAIL_GUBUN",i);
		var e_file_yn = getFieldValue("S2_E_FILE_YN",i);
		
		if (e_file_yn == "Y"){
			document.getElementById("S2_TROW" + i + "_IDNMB").readOnly = true;
			document.getElementById("S2_TROW" + i + "_DETAIL_GUBUN").disabled = true;			
			document.getElementById("S2_TROW" + i + "_PAYMENT").readOnly = true;			
			document.getElementById("S2_TROW" + i + "_NTS_DATA_GUBUN").disabled = true;			
			//document.getElementById("S2_TROW" + i + "_APPLY_YN").disabled = true;			
			document.getElementById("S2_TROW" + i + "_PAYMENT").style.background = "#C0C0C0";	
			
			document.getElementById("S2_TROW" + i + "_INTEREST_METHOD").readOnly = true;	
			document.getElementById("S2_TROW" + i + "_REPAY_METHOD").readOnly = true;
			document.getElementById("S2_TROW" + i + "_LOAN_DATE").readOnly = true;
			document.getElementById("S2_TROW" + i + "_INTEREST_METHOD").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_REPAY_METHOD").style.background = "#C0C0C0";							document.getElementById("S2_TROW" + i + "_LOAN_DATE").style.background = "#C0C0C0";
		}else{
			if ((Detail_Gubun == "A010") || (Detail_Gubun == "A015") || (Detail_Gubun == "A020")) {
				document.getElementById("S2_TROW" + i + "_INTEREST_METHOD").readOnly = true;	
				document.getElementById("S2_TROW" + i + "_REPAY_METHOD").readOnly = true;
				document.getElementById("S2_TROW" + i + "_LOAN_DATE").readOnly = true;
				document.getElementById("S2_TROW" + i + "_INTEREST_METHOD").style.background = "#C0C0C0";
				document.getElementById("S2_TROW" + i + "_REPAY_METHOD").style.background = "#C0C0C0";				document.getElementById("S2_TROW" + i + "_LOAN_DATE").style.background = "#C0C0C0";	
			}

		}
	}

//월세상세 제어시작 20141030유준상추가=======================================================================================================================
	var CONTRACT_YEAR_CHECK = "<%=CONTRACT_YEAR_CHECK%>";
	var BEFORE_HOUSEDEDU_YN = "<%=BEFORE_HOUSEDEDU_YN%>";			

	if ((CONTRACT_YEAR_CHECK == "Y_TEMP") && (BEFORE_HOUSEDEDU_YN  == "")) {	
		alert("기초자료 등록화면의 [주택자금공제] ==> [전년도 공제여부]를 선택 후 기초자료 등록화면의 저장 버튼을 클릭하시기 바랍니다.\n확인을 버튼을 클릭하시면 현재 보고있는 창이 닿친 후 기초자료등록 화면으로 이동합니다.");
		opener.document.form.Before_Housededu_Yn.focus();
		self.close();
	}
	
	var rcnt = BoraScreen.getScreenInfo(4, "record_counter");
	//alert(rcnt);
	//데이터 있는것뿌려줌
	for(var i=1;i<=rcnt;i++){
		var Detail_Gubun = getFieldValue("S4_DETAIL_GUBUN",i);
		//var e_file_yn = getFieldValue("S4_E_FILE_YN",i);		
		

		if (Detail_Gubun == "A020"){
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_OWNER").readOnly = true;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_OWNER").style.background = "#C0C0C0";	
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_JUMINNO").readOnly = true;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_JUMINNO").style.background = "#C0C0C0";	
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT").readOnly = true;			
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT").style.background = "#C0C0C0";	
			
			document.getElementById("S4_TROW" + i + "_DETAIL_GUBUN").disabled = true;	
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_RATE").readonly = true;	
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_RATE").style.background = "#C0C0C0";	
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_PROFIT").readonly = true;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_PROFIT").style.background = "#C0C0C0";	
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_SDATE").readOnly = true;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_SDATE").style.background = "#C0C0C0";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_EDATE").readOnly = true;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_EDATE").style.background = "#C0C0C0";

			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_OWNER1").readOnly = false;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_OWNER1").style.background = "#ffffff";	
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_JUMINNO1").readOnly = false;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_JUMINNO1").style.background = "#ffffff";	
			//document.getElementById("S4_TROW" + i + "_DETAIL_GUBUN").disabled = false;			
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT1").readOnly = true;			
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT1").style.background = "#C0C0C0";	
			
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT11").readOnly = false;			
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT11").style.background = "#ffffff";	
			
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_SDATE1").readOnly = false;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_SDATE1").style.background = "#ffffff";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_EDATE1").readOnly = false;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_EDATE1").style.background = "#ffffff";
			document.getElementById("S4_TROW" + i + "_HOUSE_KIND").readOnly = true;
			document.getElementById("S4_TROW" + i + "_HOUSE_KIND").style.background = "#C0C0C0";
			document.getElementById("S4_TROW" + i + "_HOUSE_AREA").readOnly = false;
			document.getElementById("S4_TROW" + i + "_HOUSE_AREA").style.background = "#C0C0C0";
			//document.getElementById("S4_TROW" + i + "_NTS_DATA_GUBUN").disabled = true;			
			//document.getElementById("S4_TROW" + i + "_APPLY_YN").disabled = true;			

		}else if (Detail_Gubun == "A015"){
			document.getElementById("S4_TROW" +i+ "_HOUSE_DEDU_OWNER").readOnly = false;
			document.getElementById("S4_TROW" +i+ "_HOUSE_DEDU_OWNER").style.background = "#ffffff";	
			document.getElementById("S4_TROW" +i+ "_HOUSE_DEDU_JUMINNO").readOnly = false;
			document.getElementById("S4_TROW" +i+ "_HOUSE_DEDU_JUMINNO").style.background = "#ffffff";	
			document.getElementById("S4_TROW" +i+ "_HOUSE_DEDU_AMT").readOnly = false;			
			document.getElementById("S4_TROW" +i+ "_HOUSE_DEDU_AMT").style.background = "#ffffff";	
			
			document.getElementById("S4_TROW" +i+ "_DETAIL_GUBUN").disabled = false;	
			document.getElementById("S4_TROW" +i+ "_HOUSE_DEDU_RATE").readonly = false;	
			document.getElementById("S4_TROW" +i+ "_HOUSE_DEDU_RATE").style.background = "#ffffff";	
			document.getElementById("S4_TROW" +i+ "_HOUSE_DEDU_PROFIT").readonly = false;
			document.getElementById("S4_TROW" +i+ "_HOUSE_DEDU_PROFIT").style.background = "#ffffff";	
			document.getElementById("S4_TROW" +i+ "_HOUSE_DEDU_SDATE").readOnly = false;
			document.getElementById("S4_TROW" +i+ "_HOUSE_DEDU_SDATE").style.background = "#ffffff";
			document.getElementById("S4_TROW" +i+ "_HOUSE_DEDU_EDATE").readOnly = false;
			document.getElementById("S4_TROW" +i+ "_HOUSE_DEDU_EDATE").style.background = "#ffffff";

			document.getElementById("S4_TROW" +i+ "_HOUSE_DEDU_OWNER1").readOnly = false;
			document.getElementById("S4_TROW" +i+ "_HOUSE_DEDU_OWNER1").style.background = "#ffffff";	
			document.getElementById("S4_TROW" +i+ "_HOUSE_DEDU_JUMINNO1").readOnly = false;
			document.getElementById("S4_TROW" +i+ "_HOUSE_DEDU_JUMINNO1").style.background = "#ffffff";	
			//document.getElementById("S4_TROW" +i+ "_DETAIL_GUBUN").disabled = false;			
			document.getElementById("S4_TROW" +i+ "_HOUSE_DEDU_AMT1").readOnly = false;			
			document.getElementById("S4_TROW" +i+ "_HOUSE_DEDU_AMT1").style.background = "#ffffff";	
			
			document.getElementById("S4_TROW" +i+ "_HOUSE_DEDU_AMT11").readOnly = true;			
			document.getElementById("S4_TROW" +i+ "_HOUSE_DEDU_AMT11").style.background = "#C0C0C0";	
			
			document.getElementById("S4_TROW" +i+ "_HOUSE_DEDU_SDATE1").readOnly = false;
			document.getElementById("S4_TROW" +i+ "_HOUSE_DEDU_SDATE1").style.background = "#ffffff";
			document.getElementById("S4_TROW" +i+ "_HOUSE_DEDU_EDATE1").readOnly = false;
			document.getElementById("S4_TROW" +i+ "_HOUSE_DEDU_EDATE1").style.background = "#ffffff";
			//document.getElementById("S4_TROW" +i+ "_NTS_DATA_GUBUN").disabled = true;			
			//document.getElementById("S4_TROW" +i+ "_APPLY_YN").disabled = true;			
		}else{

		}
	}

		var RowCnt_basic = 4;
		var RowCnt = getCurrentRowCnt(4);
		var RowCnt2 = RowCnt_basic - parseInt(RowCnt);
		var RowCnt_focus = parseInt(RowCnt) + 1;
		if (RowCnt < RowCnt_basic) {	
			for(var kk = 1; kk <= RowCnt2; kk++) {
				BoraTable.RowInsert(4);
			}

			document.getElementById("S4_TROW" + RowCnt_focus + "_HOUSE_DEDU_OWNER").readOnly = false;	
			document.getElementById("S4_TROW" + RowCnt_focus + "_HOUSE_DEDU_OWNER").style.background = "#ffffff";
			document.getElementById("S4_TROW" + RowCnt_focus + "_HOUSE_DEDU_JUMINNO").readOnly = false;
			document.getElementById("S4_TROW" + RowCnt_focus + "_HOUSE_DEDU_JUMINNO").style.background = "#ffffff";
			document.getElementById("S4_TROW" + RowCnt_focus + "_HOUSE_DEDU_SDATE").readOnly = false;
			document.getElementById("S4_TROW" + RowCnt_focus + "_HOUSE_DEDU_SDATE").style.background = "#ffffff";
			document.getElementById("S4_TROW" + RowCnt_focus + "_HOUSE_DEDU_EDATE").readOnly = false;
			document.getElementById("S4_TROW" + RowCnt_focus + "_HOUSE_DEDU_EDATE").style.background = "#ffffff";
			document.getElementById("S4_TROW" + RowCnt_focus + "_HOUSE_DEDU_RATE").readOnly = false;
			document.getElementById("S4_TROW" + RowCnt_focus + "_HOUSE_DEDU_RATE").style.background = "#ffffff";
			document.getElementById("S4_TROW" + RowCnt_focus + "_HOUSE_DEDU_AMT").readOnly = false;
			document.getElementById("S4_TROW" + RowCnt_focus + "_HOUSE_DEDU_AMT").style.background = "#ffffff";
			document.getElementById("S4_TROW" + RowCnt_focus + "_HOUSE_DEDU_PROFIT").readOnly = false;
			document.getElementById("S4_TROW" + RowCnt_focus + "_HOUSE_DEDU_PROFIT").style.background = "#ffffff";
			document.getElementById("S4_TROW" + RowCnt_focus + "_HOUSE_DEDU_TOT").readOnly = false;
			document.getElementById("S4_TROW" + RowCnt_focus + "_HOUSE_DEDU_TOT").style.background = "#ffffff";

			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT1").readOnly = false;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT1").style.background = "#ffffff";
			if(RowCnt == 1){
				document.getElementById("S4_TROW"+"1"+"_HOUSE_DEDU_OWNER").focus();
			}else{
				document.getElementById("S4_TROW"+RowCnt_focus+"_HOUSE_DEDU_OWNER").focus();
			}
		}else{
			return;
		}

//월세 상세제어 끝
	return;
}

function afterRowInsert() {

	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	document.getElementById("S2_TROW"+rcnt+"_MODIFY_YN").innerHTML = "<img border=0 src=../images/Modify_btn2.gif>"

	//document.getElementById("S2_TROW" + rcnt + "_DETAIL_GUBUN").style.background = "#FFFFFF";
	document.getElementById("S2_TROW" + rcnt + "_PAYMENT").style.background = "#FFFFFF";
	document.getElementById("S2_TROW" + rcnt + "_LOAN_DATE").style.background = "#FFFFFF";
	//document.getElementById("S2_TROW" + rcnt + "_NTS_DATA_GUBUN").style.background = "#FFFFFF";

}

//주민번호 체크
/*--------------------------------------------------정정내역 스크립트-------------------------------------------------------*/

function BatchProcess(Gubun) {

	if ( Gubun == "Delete" && confirm("정정내역을 삭제하시겠습니까?") == true) {

			var BoraData = new DataDictionary("G_FD06010_A001");

			BoraData.sheet = "1";
			BoraData.controltype = "F";

			BoraData.addPara("CMPCD",getValue("S1_CMPCD"));
			BoraData.addPara("BSYR",getValue("S3_BSYR"));
			BoraData.addPara("EMPCD",getValue("S3_EMPCD"));
			BoraData.addPara("PROGRAM_NAME","FD06013");
			BoraData.addPara("WORKER","<%=BORAUSERID%>");

			var DataValue = SelectData(BoraData);

			var ReturnMessage = SelectValue(DataValue,"RETURNMESSAGE");

			alert(ReturnMessage);
			SearchData();

	}

}

function CHANGE_WORKER(){

	var fieldName = event.srcElement.name;
	var fieldLen = fieldName.length;
	var changeField = "S3_WORKER_" + fieldName.substring(8,fieldLen);

	setValue(changeField, "<%=SESSION("USER_ID")%>");

}

function after_EditSendData(){

	var BoraData = new DataDictionary("G_FD06010_A001");

	BoraData.sheet = "1";
	BoraData.controltype = "F";

	BoraData.addPara("CMPCD",getValue("S1_CMPCD"));
	BoraData.addPara("BSYR",getValue("S3_BSYR"));
	BoraData.addPara("EMPCD",getValue("S3_EMPCD"));
	BoraData.addPara("PROGRAM_NAME","FD14314");
	BoraData.addPara("WORKER","<%=BORAUSERID%>");

	var DataValue = SelectData(BoraData);
}
function CHANGE_DATA4(){
	var Chk_Rslt_Yn1 = "<%=Chk_Rslt_Yn1%>";
	var Chk_Rslt_Yn2 = "<%=Chk_Rslt_Yn2%>";
	var Chk_Rslt_Yn3 = "<%=Chk_Rslt_Yn3%>";
	var Chk_Rslt_Yn4 = "<%=Chk_Rslt_Yn4%>";
	var Chk_Rslt_Yn5 = "<%=Chk_Rslt_Yn5%>";
	var Chk_Rslt_Yn6 = "<%=Chk_Rslt_Yn6%>";
	var Chk_Rslt_Yn7 = "<%=Chk_Rslt_Yn7%>";

	var ele = event.srcElement;
	var i = BoraScreen.getRowCnt(ele.id);
	//var e_file_yn = getValue("S4_E_FILE_YN");		
	var Detail_Gubun = getFieldValue("S4_DETAIL_GUBUN",i);
	
	//if (e_file_yn != "Y"){
		if ((Detail_Gubun == "A015")) {
//			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_OWNER1").readOnly = true;	
//			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_OWNER1").style.background = "#C0C0C0";
//			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_JUMINNO1").readOnly = true;
//			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_JUMINNO1").style.background = "#C0C0C0";
//			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_SDATE1").readOnly = true;
//			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_SDATE1").style.background = "#C0C0C0";
//			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_EDATE1").readOnly = true;
//			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_EDATE1").style.background = "#C0C0C0";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT11").readOnly = true;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT11").style.background = "#C0C0C0";
			
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_OWNER").readOnly = false;	
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_OWNER").style.background = "#ffffff";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_JUMINNO").readOnly = false;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_JUMINNO").style.background = "#ffffff";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_SDATE").readOnly = false;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_SDATE").style.background = "#ffffff";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_EDATE").readOnly = false;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_EDATE").style.background = "#ffffff";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_RATE").readOnly = false;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_RATE").style.background = "#ffffff";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT").readOnly = false;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT").style.background = "#ffffff";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_PROFIT").readOnly = false;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_PROFIT").style.background = "#ffffff";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_TOT").readOnly = false;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_TOT").style.background = "#ffffff";

			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT1").readOnly = false;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT1").style.background = "#ffffff";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_OWNER").focus();
		} else {
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_OWNER").readOnly = true;	
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_OWNER").style.background = "#C0C0C0";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_JUMINNO").readOnly = true;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_JUMINNO").style.background = "#C0C0C0";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_SDATE").readOnly = true;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_SDATE").style.background = "#C0C0C0";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_EDATE").readOnly = true;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_EDATE").style.background = "#C0C0C0";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_RATE").readOnly = true;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_RATE").style.background = "#C0C0C0";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT").readOnly = true;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT").style.background = "#C0C0C0";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT1").readOnly = true;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT1").style.background = "#C0C0C0";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_PROFIT").readOnly = true;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_PROFIT").style.background = "#C0C0C0";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_TOT").readOnly = true;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_TOT").style.background = "#C0C0C0";
			
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_OWNER1").readOnly = false;	
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_OWNER1").style.background = "#ffffff";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_JUMINNO1").readOnly = false;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_JUMINNO1").style.background = "#ffffff";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_SDATE1").readOnly = false;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_SDATE1").style.background = "#ffffff";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_EDATE1").readOnly = false;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_EDATE1").style.background = "#ffffff";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT11").readOnly = false;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT11").style.background = "#ffffff";
			
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_OWNER1").focus();

		}
	//}
//20140206 전진우 주석처리
//	if (((Detail_Gubun == "A010") && (Chk_Rslt_Yn1 == "N")) || ((Detail_Gubun == "A015") && (Chk_Rslt_Yn1 == "N")) || ((Detail_Gubun == "A020") && (Chk_Rslt_Yn2 == "N")) || ((Detail_Gubun == "A030") && (Chk_Rslt_Yn3 == "N")) || ((Detail_Gubun == "A040") && (Chk_Rslt_Yn3 == "N")) || ((Detail_Gubun == "A050") && (Chk_Rslt_Yn3 == "N"))) {
//		alert("공제대상이 아닙니다. 주택자격확인서 내역을 확인하시기 바랍니다.");
//		document.getElementById("S4_TROW" + i + "_DETAIL_GUBUN").value = "";
//		document.getElementById("S4_TROW" + i + "_DETAIL_GUBUN").focus();
//		return false;
//	}
	
}
function CALCU_PROFIT() {
	var ele = event.srcElement;
	var i = BoraScreen.getRowCnt(ele.id);
	//var res = eval(document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_RATE").value) * eval(document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT").value) / 100;	
	
	if (document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_PROFIT").value!="")
	{
	var res = parseInt(delComma(document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_PROFIT").value));
	} else {
	var res=0;
	}
	if (document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT").value!="")
	{
	var amt = parseInt(delComma(document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT").value));
	} else {
	var amt=0;
	}
	document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_TOT").value = res + amt;
}

function CHANGE_DATA(){
	var Chk_Rslt_Yn1 = "<%=Chk_Rslt_Yn1%>";
	var Chk_Rslt_Yn2 = "<%=Chk_Rslt_Yn2%>";
	var Chk_Rslt_Yn3 = "<%=Chk_Rslt_Yn3%>";
	var Chk_Rslt_Yn4 = "<%=Chk_Rslt_Yn4%>";
	var Chk_Rslt_Yn5 = "<%=Chk_Rslt_Yn5%>";
	var Chk_Rslt_Yn6 = "<%=Chk_Rslt_Yn6%>";
	var Chk_Rslt_Yn7 = "<%=Chk_Rslt_Yn7%>";

	var ele = event.srcElement;
	var i = BoraScreen.getRowCnt(ele.id);
	var e_file_yn = getValue("S2_E_FILE_YN");		
	var Detail_Gubun = getFieldValue("S2_DETAIL_GUBUN",i);
	
	if (e_file_yn != "Y"){
		if ((Detail_Gubun == "A010") || (Detail_Gubun == "A015") || (Detail_Gubun == "A020")) {
			document.getElementById("S2_TROW" + i + "_INTEREST_METHOD").disabled = true;	
			document.getElementById("S2_TROW" + i + "_REPAY_METHOD").disabled = true;
			document.getElementById("S2_TROW" + i + "_LOAN_DATE").value = "";
			document.getElementById("S2_TROW" + i + "_INTEREST_METHOD").value = "";
			document.getElementById("S2_TROW" + i + "_REPAY_METHOD").value = "";			
			document.getElementById("S2_TROW" + i + "_LOAN_DATE").readOnly = true;
			document.getElementById("S2_TROW" + i + "_LOAN_DATE").style.background = "#C0C0C0";
		} else {
			document.getElementById("S2_TROW" + i + "_INTEREST_METHOD").disabled = false;	
			document.getElementById("S2_TROW" + i + "_REPAY_METHOD").disabled = false;
			document.getElementById("S2_TROW" + i + "_LOAN_DATE").value = "";
			document.getElementById("S2_TROW" + i + "_INTEREST_METHOD").value = "";
			document.getElementById("S2_TROW" + i + "_REPAY_METHOD").value = "";			
			document.getElementById("S2_TROW" + i + "_LOAN_DATE").readOnly = false;
			document.getElementById("S2_TROW" + i + "_LOAN_DATE").style.background = "#FFFFFF";
		}
	}
/*
	if (((Detail_Gubun == "A010") && (Chk_Rslt_Yn1 == "N")) || ((Detail_Gubun == "A015") && (Chk_Rslt_Yn1 == "N")) || ((Detail_Gubun == "A020") && (Chk_Rslt_Yn2 == "N")) || ((Detail_Gubun == "A030") && (Chk_Rslt_Yn3 == "N")) || ((Detail_Gubun == "A040") && (Chk_Rslt_Yn3 == "N")) || ((Detail_Gubun == "A050") && (Chk_Rslt_Yn3 == "N"))) {
		alert("공제대상이 아닙니다. 주택자격확인서 내역을 확인하시기 바랍니다.");
		document.getElementById("S2_TROW" + i + "_DETAIL_GUBUN").value = "";
		document.getElementById("S2_TROW" + i + "_DETAIL_GUBUN").focus();
		return false;
	}
	*/
	//if (Detail_Gubun == "A015" || Detail_Gubun == "A020")
	//{
	//	if (confirm("주택임차차입금(개인) , 월세액의 경우는 세부정보를\n입력하여야 합니다.\n\n확인버튼을 클릭하시고 세부정보를 입력하시기 바랍니다."))
	//	{
	//		Houseinfo_Add(Detail_Gubun);
	//	} else {
		//searchData();
	//	return false;
	//	}
	//}
}

function Houseinfo_Add(val){
	//ur = "FD11_YearHouseDeduinfo.asp?bsYr=<%=bsYr%>&empCd=<%=empCd%>&cmpCd=<%=cmpCd%>";
	 //alert(SendData());
	 //if (beforeSendData()==false)
	 //{
	 //return false;
	 //} else {
		//SendData();
		ur = "FD14348.asp?bsYr=<%=bsYr%>&empCd=<%=empCd%>&cmpCd=<%=cmpCd%>&detail_gubun="+val;
		noticeWindow=window.open(ur,"Human_Add","width=1410,height=500,top=10,left=120,scrollbars=yes,center=yes,border=thin,help=no,status=yes,toolbar=no");
		noticeWindow.focus();
	 //}
}
function SendDataClose(){
	//ur = "FD11_YearHouseDeduinfo.asp?bsYr=<%=bsYr%>&empCd=<%=empCd%>&cmpCd=<%=cmpCd%>";
	 //alert(SendData());
	 if (beforeSendData()==false)
	 {
	 } else {
		SendData();
		meUnload();
		self.close();
	 }
	 return false;
}

</script>
<%
	sDef = " Select  "
	sDef = sDef & " isnull(sum(case when detail_gubun='A015' then isnull(house_dedu_amt,0)+isnull(house_dedu_profit,0) else 0 end),0) as a015_amt,"
	sDef = sDef & " isnull(sum(case when detail_gubun='A020' then isnull(house_dedu_amt11,0) else 0 end),0) as a020_amt"
	sDef = sDef & " from TB6804 where cmpCd='"&cmpCd&"' and empCd='"&empCd&"' and bsYr='"&bsYr&"' and detail_gubun in ('A015','A020')" 

		Set Rs = Dbcon.Execute (sDef)
		
		If Not (Rs.EOF and Rs.BOF) Then
			a015_amt = Rs("a015_amt")
			a020_amt = Rs("a020_amt")
			Else
			a015_amt=0
			a020_amt=0
		End If 
		
		Rs.Close
	
	sDef = " Select  "
	sDef = sDef & " isnull(sum(case when DATA_GUBUN='A050' and  detail_gubun='A015' then isnull(payment,0) else 0 end),0) as a015_amt1,"
	sDef = sDef & " isnull(sum(case when DATA_GUBUN='A050' and detail_gubun='A020' then isnull(payment,0) else 0 end),0) as a020_amt1"
	sDef = sDef & " from TB6027 where cmpCd='"&cmpCd&"' and empCd='"&empCd&"' and bsYr='"&bsYr&"' and detail_gubun in ('A015','A020')" 

		Set Rs = Dbcon.Execute (sDef)
		
		If Not (Rs.EOF and Rs.BOF) Then
			a015_amt1 = Rs("a015_amt1")
			a020_amt1 = Rs("a020_amt1")
			Else
			a015_amt1=0
			a020_amt1=0
		End If 
		
		Rs.Close
	
	sDef = ""
	sDef = sDef & " SELECT	 ''					AS BORA_CONFIRM		"
	sDef = sDef & "			,''					AS BORA_MODE		"
	sDef = sDef & "			,1					AS BORA_SER			"
	sDef = sDef & "			,'"& CMPCD &"'	AS CMPCD			"
	sDef = sDef & "			,'"& BSYR &"'	AS BSYR		"
	sDef = sDef & "			,'"& EMPCD &"'		AS EMPCD			"
	sDef = sDef & "			,'"& SEARCH_GUBUN &"'	AS SEARCH_GUBUN "

	'각 금액별 합계금액 보여줌 -이웅-
	sDef = sDef & "			,DBO.F_GET_NTS_AMT('"& CMPCD &"','"& EMPCD &"','"& BSYR &"','A080','A010','A050')		AS ETC_AMT	"
	sDef = sDef & "			,DBO.F_GET_NTS_AMT('"& CMPCD &"','"& EMPCD &"','"& BSYR &"','A080','A020','A050')		AS NTS_AMT	"

	Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly
'response.write "**" & a015_amt & "&&" & a015_amt1
%>
<BODY BGCOLOR="#FFFFFF" onLoad="initializeScreen();">
<div style="display:none">
<%=BoraGetTag(Rs,"BORA_CONFIRM",1)%>
<%=BoraGetTag(Rs,"BORA_MODE",1)%>
<%=BoraGetTag(Rs,"BORA_SER",1)%>
<%=BoraGetTag(Rs,"CMPCD",1)%>
<%=BoraGetTag(Rs,"BSYR",1)%>
<%=BoraGetTag(Rs,"EMPCD",1)%>
</div>
<div CLASS="BUTTON_DIV">
<form name="form" method="post" action="FD14314.asp">
<input type="hidden" name="cmpCd" value="<%=cmpCd%>">
<input type="hidden" name="empCd" value="<%=empCd%>">
<input type="hidden" name="bsYr" value="<%=bsYr%>">
</form>
<table width=100%>
	<TR>
		<% 'If AP_RECV_DATE < Left(Now(),10) AND UCASE(LEFT(Session("User_Id"),7)) = "PAYCALL" Then %>
		<!--
		<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL"><%=BoraGetLabel("SEARCH_GUBUN",1)%><%=BoraGetTag(Rs,"SEARCH_GUBUN",1)%>
			<Input type="button" HIDEFOCUS="true" TABINDEX=9999 value="조회" id=SEARCH_BTN	class="SEARCH_BTN" name=SEARCH_BTN ACCESSKEY="Q" Onclick="javascript:SearchData();">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
		</TD>
		-->
		<% 'Else %>
		<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL"><%=BoraGetLabel("SEARCH_GUBUN",1)%><%=BoraGetTag(Rs,"SEARCH_GUBUN",1)%>
			<Input type="button" HIDEFOCUS="true" TABINDEX=9999 value="조회" id=SEARCH_BTN	class="SEARCH_BTN" name=SEARCH_BTN ACCESSKEY="Q" Onclick="javascript:SearchData();">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="행추가" id=ADDROW_BTN class="ADDROW_BTN" name=ADDROW_BTN ACCESSKEY="A" Onclick="BoraTable.RowInsert(2);">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="저장" id=SAVE_BTN class="SAVE_BTN" name=SAVE_BTN ACCESSKEY="S" Onclick='javascript:SendData();'>
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="삭제" id=DEL_BTN class="DEL_BTN" name=DEL_BTN ACCESSKEY="D" Onclick='javascript:DeleteData();'>
<%If cLng(a015_amt) <> cLng(a015_amt1) then%>
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:alert("주택임차차입금(개인대출) 세부입력을\n\n입력하지 않았거나,\n\n주택자금소득공제 화면과 세부입력 화면의 \n\n금액이 다르오니 확인하시기 바랍니다.");' >
				<%Else%>
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
<%End if%>
		</TD>
		<% 'End If %>
	</TR>
	<!--<TR>
		<TD align="left">
			<font color="blue">※삭제 시에는 항목의 맨 앞에 "V" 체크 표기 되어야만 합니다.<br>
							   ※주택자금소득공제 등록은 본인에 한해서만 등록 할 수 있습니다.<br>
							   ※주민번호 입력란을 더블클릭하시면 등록된 대상자를 선택하실 수 있습니다.<br>
			</font>
			<font color="red">
							   ※주민번호가 공란인 자료는 본인 및 부양가족등록에 먼저 등록 하셔야 합니다.<br>
					           ※2012년도 미근로기간에 납입(사용)한 금액과 기타(회사지원 등)금액은 해당 제외금액 항목에 입력하여 주시기 바랍니다.<br>
		   </font>
		</td>
	</TR>-->
	<TR>
		<TD align="left">
			<font color="blue">※삭제 시에는 항목의 맨 앞에 "V" 체크 표기 되어야만 합니다.<br>									   
							   ※주택자금소득공제 등록은 본인에 한해서만 등록 할 수 있습니다.<br>
							   ※주민번호 입력란을 더블클릭하시면 등록된 대상자를 선택하실 수 있습니다.<br>
			</font>
			<font color="red">									   
							   <!--※주민번호가 공란인 자료는 본인 및 부양가족등록에 먼저 등록 하셔야 합니다.<br>-->
							   ※처리결과가 "오류" 및 "공백"인 금액은 소득세액공제신고서 출력 및 연말정산에 반영되지 않습니다. 오류내역을 확인하여 주시기 바랍니다.<br>									   									   												   
							   ※국세청 전자파일 가져오기로 저장하신 금액은 수정이 불가 합니다.<br>
							   ※2014년도 미근로기간에 납입(사용)한 금액과 기타(회사지원 등)금액은 해당 제외금액 항목에 입력하여 주시기 바랍니다.<br>
							   <font color="red"><b>※주택임차차입금(개인대출)의 소득공제가 있는 경우 세부내역을 반드시 입력하시기 바랍니다.</b></font><br><br>
		   </font>							
		</td>
	</TR>	
</TABLE>
</div>
<br>
<div align="center" ID="S1">
	<TABLE CLASS="BORAWRITETABLE">
		<TR>
			<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:25%"><%=BoraGetLabel("ETC_AMT",1)%></TD>
			<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:25%;TEXT-ALIGN:CENTER;"><%=BoraGetTag(Rs,"ETC_AMT",1)%></TD>
			<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:25%"><%=BoraGetLabel("NTS_AMT",1)%></TD>
			<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:25%;TEXT-ALIGN:CENTER;"><%=BoraGetTag(Rs,"NTS_AMT",1)%></TD>
		</TR>
	</TABLE>
</div><br>
<div align="center" ID="S2">
	<%

		sDef = ""
		sDef = sDef & " SELECT"
		sDef = sDef & "			 A.CMPCD									AS CMPCD				"
		sDef = sDef & "			,A.EMPCD									AS EMPCD				"
		sDef = sDef & "			,A.BSYR								AS BSYR			"
		sDef = sDef & "			,A.IDX										AS IDX					"
		sDef = sDef & "			,ISNULL(A.DATA_GUBUN,'')					AS DATA_GUBUN			"
		sDef = sDef & "			,ISNULL(A.DETAIL_GUBUN,'')					AS DETAIL_GUBUN			"
		sDef = sDef & "			,ISNULL(A.PAYMENT,0)						AS PAYMENT				"
		sDef = sDef & "			,ISNULL(A.DEDU_AMT,0)						AS DEDU_AMT				"
		sDef = sDef & "			,ISNULL(A.EXCEPTION_AMT1,0)					AS EXCEPTION_AMT1		"

		'주민등록번호,성명 추가 - 이웅 -2010.12.21-
		sDef = sDef & "			,COMMON.DBO.F_GET_DECRYPT_JUMINNO_OLD_BACKUP(ISNULL(B.IDNMB,''),'A010')			AS IDNMB		"
		sDef = sDef & "			,ISNULL(B.NMKRN,'')						AS NMKRN				"
		sDef = sDef & "			,A.TAX_DEDU_NUM								AS TAX_DEDU_NUM			"

		'전자파일,반영여부 추가 -이웅--2010.12.21-
		sDef = sDef & "			,ISNULL(A.E_FILE_YN,'')						AS E_FILE_YN			"

		sDef = sDef & "			,ISNULL(A.NTS_DATA_GUBUN,'')				AS NTS_DATA_GUBUN		"

		'원본금액,입력금액 추가 -이웅-2010.12.27-
		sDef = sDef & "			,ISNULL(A.E_PAYMENT,0)						AS E_PAYMENT			"
		sDef = sDef & "			,ISNULL(A.I_PAYMENT,0)						AS I_PAYMENT			"
		sDef = sDef & "			,ISNULL(A.PAYMENT_EXC_1,0)					AS PAYMENT_EXC_1		"
		sDef = sDef & "			,ISNULL(A.PAYMENT_EXC_2,0)					AS PAYMENT_EXC_2		"

		sDef = sDef & "			,CASE 	WHEN ISNULL(A.I_PAYMENT,0) <> ISNULL(A.PAYMENT,0) - ISNULL(A.PAYMENT_EXC_1,0) - ISNULL(A.PAYMENT_EXC_2,0) THEN '<img border=0 src=../images/Modify_btn.gif>'					"
		sDef = sDef & "			 ELSE 	'<img border=0 src=../images/Modify_btn2.gif>' END AS	MODIFY_YN	"
		
		sDef = sDef & "			,ISNULL(A.LOAN_DATE,'')						AS LOAN_DATE			"
		sDef = sDef & "			,ISNULL(A.INTEREST_METHOD,'')				AS INTEREST_METHOD		"
		sDef = sDef & "			,ISNULL(A.REPAY_METHOD,'')					AS REPAY_METHOD			"

		sDef = sDef & " FROM	TB6027 A							"

		sDef = sDef & " 		LEFT OUTER JOIN TB6004 B ON ( A.CMPCD = B.CMPCD AND A.EMPCD = B.EMPCD AND A.BSYR = B.BSYR AND A.TAX_DEDU_NUM = B.NUM )"

		sDef = sDef & " WHERE										"
		sDef = sDef & "			1 = 1								"

		sDef = sDef & "			AND A.CMPCD = '"& CMPCD &"'	"
		sDef = sDef & "			AND A.EMPCD = '"& EMPCD &"'"
		sDef = sDef & "			AND A.BSYR = '"& BSYR &"'	"
		sDef = sDef & "			AND A.DATA_GUBUN = 'A050'			"
		sDef = sDef & "			AND A.DETAIL_GUBUN <> 'A020'		"
		sDef = sDef & "			AND (													"
		sDef = sDef & "					('"& SEARCH_GUBUN &"' = 'A001' AND 1 = 1 )		"
		sDef = sDef & "					OR 												"
		sDef = sDef & "					('"& SEARCH_GUBUN &"' = 'A002' AND ISNULL(A.I_PAYMENT,0) <> ISNULL(A.PAYMENT,0) - ISNULL(A.PAYMENT_EXC_1,0) - ISNULL(A.PAYMENT_EXC_2,0))	"
		sDef = sDef & "				)																"

		sDef = sDef & "	ORDER BY A.E_FILE_YN 						"
		sDef = sDef & "			,A.TAX_DEDU_NUM 					"

		call BoraDetailSheetGen	(sDef, BoraInit, 30, 2)

	%>
</div>
<BR>
<div CLASS="BUTTON_DIV">
	<table width=100%>
		<TR>
			<% If AP_RECV_DATE < Left(Now(),10) AND UCASE(LEFT(Session("User_Id"),7)) = "PAYCALL" Then %>
			<TD align="right">
				<Input type="button" HIDEFOCUS="true" TABINDEX=9999 value="조회" id=SEARCH_BTN	class="SEARCH_BTN" name=SEARCH_BTN ACCESSKEY="Q" Onclick="javascript:SearchData();">
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
			</TD>
			<% Else %>
			<TD align="right">
				<%'	If HOUSE_DEDU_ITEM11 = "Y" or  HOUSE_DEDU_ITEM12 = "Y"  or  HOUSE_DEDU_ITEM13 = "Y" Then  %>
				<!--<img src="/images/btn_month_amt.gif" style="cursor:hand;" Onclick="javascript:Houseinfo_Add();">-->
				<!--<Input type="button" HIDEFOCUS="true" tabindex=9999 value="월세/주택임차차입금(개인대출) 세부입력" id=SEARCH_BTN	class="SAVE_BTN" name=SAVE_BTN Onclick="javascript:Houseinfo_Add();">-->
<%'else%>
				<!--<img src="/images/btn_month_amt.gif" style="cursor:hand;" Onclick="javascript:alert('주택자격확인서에 체크항목이 없습니다.');">-->
				<!--<Input type="button" HIDEFOCUS="true" tabindex=9999 value="월세/주택임차차입금(개인대출) 세부입력" id=SEARCH_BTN	class="SAVE_BTN" name=SAVE_BTN Onclick="javascript:alert('주택자격확인서에 체크항목이 없습니다.');">-->
<%'End if%>
				<img src="/images/Btn_Year_Query.gif" style="cursor:hand;" Onclick="javascript:SearchData();">
				<img src="/images/Btn_Year_Add.gif" style="cursor:hand;" Onclick="BoraTable.RowInsert(2);">
<%If cLng(a015_amt) <> cLng(a015_amt1) then%>
				<img src="/images/Btn_Year_Save.gif" style="cursor:hand;" Onclick='javascript:SendData();'>
<%Else If  cLng(a020_amt) <> cLng(a020_amt1) then%>
				<img src="/images/Btn_Year_Save.gif" style="cursor:hand;" Onclick='javascript:SendData();'>
<%Else%>
				<img src="/images/Btn_Year_Save.gif" style="cursor:hand;" Onclick='javascript:SendData();'>
<%End if%>
<%End if%>
				<img src="/images/Btn_Year_Delete.gif" style="cursor:hand;" Onclick='javascript:DeleteData();'>
<%If cLng(a015_amt) <> cLng(a015_amt1) then%>
				<img src="/images/Btn_Year_Close.gif" style="cursor:hand;" Onclick='javascript:alert("주택임차차입금(개인대출) 세부입력을\n\n입력하지 않았거나,\n\n주택자금소득공제 화면과 세부입력 화면의 \n\n금액이 다르오니 확인하시기 바랍니다.");'>
<%Else If  cLng(a020_amt) <> cLng(a020_amt1) then%>
				<img src="/images/Btn_Year_Close.gif" style="cursor:hand;" Onclick='javascript:alert("월세 세부입력을\n\n입력하지 않았거나,\n\n주택자금소득공제 화면과 세부입력 화면의 \n\n금액이 다르오니 확인하시기 바랍니다.");'>
<%Else%>
				<img src="/images/Btn_Year_Close.gif" style="cursor:hand;" Onclick='javascript:self.close();'>
<%End if%>
<%End if%>

				<!--<Input type="button" HIDEFOCUS="true" TABINDEX=9999 value="조회" id=SEARCH_BTN	class="SEARCH_BTN" name=SEARCH_BTN ACCESSKEY="Q" Onclick="javascript:SearchData();">
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="행추가" id=ADDROW_BTN class="ADDROW_BTN" name=ADDROW_BTN ACCESSKEY="A" Onclick="BoraTable.RowInsert(2);">
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="저장" id=SAVE_BTN class="SAVE_BTN" name=SAVE_BTN ACCESSKEY="S" Onclick='javascript:SendData();'>
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="삭제" id=DEL_BTN class="DEL_BTN" name=DEL_BTN ACCESSKEY="D" Onclick='javascript:DeleteData();'>
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >-->
			</TD>
			<% End If %>
		</TR>
	</TABLE>
</div>
<%Rs.Close%>
<!--월세 상세 ====================================================================================================================================================================-->
<script language="javascript">

function beforeSearchData(){
	return true;
}
//function beforeSendDataConfirm(val) {
	
	//if (confirm("정말 닫으시겠습니까?"))
	//{
//	self.close();
	//} else {
	//SendData();
	//}
//}



//function afterRowInsert() {
//	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	
////	document.getElementById("S4_TROW" + rcnt + "_PAYMENT").style.background = "#FFFFFF";
////	document.getElementById("S4_TROW" + rcnt + "_LOAN_DATE").style.background = "#FFFFFF";	
//}

//주민번호 체크

function Jumin_Check(idNmb){
	var juminCheckYn = false;

	if (juminCheckYn != true){
		while(idNmb.indexOf("-")!=-1){
			idNmb= idNmb.replace("-","");
		}
		
		// 주민번호 앞부분이 년월일에 맞는 포맷인지 체크
		var JuminNo1 = '19'+idNmb.substring(0,6);	
		
		//var MyRegExp = /(((\d{4})(0[13578]|10|12)(0[1-9]|[12][0-9]|3[01]))|((\d{4})(0[469]|11)([0][1-9]|[12][0-9]|30))|((\d{4})(02)(0[1-9]|1[0-9]|2[0-8]))|(([02468][048]00)(02)(29))|(([13579][26]00)(02)(29))|(([0-9][0-9][0][48])(02)(29))|(([0-9][0-9][2468][048])(02)(29))|(([0-9][0-9][13579][26])(02)(29)))/i;
		
		var MyRegExp = ValueController.validateDate(JuminNo1);
		
		// 외국인은 체크하지 않음.
		if (idNmb.charAt(6) >= 5) {
			return true;
		}

		//주민번호 체크 알고리즘으로 체크하기 
		var val = 0; 
		var jno = idNmb;

		for ( var i = 0; i <=11 ; i++){ 
			val = val + ((i%8+2) * parseInt(jno.substring(i,i+1))) 
		} 

		val = 11 - (val % 11) 
		val = val % 10 
		
		if (val != jno.substring(12,13)) { 
			return false; 
		} 
	}
	return true; 
}

function CALCU_PROFIT4() {
	var ele = event.srcElement;
	var i = BoraScreen.getRowCnt(ele.id);
	//var res = eval(document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_RATE").value) * eval(document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT").value) / 100;	
	
	if (document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_PROFIT").value!="")
	{
	var res = parseInt(delComma(document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_PROFIT").value));
	} else {
	var res=0;
	}
	if (document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT").value!="")
	{
	var amt = parseInt(delComma(document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT").value));
	} else {
	var amt=0;
	}
	document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_TOT").value = res + amt;
}
function CHANGE_DATA4(){
	var Chk_Rslt_Yn1 = "<%=Chk_Rslt_Yn1%>";
	var Chk_Rslt_Yn2 = "<%=Chk_Rslt_Yn2%>";
	var Chk_Rslt_Yn3 = "<%=Chk_Rslt_Yn3%>";
	var Chk_Rslt_Yn4 = "<%=Chk_Rslt_Yn4%>";
	var Chk_Rslt_Yn5 = "<%=Chk_Rslt_Yn5%>";
	var Chk_Rslt_Yn6 = "<%=Chk_Rslt_Yn6%>";
	var Chk_Rslt_Yn7 = "<%=Chk_Rslt_Yn7%>";

	var ele = event.srcElement;
	var i = BoraScreen.getRowCnt(ele.id);
	//var e_file_yn = getValue("S4_E_FILE_YN");		
	var Detail_Gubun = getFieldValue("S4_DETAIL_GUBUN",i);
	
	//if (e_file_yn != "Y"){
		if ((Detail_Gubun == "A015")) {
//			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_OWNER1").readOnly = true;	
//			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_OWNER1").style.background = "#C0C0C0";
//			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_JUMINNO1").readOnly = true;
//			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_JUMINNO1").style.background = "#C0C0C0";
//			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_SDATE1").readOnly = true;
//			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_SDATE1").style.background = "#C0C0C0";
//			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_EDATE1").readOnly = true;
//			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_EDATE1").style.background = "#C0C0C0";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT11").readOnly = true;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT11").style.background = "#C0C0C0";
			
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_OWNER").readOnly = false;	
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_OWNER").style.background = "#ffffff";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_JUMINNO").readOnly = false;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_JUMINNO").style.background = "#ffffff";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_SDATE").readOnly = false;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_SDATE").style.background = "#ffffff";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_EDATE").readOnly = false;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_EDATE").style.background = "#ffffff";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_RATE").readOnly = false;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_RATE").style.background = "#ffffff";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT").readOnly = false;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT").style.background = "#ffffff";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_PROFIT").readOnly = false;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_PROFIT").style.background = "#ffffff";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_TOT").readOnly = false;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_TOT").style.background = "#ffffff";

			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT1").readOnly = false;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT1").style.background = "#ffffff";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_OWNER").focus();
		} else {
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_OWNER").readOnly = true;	
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_OWNER").style.background = "#C0C0C0";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_JUMINNO").readOnly = true;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_JUMINNO").style.background = "#C0C0C0";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_SDATE").readOnly = true;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_SDATE").style.background = "#C0C0C0";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_EDATE").readOnly = true;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_EDATE").style.background = "#C0C0C0";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_RATE").readOnly = true;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_RATE").style.background = "#C0C0C0";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT").readOnly = true;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT").style.background = "#C0C0C0";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT1").readOnly = true;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT1").style.background = "#C0C0C0";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_PROFIT").readOnly = true;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_PROFIT").style.background = "#C0C0C0";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_TOT").readOnly = true;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_TOT").style.background = "#C0C0C0";
			
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_OWNER1").readOnly = false;	
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_OWNER1").style.background = "#ffffff";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_JUMINNO1").readOnly = false;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_JUMINNO1").style.background = "#ffffff";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_SDATE1").readOnly = false;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_SDATE1").style.background = "#ffffff";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_EDATE1").readOnly = false;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_EDATE1").style.background = "#ffffff";
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT11").readOnly = false;
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_AMT11").style.background = "#ffffff";
			
			document.getElementById("S4_TROW" + i + "_HOUSE_DEDU_OWNER1").focus();

		}
	//}
//20140206 전진우 주석처리
//	if (((Detail_Gubun == "A010") && (Chk_Rslt_Yn1 == "N")) || ((Detail_Gubun == "A015") && (Chk_Rslt_Yn1 == "N")) || ((Detail_Gubun == "A020") && (Chk_Rslt_Yn2 == "N")) || ((Detail_Gubun == "A030") && (Chk_Rslt_Yn3 == "N")) || ((Detail_Gubun == "A040") && (Chk_Rslt_Yn3 == "N")) || ((Detail_Gubun == "A050") && (Chk_Rslt_Yn3 == "N"))) {
//		alert("공제대상이 아닙니다. 주택자격확인서 내역을 확인하시기 바랍니다.");
//		document.getElementById("S4_TROW" + i + "_DETAIL_GUBUN").value = "";
//		document.getElementById("S4_TROW" + i + "_DETAIL_GUBUN").focus();
//		return false;
//	}
	
}

//function Houseinfo_Add(){
//	//ur = "FD11_YearHouseDeduinfo.asp?bsYr=<%=bsYr%>&empCd=<%=empCd%>&cmpCd=<%=cmpCd%>";
//	ur = "FD11026.asp?bsYr=<%=bsYr%>&empCd=<%=empCd%>&cmpCd=<%=cmpCd%>";
//	open(ur,"Human_Add","width=1280,height=800,top=10,left=20,scrollbars=yes,center=yes,border=thin,help=no,status=yes,toolbar=no");
//}
function AUTOHYPEN(el) {
    var key = String.fromCharCode(event.keyCode), dotRelationship, allowDigit;
	if (escape(key) != "%08") {
		if (el.value.length == 6) {
			el.value = el.value + "-";
		}
	}
	return;
}
</script>

<%	

	
'	DIM CMPCD	,BSYR	,EMPCD,Detail_Gubun
 '   Dim HOUSE_DEDU_OWNER	,HOUSE_DEDU_JUMINNO	,BEFORE_HOUSEDEDU_YN,CONTRACT_YEAR_CHECK
'	Dim HOUSE_DEDU1,		HOUSE_DEDU2,		HOUSE_DEDU2_1,		HOUSE_DEDU3,		HOUSE_DEDU3_1,		HOUSE_DEDU4
'	Dim HOUSE_DEDU5,		HOUSE_DEDU6,		HOUSE_DEDU7,		HOUSE_DEDU8,		HOUSE_DEDU9,		HOUSE_DEDU91,		HOUSE_DEDU92,		HOUSE_DEDU93
'	Dim	HOUSE_DEDU_ITEM11,		HOUSE_DEDU_ITEM12,		HOUSE_DEDU_ITEM13
'	Dim Chk_Rslt_Yn1,Chk_Rslt_Yn2,Chk_Rslt_Yn3,Chk_Rslt_Yn4,Chk_Rslt_Yn5,Chk_Rslt_Yn6,Chk_Rslt_Yn7
	Dim Detail_gubun,Target_Use_Yn

	CMPCD = BORACOMCODE

	IF CMPCD = "" THEN 
		CMPCD = BoraGetValue(BoraInit, "CMPCD")
	END IF

	EMPCD =BoraGetValue(BoraInit, "EMPCD") 	

	If empCd = "" Then 
		EMPCD =REQUEST("EMPCD") 	
	End If 
	
	BSYR =BoraGetValue(BoraInit, "BSYR") 	

	IF BSYR = "" THEN
		BSYR = REQUEST("BSYR")
	END If
	
	IF BSYR = "" THEN
		BSYR = YearAcc_bsYr

	END If
	
	Detail_gubun = request("detail_gubun")
	'Response.write "**" & Detail_gubun

	'DIM DISPLAY_OFFTYPE,PRINT_YN
	
	sDef = ""
	sDef = sDef & " SELECT 	 CASE WHEN REPLACE(ISNULL(B.SUBMIT_TERM,''),' ' ,'') = '' THEN 'Y'"
	sDef = sDef & "				  Else  (CASE WHEN B.SUBMIT_TERM < CONVERT(VARCHAR(10),GETDATE(),120) THEN 'Y' ELSE 'N' END) END  AS DISPLAY_OFFTYPE "
	sDef = sDef & "			,ISNULL(A.PRINT_YN,'N') AS PRINT_YN "
	sDef = sDef & "			,ISNULL(A.BEFORE_HOUSEDEDU_YN,'')	AS	BEFORE_HOUSEDEDU_YN	"
	sDef = sDef & "			,CASE WHEN '"& BSYR &"' <= LEFT(ISNULL(B.START_DAY,''),4) THEN 'Y' ELSE 'N' END AS	CONTRACT_YEAR_CHECK	"
	sDef = sDef & " FROM 	TB6006 A "
	sDef = sDef & " 		INNER JOIN TBL_M_HAAB B "
	sDef = sDef & " 	ON	A.CMPCD = B.CMPCD "
	sDef = sDef & " WHERE 	1=1 "
	sDef = sDef & "		AND	A.CMPCD = '" & cmpCd & "'"
	sDef = sDef & "		AND	A.EMPCD = '"& empCd &"'"
	sDef = sDef & "		AND	A.BSYR = '"& BSYR &"'"	
	
	Set Rs = DbCon.Execute(sDef)

	If Not (Rs.EOF and Rs.BOF) Then
		DISPLAY_OFFTYPE = Rs("DISPLAY_OFFTYPE")
		PRINT_YN = Rs("PRINT_YN")
		BEFORE_HOUSEDEDU_YN = Rs("BEFORE_HOUSEDEDU_YN")		
		CONTRACT_YEAR_CHECK= Rs("CONTRACT_YEAR_CHECK")				
	Else
		DISPLAY_OFFTYPE = "Y"
		PRINT_YN = "N"
		BEFORE_HOUSEDEDU_YN = ""
		CONTRACT_YEAR_CHECK= ""		
	End If

	RS.CLOSE
	
	DIM Agreement_MT

	sDef = ""
	sDef = sDef & " Select "
	sDef = sDef & "			 ISNULL(Agreement_MT,'N') AS AGREEMENT_MT "
	sDef = sDef & "	From "
	sDef = sDef & "			TB6998 "
	sDef = sDef & "	Where "
	sDef = sDef & "			empCd = '" & empCd & "' "
	sDef = sDef & "		and cmpCd = '" & cmpCd & "'"
	sDef = sDef & "		and bsYr = '" & bsYr & "'"

	Set Rs = Dbcon.Execute (sDef)

	IF Not (Rs.EOF and Rs.BOF) Then
		Agreement_MT = Rs("Agreement_MT")
	Else
		Agreement_MT = "N"
	End If

	RS.CLOSE
%>


<%
	'2008-12-18 권철규 
	'대상자관리 사용여부에 따라 개인별 서류제출기한  예외처리 사용여부를 결정한다.
	'대상자관리 사용여부는 인클루드 파일에 선언하여 사용한다.	
    If Target_Use_Yn = "Y" Then 
		'================================================================================
		'서류제출기한 예외처리여부 가져오기
		'변경전 : 서류제출기한 예외처리 별도 TABLE에서 가져옴
		'변경후 : 연말정산 대상자 관리 테이블에 입력마감일자 가 비어있으면 환경설정의값인정
		         '입력마감일자가 존재하면 오늘날짜와 비교하여 제출기간이 지났는지 확인한다.
		'2008-10-17 2008 연말정산 2차 수정분 권철규 / 안철민, 정원식 
		'================================================================================
		sDef = ""
		sDef = sDef & " SELECT 	 CASE WHEN REPLACE(IsNull(Input_Limit_Date,''),' ' ,'') = '' THEN '"& DISPLAY_OFFTYPE &"' "
		sDef = sDef & "				  Else  (CASE WHEN IsNull(Input_Limit_Date,'') < CONVERT(VARCHAR(10),GETDATE(),120) THEN 'Y' ELSE 'N' END) END  AS DISPLAY_OFFTYPE "
		sDef = sDef & " FROM 	TB6033 													"
		sDef = sDef & " WHERE 	1=1														"
		sDef = sDef & "	AND		CMPCD = '" & cmpCd & "' 							"
		sDef = sDef & "	AND 	BSYR = '" & bsYr & "' 						"
		sDef = sDef & "	AND 	EMPCD = '" & empCd & "'								"
		
		Set Rs = Dbcon.Execute (sDef)
		
		If Not (Rs.EOF and Rs.BOF) Then
			DISPLAY_OFFTYPE = Rs("DISPLAY_OFFTYPE")
		End If 
		
		Rs.Close
	End If

	IF LEN(BSYR) = "7" THEN	
		DISPLAY_OFFTYPE = "N"	
	END IF 
	'20140120 iamjh int화면에서는 조건없이 버튼이 모두 보이게 수정함.	===========
	DISPLAY_OFFTYPE = "N"
	PRINT_YN = "N"	
	AGREEMENT_MT = "N"

	'================================================================================
	
	sDef = ""                              
	sDef = sDef & " SELECT	 ''				AS BORA_CONFIRM"
	sDef = sDef & "			,''					AS BORA_MODE	"
	sDef = sDef & "			,1					AS BORA_SER"
	sDef = sDef & "			,'"& CMPCD &"'	AS CMPCD"
	sDef = sDef & "			,'"& BSYR &"'	AS BSYR"
	sDef = sDef & "			,'"& EMPCD &"'		AS EMPCD"
	sDef = sDef & "			, DBO.F_BEFORE_WORK_TB6006('"& CMPCD &"', '"& BSYR &"', '"& EMPCD &"', '주택자금')	AS RMK"	
	sDef = sDef & "			,'"& DISPLAY_OFFTYPE &"'		AS DISPLAY_OFFTYPE"
	
	'각 금액별 합계금액 보여줌 -이웅-
	'sDef = sDef & "			,DBO.F_GET_NTS_AMT_PAYVIEW('"& CMPCD &"','"& EMPCD &"','"& BSYR &"','A060','A010','A050')		AS ETC_AMT	"		
	'sDef = sDef & "			,DBO.F_GET_NTS_AMT_PAYVIEW('"& CMPCD &"','"& EMPCD &"','"& BSYR &"','A060','A020','A050')		AS NTS_AMT	"
	'sDef = sDef & "			,DBO.F_GET_NTS_AMT_PAYVIEW('"& CMPCD &"','"& EMPCD &"','"& BSYR &"','A060','A030','A050')		AS ERR_AMT	"	

	Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly
%>

<div style="display:none">
<%'=BoraGetTag(Rs,"BORA_CONFIRM",4)%>
<%'=BoraGetTag(Rs,"BORA_MODE",4)%>
<%'=BoraGetTag(Rs,"BORA_SER",4)%>
<%'=BoraGetTag(Rs,"CMPCD",4)%>
<%'=BoraGetTag(Rs,"BSYR",4)%>
<%'=BoraGetTag(Rs,"EMPCD",4)%>
<%'=BoraGetTag(Rs,"DISPLAY_OFFTYPE",4)%>
</div>

<div>
<%If Display_OffType = "N" AND PRINT_YN = "N" AND AGREEMENT_MT = "N" Then  %>

<table class="BORABUTTONTABLE">
	<TR>
		<TD align="left">
			<font color="black"><B> <<임차차입금(개인) 세부입력 >></B></Font><br>
			<font color="blue">※삭제 시에는 항목의 맨 앞에 "V" 체크 표기 되어야만 합니다.<br>									   
							  <!-- ※주택자금소득공제 등록은 본인에 한해서만 등록 할 수 있습니다.<br>-->
			</font>
			<font color="red">									   
							   <!--※주민번호가 공란인 자료는 본인 및 부양가족등록에 먼저 등록 하셔야 합니다.<br>
							   ※처리결과가 "오류" 및 "공백"인 금액은 소득공제신고서 출력 및 연말정산에 반영되지 않습니다. 오류내역을 확인하여 주시기 바랍니다.<br>									   									   
							   ※국세청 전자파일 가져오기로 저장하신 금액은 수정이 불가 합니다.<br>-->
							   <b>※공제적용 이자율 : 4%이상(`13.2.22이전), 3.4%이상(`13.2.23∼`14.3.14), 2.9%이상(`14.3.15∼`15.3.12), 2.5%이상(`15.3.13이후)</b><br>
		   </font>							
		</td>
	</TR>	
</table>
<%	
	Else 
		If Display_OffType = "Y" Then 
%>
<table class="BORABUTTONTABLE">
		<TR>
			<TD align="right"><Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' ></TD>
		</TR>		
		<TR>
			<TD align="left"><font color="blue">※서류제출기한이 마감되었습니다.</font></td>
		</TR>				
</table>
<%		
		ElseIf Print_YN = "Y" Then 
%>
<table class="BORABUTTONTABLE">
		<TR>
			<TD align="right"><Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' ></TD>
		</TR>				
		<TR>
			<TD align="left"><font color="blue">※이미 소득공제 신고서를 출력하셨습니다.</font></td>
		</TR>				
</table>
<%		
		ElseIf AGREEMENT_MT = "Y" Then 
%>
<table class="BORABUTTONTABLE">
	<TR>
		<TD align="right"><Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' ></TD>
	</TR>				
	<TR>
		<TD align="left"><font color="blue">※수기입력으로 등록하였습니다.</font></td>
	</TR>				
</TABLE>
<%		
		End if 
	End If   
%>
</div>
<br>
<div align="left" ID="S4">
	<%
		sDef = ""
		sDef = sDef & " SELECT"
		sDef = sDef & "			 A.CMPCD															AS CMPCD"
		sDef = sDef & "			,A.EMPCD																AS EMPCD"
		sDef = sDef & "			,A.BSYR															AS BSYR"
		sDef = sDef & "			,A.IDX																		AS IDX"
		sDef = sDef & "			,ISNULL(A.HOUSE_DEDU_OWNER,'')											AS HOUSE_DEDU_OWNER"
		sDef = sDef & "			,ISNULL(A.HOUSE_DEDU_JUMINNO,'')											AS HOUSE_DEDU_JUMINNO"
		sDef = sDef & "			,ISNULL(A.HOUSE_DEDU_SDATE,'')											AS HOUSE_DEDU_SDATE"
		sDef = sDef & "			,ISNULL(A.HOUSE_DEDU_EDATE,'')											AS HOUSE_DEDU_EDATE"
		sDef = sDef & "			,ISNULL(A.HOUSE_DEDU_RATE,0)											AS HOUSE_DEDU_RATE"
		sDef = sDef & "			,ISNULL(A.HOUSE_DEDU_AMT,0)											AS HOUSE_DEDU_AMT"
		sDef = sDef & "			,ISNULL(A.HOUSE_DEDU_PROFIT,0)											AS HOUSE_DEDU_PROFIT"
		sDef = sDef & "			,ISNULL(A.HOUSE_DEDU_TOT,0)											AS HOUSE_DEDU_TOT"

		sDef = sDef & "			,ISNULL(A.HOUSE_DEDU_OWNER1,'')											AS HOUSE_DEDU_OWNER1"
		sDef = sDef & "			,ISNULL(A.HOUSE_DEDU_JUMINNO1,'')										AS HOUSE_DEDU_JUMINNO1"
		sDef = sDef & "			,ISNULL(A.HOUSE_DEDU_SDATE1,'')											AS HOUSE_DEDU_SDATE1"
		sDef = sDef & "			,ISNULL(A.HOUSE_DEDU_EDATE1,'')											AS HOUSE_DEDU_EDATE1"
		sDef = sDef & "			,ISNULL(A.HOUSE_DEDU_ADDR,0)											AS HOUSE_DEDU_ADDR"
		sDef = sDef & "			,ISNULL(A.HOUSE_DEDU_AMT1,0)											AS HOUSE_DEDU_AMT1"
		sDef = sDef & "			,ISNULL(A.HOUSE_DEDU_AMT11,0)											AS HOUSE_DEDU_AMT11"
		sDef = sDef & "			,ISNULL(A.HOUSE_KIND,'')											AS HOUSE_KIND"
		sDef = sDef & "			,ISNULL(A.HOUSE_AREA,'')											AS HOUSE_AREA"
		
		'sDef = sDef & "			,ISNULL(A.E_FILE_YN,'')												AS E_FILE_YN"
		'sDef = sDef & "			,ISNULL(A.APPLY_YN,'')												AS APPLY_YN	"

		If Display_OffType = "N" AND PRINT_YN = "N" Then		
			'sDef = sDef & "		,ISNULL(A.NTS_DATA_GUBUN,'')									AS NTS_DATA_GUBUN"
			sDef = sDef & "		,ISNULL(A.DETAIL_GUBUN,'')										AS DETAIL_GUBUN"
		ELSE
			'sDef = sDef & "		,COMMON.DBO.F_FINDCODE('AAAA','132',A.NTS_DATA_GUBUN) 					AS NTS_DATA_GUBUN"
			sDef = sDef & "		,COMMON.DBO.F_FINDCODE('AAAA','213',ISNULL(A.DETAIL_GUBUN,''))		AS DETAIL_GUBUN"
		END IF
		
		sDef = sDef & " FROM	TB6804 A"
		sDef = sDef & " WHERE	1 = 1"
		sDef = sDef & "	AND 	A.CMPCD = '"& CMPCD &"' "
		sDef = sDef & "	AND 	A.EMPCD = '"& EMPCD &"'	 "
		sDef = sDef & "	AND 	A.BSYR = '"& BSYR &"' "
		sDef = sDef & "	AND		A.DETAIL_GUBUN <> 'A020' "
'		sDef = sDef & "	AND 	ISNULL(A.DATA_GUBUN,'') = 'A050' "
		
		'sDef = sDef & "	ORDER BY A.E_FILE_YN"
		'sDef = sDef & "			,A.APPLY_YN"
		'sDef = sDef & "			,A.TAX_DEDU_NUM"

		If Display_OffType = "N" AND PRINT_YN = "N" Then
			call BoraDetailSheetGen	(sDef, BoraInit, 30, 4)    
		ELSE
			call BoraLISTSheet(sDef, BoraInit, 10, 4)
		END IF
	%>
</div>
<BR>
<%	If Display_OffType = "N" AND PRINT_YN = "N" AND AGREEMENT_MT = "N" Then  %>

<BR>
<div CLASS="BUTTON_DIV">
	<table class="BORABUTTONTABLE">
		<TR>
			<TD align="right">
<%'	If HOUSE_DEDU_ITEM11 = "Y" or  HOUSE_DEDU_ITEM12 = "Y"  or  HOUSE_DEDU_ITEM13 = "Y" Then  %>
				<!--<Input type="button" HIDEFOCUS="true" tabindex=9999 value="메인정보입력" id=SEARCH_BTN	class="SAVE_BTN" name=SAVE_BTN2 Onclick="javascript:Houseinfo_Add();">-->
<%'else%>
				<!--<Input type="button" HIDEFOCUS="true" tabindex=9999 value="추가정보 입력" id=SEARCH_BTN	class="SAVE_BTN" name=SAVE_BTN2 Onclick="javascript:alert('주택자격확인서에 체크항목이 없습니다.');">-->
<%'End if%>
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="조회" id=SEARCH_BTN	class="SEARCH_BTN" name=SEARCH_BTN ACCESSKEY="Q" Onclick="javascript:SearchData();">
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="행추가" id=ADDROW_BTN class="ADDROW_BTN" name=ADDROW_BTN ACCESSKEY="A" Onclick="BoraTable.RowInsert(4);">
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="저장" id=SAVE_BTN class="SAVE_BTN" name=SAVE_BTN ACCESSKEY="S" Onclick='javascript:SendData();'>
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="삭제" id=DEL_BTN class="DEL_BTN" name=DEL_BTN ACCESSKEY="D" Onclick='javascript:DeleteData();'>
<%If cLng(a015_amt) <> cLng(a015_amt1) then%>
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:alert("주택임차차입금(개인대출) 세부입력을\n\n입력하지 않았거나,\n\n주택자금소득공제 화면과 세부입력 화면의 \n\n금액이 다르오니 확인하시기 바랍니다.");' >
				<%Else%>
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
<%End if%>
			</TD>
		</TR>
	</TABLE>
</div>	
<%	END IF %>
<BR>



<%
Rs.close
	SDEF = ""
	SDEF = SDEF & " EXEC P_FD06010_A002 					"
	SDEF = SDEF & " 		 @CMPCD = '"& CMPCD &"'	"
	SDEF = SDEF & " 		,@BSYR = '"& BSYR &"'	"
	SDEF = SDEF & " 		,@EMPCD = '"& EMPCD &"'		"
	
	'Response.write SDEF
	'Response.End

	Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly

%>
<DIV STYLE=DISPLAY:NONE>
<%=BoraGetTag(Rs,"BORA_CONFIRM",3)%>
<%=BoraGetTag(Rs,"BORA_MODE",3)%>
<%=BoraGetTag(Rs,"BORA_SER",3)%>

<%=BoraGetTag(Rs,"BSYR",3)%>
<%=BoraGetTag(Rs,"EMPCD",3)%>
<%=BoraGetTag(Rs,"NMKRN",3)%>

<%=BoraGetTag(Rs,"WORKER_HOUSE_AMT1",3)%>
<%=BoraGetTag(Rs,"WORKER_HOUSE_AMT5",3)%>
<%=BoraGetTag(Rs,"WORKER_HOUSE_AMT4",3)%>
<%=BoraGetTag(Rs,"WORKER_HOUSE_AMT3",3)%>
<%=BoraGetTag(Rs,"WORKER_HOUSE_AMT2",3)%>
<%=BoraGetTag(Rs,"WORKER_HOUSE_AMT6",3)%>
<%=BoraGetTag(Rs,"WORKER_HOUSE_AMT7",3)%>

<%=BoraGetTag(Rs,"HOUSE_DETAIL2",3)%>
<%=BoraGetTag(Rs,"NOTE_HOUSE_DETAIL2",3)%>
<%=BoraGetTag(Rs,"WORKERNAME_HOUSE_DETAIL2",3)%>

<%=BoraGetTag(Rs,"HOUSE_DETAIL3",3)%>
<%=BoraGetTag(Rs,"NOTE_HOUSE_DETAIL3",3)%>
<%=BoraGetTag(Rs,"WORKERNAME_HOUSE_DETAIL3",3)%>

<%=BoraGetTag(Rs,"HOUSE_DETAIL4",3)%>
<%=BoraGetTag(Rs,"NOTE_HOUSE_DETAIL4",3)%>
<%=BoraGetTag(Rs,"WORKERNAME_HOUSE_DETAIL4",3)%>
<%=BoraGetTag(Rs,"WORKER",3)%>

<%=BoraGetTag(Rs,"DUMMY_FIELD",3)%>
<%=BoraGetTag(Rs,"ADDDOCU_HOUSE_AMT",3)%>


<!--	2015-01-16 전진우 정정내역 주석처리로 인한 추가		-->
<%=BoraGetTag(Rs,"HOUSE_AMT3",3)%>
<%=BoraGetTag(Rs,"PAY_HOUSE_AMT3",3)%>
<%=BoraGetTag(Rs,"NOTE_HOUSE_AMT3",3)%>
<%=BoraGetTag(Rs,"WORKERNAME_HOUSE_AMT3",3)%>

<%=BoraGetTag(Rs,"HOUSE_AMT2",3)%>
<%=BoraGetTag(Rs,"PAY_HOUSE_AMT2",3)%>
<%=BoraGetTag(Rs,"NOTE_HOUSE_AMT2",3)%>
<%=BoraGetTag(Rs,"WORKERNAME_HOUSE_AMT2",3)%>

<%=BoraGetTag(Rs,"HOUSE_AMT1",3)%>
<%=BoraGetTag(Rs,"PAY_HOUSE_AMT1",3)%>
<%=BoraGetTag(Rs,"NOTE_HOUSE_AMT1",3)%>
<%=BoraGetTag(Rs,"WORKERNAME_HOUSE_AMT1",3)%>

<%=BoraGetTag(Rs,"HOUSE_AMT4",3)%>
<%=BoraGetTag(Rs,"PAY_HOUSE_AMT4",3)%>
<%=BoraGetTag(Rs,"NOTE_HOUSE_AMT4",3)%>
<%=BoraGetTag(Rs,"WORKERNAME_HOUSE_AMT4",3)%>

<%=BoraGetTag(Rs,"HOUSE_AMT6",3)%>
<%=BoraGetTag(Rs,"PAY_HOUSE_AMT6",3)%>
<%=BoraGetTag(Rs,"NOTE_HOUSE_AMT6",3)%>
<%=BoraGetTag(Rs,"WORKERNAME_HOUSE_AMT6",3)%>

<%=BoraGetTag(Rs,"HOUSE_AMT7",3)%>
<%=BoraGetTag(Rs,"PAY_HOUSE_AMT7",3)%>
<%=BoraGetTag(Rs,"NOTE_HOUSE_AMT7",3)%>
<%=BoraGetTag(Rs,"WORKERNAME_HOUSE_AMT7",3)%>

<%=BoraGetTag(Rs,"HOUSE_AMT5",3)%>
<%=BoraGetTag(Rs,"PAY_HOUSE_AMT5",3)%>
<%=BoraGetTag(Rs,"NOTE_HOUSE_AMT5",3)%>
<%=BoraGetTag(Rs,"WORKERNAME_HOUSE_AMT5",3)%>
</div>
<!--<DIV class="MASTER_DIV" align='center' id="S3">
<TABLE CLASS="BORAWRITETABLE" STYLE="WIDTH:800" border="1" bordercolor="#C3C3C3">
	<TR>
		<TD STYLE="WIDTH:12%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">대구분</TD>
		<TD STYLE="WIDTH:16%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">중구분</TD>
		<TD STYLE="WIDTH:8%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">변경전금액</TD>
		<TD STYLE="WIDTH:8%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">변경후금액</TD>
		<TD STYLE="WIDTH:22%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">정정사유</TD>
		<TD STYLE="WIDTH:10%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1" ALIGN="CENTER">입력자</TD>
	</TR>
	<TR>
		<TD STYLE="WIDTH:12%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER" rowspan="7">주택자금<br>
		공제</TD>
-->
<!--
		<TD STYLE="WIDTH:12%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">임차(취득)<br>
		차입원리금</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%'=BoraGetTag(Rs,"HOUSE_AMT3",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%'=BoraGetTag(Rs,"PAY_HOUSE_AMT3",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:22%"><%'=BoraGetTag(Rs,"NOTE_HOUSE_AMT3",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%'=BoraGetTag(Rs,"WORKERNAME_HOUSE_AMT3",3)%></TD>
-->
<!--
	</TR>
	<TR>
		<TD STYLE="WIDTH:12%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">월세액</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"HOUSE_AMT5",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"PAY_HOUSE_AMT5",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:22%"><%=BoraGetTag(Rs,"NOTE_HOUSE_AMT5",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"WORKERNAME_HOUSE_AMT5",3)%></TD>
	</TR>
-->
<!--
	<TR>
		<TD STYLE="WIDTH:12%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">저당차입금<br>이자상환(10년)</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"HOUSE_AMT2",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"PAY_HOUSE_AMT2",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:22%"><%'=BoraGetTag(Rs,"NOTE_HOUSE_AMT2",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"WORKERNAME_HOUSE_AMT2",3)%></TD>
	</TR>
	<TR>
		<TD STYLE="WIDTH:12%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">저당차입금<br>이자상환(15년)</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"HOUSE_AMT1",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"PAY_HOUSE_AMT1",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:22%"><%=BoraGetTag(Rs,"NOTE_HOUSE_AMT1",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"WORKERNAME_HOUSE_AMT1",3)%></TD>
	</TR>
	<TR>
		<TD STYLE="WIDTH:12%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">저당차입금<br>이자상환(30년)</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"HOUSE_AMT4",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"PAY_HOUSE_AMT4",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:22%"><%=BoraGetTag(Rs,"NOTE_HOUSE_AMT4",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"WORKERNAME_HOUSE_AMT4",3)%></TD>
	</TR>
	<TR>
		<TD STYLE="WIDTH:12%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">고정금리·비거치식</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"HOUSE_AMT6",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"PAY_HOUSE_AMT6",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:22%"><%=BoraGetTag(Rs,"NOTE_HOUSE_AMT6",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"WORKERNAME_HOUSE_AMT6",3)%></TD>
	</TR>
	<TR>
		<TD STYLE="WIDTH:12%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">기타대출</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"HOUSE_AMT7",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"PAY_HOUSE_AMT7",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:22%"><%=BoraGetTag(Rs,"NOTE_HOUSE_AMT7",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"WORKERNAME_HOUSE_AMT7",3)%></TD>
	</TR>
-->
</TABLE>
</DIV>

<%
	Call BoraScreenInfo(3,1)
%>
<!--

<div CLASS="BUTTON_DIV" align='center'>
<table STYLE="WIDTH:100%">
	<TR>
			<%' If (AP_RECV_DATE < Left(Now(),10) AND (UCASE(LEFT(Session("User_Id"),7)) = "PAYCALL" OR UCASE(LEFT(Session("User_Id"),7)) = "PAYTEMP")) OR (UCASE(Session("User_Id")) <> "PAYTEMP31" OR UCASE(Session("User_Id")) <> "PAYTEMP32" OR UCASE(Session("User_Id")) <> "PAYTEMP33" OR UCASE(Session("User_Id")) <> "PAYTEMP34") Then %>
		<TD align="right">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="저장" id=SAVE_BTN class="SAVE_BTN" name=SAVE_BTN ACCESSKEY="S" Onclick="javascript:SendData();">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="삭제" id=DEL_BTN class="DEL_BTN" name=DEL_BTN ACCESSKEY="D" Onclick="javascript:BatchProcess('Delete');">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
		</TD>
		<%' Else %>
		<TD align="right">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="저장" id=SAVE_BTN class="SAVE_BTN" name=SAVE_BTN ACCESSKEY="S" Onclick="javascript:SendData();">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="삭제" id=DEL_BTN class="DEL_BTN" name=DEL_BTN ACCESSKEY="D" Onclick="javascript:BatchProcess('Delete');">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
		</TD>
		<%' End If %>
	</TR>
</TABLE>
</div>
-->
<!--#include virtual="/COMMON/BoraBottom.asp"-->
</BODY>
</html>
<%
'Response.write "**" & a020_amt & "**" & a020_amt1
%>
<%If cLng(a015_amt) = cLng(a015_amt1) And cLng(a020_amt) = cLng(a020_amt1) then%>
<%else%>
<script>
//alert("월세/주택임차차입금(개인대출) 세부입력을\n\n 입력하지 않았거나,\n\n 주택자금소득공제 화면과 세부입력 화면의 \n\n금액이 다르오니 확인하시기 바랍니다.");
alert("주택임차차입금(개인대출) 세부입력을\n\n입력하지 않았거나,\n\n주택자금소득공제 화면과 세부입력 화면의 \n\n금액이 다르오니 확인하시기 바랍니다.");
</script>
<%end if%>
