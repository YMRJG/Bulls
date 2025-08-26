<% Com_Code = Request("Com_Code") %>

<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->

<%

	COM_CODE =  Request("Com_Code")
	Emp_No1 =  Request("Emp_No1")
	Emp_No2 =  Request("Emp_No2")
	BASE_YEAR =  Request("Base_Year")
	FROM_DATE =  Request("From_Date")
	TO_DATE =  Request("To_Date")
	PRINT_DATE =  Request("Print_Date")
	FAC_CODE_FROM =  Request("Fac_Code_From")
	FAC_CODE_TO =  Request("Fac_Code_To")
	YEAR_LEN =  Request("Year_Len")
	BASE_YMD =  Request("Base_Ymd")
	RCPT_GUBUN_CODE =  Request("Rcpt_Gubun")
	USER_GUBUN =  Request("User_Gubun")
	USER_ID =  Request("User_Id")	
	Print_Page =  Request("Print_Page")
	Target_All = Request("Target_All")	

	If PRINT_DATE = "" then 
		PRINT_DATE = BASE_YMD
	END IF  
	
	If Target_All = "On"  Or Target_All = "A001" Or Target_All = "A002" Then 

		Emp_No1 = "0"
		Emp_No2 = "ZZZZZZZZZZ"

	End If 

	IF FAC_CODE_FROM = "" THEN 

		FAC_CODE_FROM = ""
	END IF 	
	
	IF FAC_CODE_TO = "" THEN 

		FAC_CODE_TO = "ZZZZZZZZZZ"
	END IF 	

	If PRINT_DATE = "" then 
		PRINT_DATE = BASE_YMD
	END IF  

	Up_Dir_Gif = "D:\My_App\asp1\image\Com_Sign\"&Com_Code&".gif"
	Up_Dir_Jpg = "D:\My_App\asp1\image\Com_Sign\"&Com_Code&".jpg"
	
	Set Fso = CreateObject("Scripting.FileSystemObject")
	
	If (Fso.FileExists(Up_Dir_Gif)) Then
		Jik_In = "" & HelloURLasp & "/image/Com_Sign/" & Com_Code & ".gif"
	ElseIf (Fso.FileExists(Up_Dir_Jpg)) Then
		Jik_In = "" & HelloURLasp & "/image/Com_Sign/" & Com_Code & ".jpg"
	Else
		Jik_In = "" 
	End If
	   	
	Set Fso = Nothing

	'1차 대상자를 걸러낸다.
	sdef = ""
	sDef = sDef & " 	SELECT																																						"
	sDef = sDef & " 				 A.EMP_NO                                                                   "
	sDef = sDef & " 				,A.BASE_YEAR                                                                "	
	sDef = sDef & " 				,A.K_NAME	AS K_NAME              																						"
	sDef = sDef & " 	FROM                                                                              "
	sDef = sDef & " 			(                                                                             "
	sDef = sDef & " 				SELECT                                                                      "
	sDef = sDef & " 							 	 A.EMP_NO                                                           "
	sDef = sDef & " 								,ROW_NUMBER() OVER(ORDER BY A.emp_no)	AS ROW_NUM              "
	sDef = sDef & " 								,B.BASE_YEAR	AS BASE_YEAR              														"
	sDef = sDef & " 								,A.K_NAME	AS K_NAME              																		"
	sDef = sDef & " 				FROM		TB1001 A                                                            "
	sDef = sDef & " 								INNER JOIN TB6002 B                                                 "
	sDef = sDef & " 								ON A.COM_CODE = B.COM_CODE                                          "
	sDef = sDef & " 								AND A.EMP_NO = B.EMP_NO                                             "
	sDef = sDef & " 				WHERE		1=1                                                                 "
	sDef = sDef & " 				AND			A.COM_CODE = '"& COM_CODE &"'                                       "
	sDef = sDef & " 								AND	B.BASE_YEAR = '"& BASE_YEAR &"'                                 "
	sDef = sDef & " 				AND			A.EMP_NO BETWEEN '"& EMP_NO1 &"' AND '"& EMP_NO2 &"'                "	
	
'	sDef = sDef & " 								AND	B.BASE_YEAR LIKE '2012%'																				"
'	sDef = sDef & " 				AND			B.MID_CALCU_YN = 'Y'																								"	

	sDef = sDef & " 				AND			A.FAC_CODE BETWEEN '"& FAC_CODE_FROM &"' AND '"& FAC_CODE_TO &"'    "
	sDef = sDef & " 			) A                                                                           "
	sDef = sDef & " 	WHERE	1=1                                                                         "

	If  Print_Page <> "" Then 
		sDef = sDef & " and		A.Row_Num  BETWEEN CASE WHEN '"& Print_Page &"'  = 100 THEN 0 ELSE '"& Print_Page &"'-99 END  AND '"& Print_Page &"'    "		
	End If 

	sDef = sDef & " Order by Case When '" & Com_Code &"' = 'Y144' Or '" & Com_Code &"' = 'Y081' OR '" & Com_Code &"' = 'Y082' OR '" & Com_Code &"' = 'Y083' OR '" & Com_Code &"' = 'Y084' OR '" & Com_Code &"' = 'Y085' OR '" & Com_Code &"' = 'Y123' OR '" & Com_Code &"' = 'Y150' Then A.K_Name Else A.Emp_No End asc	"

'if com_code = "A163" then
	'response.write sDef
	'response.end
'end if

	Set Rs2 = Dbcon.Execute(sDef)
	


'===================================================
' 응답 속성 설정
'===================================================
Response.ContentType = "text/xml"

'===================================================
' 출력
'===================================================
Response.Write "<?xml version=""1.0"" encoding=""EUC-KR"" ?>" & vbcrlf
%>
<NewDataSet>		
<%
	While Not Rs2.EOF
		
	If Not (Rs2.BOF AND Rs2.EOF) Then
				
		EMP_NO1 = Rs2("EMP_NO")
		EMP_NO2 = Rs2("EMP_NO")
		BASE_YEAR = Rs2("BASE_YEAR")	
		RCPT_GUBUN = RCPT_GUBUN_CODE			
		
		'============================================================================================================== 
		'출력여부 업데이트
		'============================================================================================================== 
		
			sDef = ""
			sDef = sDef & "		P_YEAR_CALCU_REPORT_MAIN_2014"
			sDef = sDef & " 			 @COM_CODE = '" & COM_CODE &"'								"
			sDef = sDef & " 			,@EMP_NO1 = '" & EMP_NO1 &"'									"
			sDef = sDef & " 			,@EMP_NO2 = '" & EMP_NO2 &"'									"
			sDef = sDef & " 			,@FROM_DATE = '" & FROM_DATE	&"'     				"
			sDef = sDef & " 			,@TO_DATE = '" & TO_DATE &"'									"
			sDef = sDef & " 			,@PRINT_DATE = '" & PRINT_DATE &"'						"			
			sDef = sDef & " 			,@FAC_CODE_FROM = '" & FAC_CODE_FROM &"'			"
			sDef = sDef & " 			,@FAC_CODE_TO = '" & FAC_CODE_TO &"'					"
			sDef = sDef & " 			,@BASE_YEAR = '" & BASE_YEAR &"'							"
			sDef = sDef & " 			,@YEAR_LEN = '" & YEAR_LEN &"'								"
			sDef = sDef & " 			,@JIK_IN = '" & JIK_IN &"'										"
			sDef = sDef & " 			,@BASE_YMD = '" & BASE_YMD &"'								"
			sDef = sDef & " 			,@RCPT_GUBUN = '"& RCPT_GUBUN &"'							"
			sDef = sDef & " 			,@USER_GUBUN = '" & USER_GUBUN &"'						"
			sDef = sDef & " 			,@USER_ID = '" & USER_ID &"'									"
			
			'Response.write sDef
			'Response.End

			Set Rs = Dbcon.Execute(sDef)
			
			
%><!--#include file="../../RsToXml_New.asp" -->		
<%
		End If	
			Rs2.MoveNext
			Wend
			Set Rs2 = Nothing	
	%>	
</NewDataSet>	
