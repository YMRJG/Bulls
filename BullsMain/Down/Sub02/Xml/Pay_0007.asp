<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%
'XML 객체 생성
Set Doc = Server.CreateObject("MSXML2.DomDocument")
dim Base_Ymd
Emp_No = Request("Emp_No")
Base_Year = Request("Base_Year")
Print_Date = Request("Print_Date")

If Print_Date = "" Then
	Print_Date = Left(Now(),10)
End If

sDef = ""
sDef = sDef & " Select "
sDef = sDef & "			 A.Emp_No "
sDef = sDef & "			,A.K_Name "
sDef = sDef & "			,A.Jumin_No1 + '-' +  A.Jumin_No2 as Jumin_No "
sDef = sDef & " 		,Case When IsNull(D.Fac_Front_Name,'') <> '' Then D.Fac_Front_Name 	Else C.Com_Name  End  as Com_Name "
sDef = sDef & " 		,Case When IsNull(D.Fac_Boss_Name,'') <> ''  Then D.Fac_Boss_Name 	Else C.Boss_Name End  as Boss_Name "
sDef = sDef & "     		,D.Fac_Regi_No            		as Regi_No "
sDef = sDef & "			,CONVERT(VARCHAR(10),IsNull(B.Dedu_Count,0) + 1)+' 명' as Dedu_Count"

' 2010년 원천징수부 필드 추가 -2010.06.28 - 이웅 
sDef = sDef & "		  ,Case When IsNull(D.Address,'') = '' Then IsNull(C.Address,'') Else IsNull(D.Address,'') End as Com_Addr "
sDef = sDef & " 		,IsNull(A.Enter_Date,'') as Enter_Date                                                                                  "
sDef = sDef & " 		,IsNull(A.Retire_Date,'') as Retire_Date  																		"
sDef = sDef & " 		,IsNull(E.Inout_Gubun2,'')		as   Inout_Gubun2                                                                       "
sDef = sDef & " 		,IsNull(E.Inout_Gubun3,'')		as   Inout_Gubun3                                                                       "
sDef = sDef & " 		,CONVERT(VARCHAR(10),IsNull(B.Child_Cnt,0)) +' 명'						as   Child_Cnt                                          "

sDef = sDef & " From "
sDef = sDef & "			TB1001 A "
sDef = sDef & "			Left Outer Join	( Select "
sDef = sDef & "						 Emp_No ,Com_Code "
sDef = sDef & "						,IsNull(Sum(Case When Relation = 'A001' and Basic = 'Y' Then 1 Else 0 End),0)  + IsNull(Sum(Case When Relation Not in ('A000','A001') and Basic = 'Y' Then 1 Else 0 End),0) as Dedu_Count"
sDef = sDef & "						,isnull(sum(case when basic = 'y' and relation = 'A021' then 1 else 0 end),0) as Child_Cnt          "
sDef = sDef & "				 	  From  "
sDef = sDef & "						TB1013 "
sDef = sDef & "					  Where "
sDef = sDef & "						Com_Code = '" & Com_Code & "'"
sDef = sDef & "					    And Emp_No = '" & Emp_No &"'"
sDef = sDef & "					  Group by "
sDef = sDef & "					    	Emp_No, Com_Code ) B"

sDef = sDef & "    	On  A.Com_Code = B.Com_Code "
sDef = sDef & "	 	And A.Emp_No = B.Emp_No "

sDef = sDef & "			Left Outer Join ASP_Common.dbo.TB7001 C "
sDef = sDef & "		On  A.Com_Code = C.Com_Code "

sDef = sDef & "			Left Outer Join	ASP_Common.dbo.TB7002 D"
sDef = sDef & "	 	On 	A.Com_Code 	= D.Com_Code"
sDef = sDef & "	 	And A.Fac_Code	= D.Fac_Code"

' 2010년 원천징수부 필드 추가 -2010.06.28 - 이웅 
sDef = sDef & "				Left Outer Join  TB2001 E "
sDef = sDef & "			On 	A.Com_Code = E.Com_Code "
sDef = sDef & "			And A.Emp_No = E.Emp_No"

sDef = sDef & " Where "
sDef = sDef & "			A.Com_Code = '" & Com_Code & "'"
sDef = sDef & "		And A.Emp_No = '" & Emp_No & "'"

If Fac_Code_From <> "" And Fac_Code_To <> "" Then
	sDef = sDef & " And A.Fac_Code Between '" & Fac_Code_From &"' And '" & Fac_Code_To &"'"
End If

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
%>
<root>
<%
If Not(Rs.EOF and Rs.BOF) Then

	While Not Rs.EOF

		K_Name = Rs("K_Name")
		Jumin_No = Rs("Jumin_No")
		Com_Name = Rs("Com_Name")
		Boss_Name = Rs("Boss_Name")
		Regi_No = Rs("Regi_No")
		Dedu_Count = Rs("Dedu_Count")
		Emp_No = Rs("Emp_No")
		Base_Ymd = year(now) & "년" & month(now) & "월" & day(now) & "일"

' 2010년 원천징수부 필드 추가 -2010.06.28 - 이웅
		Com_Addr  		= Rs("Com_Addr")
		Retire_Date 	= Rs("Retire_Date")
		Enter_Date 		= Rs("Enter_Date")
		Inout_Gubun2	= Rs("Inout_Gubun2")
		Inout_Gubun3	= Rs("Inout_Gubun3")
		Child_Cnt		= Rs("Child_Cnt")

		'서브리포트 #1
		sDef = ""
		sDef = sDef & "         Select																																					"
		sDef = sDef & "                    A.Base_Yymm                                                                                                "
		sDef = sDef & " 	          ,Case When  IsNull(B.Jiguk_Yymm,'') <> '' Then IsNull(B.Jiguk_Yymm,'')																						"
		sDef = sDef & " 	                When  IsNull(B.Jiguk_Yymm,'') = '' AND IsNull(C.Tax_Yymm,'') <> ''  Then IsNull(C.Tax_Yymm,'')							"
		sDef = sDef & " 	                Else ''  																				"
		sDef = sDef & " 	           End    					as Jiguk_Yymm                       "
		sDef = sDef & " 	          ,IsNull(B.Emp_No,'')				as Emp_no                 "
		sDef = sDef & " 	          ,IsNull(B.Pay,0)  +  IsNull(C.Pay,0)		as Pay        "
		sDef = sDef & " 	          ,IsNull(B.Bonus,0) +  IsNull(C.Bonus,0)	as Bonus      "
		sDef = sDef & " 	          ,IsNull(C.Allow_Bonus,0)			as Allow_Bonus          "
		sDef = sDef & " 	          ,IsNull(C.All_Stock_Option,0)			as All_Stock_Option	"
		'2009-06-11 권철규 우리사주조합인출금추가
		sDef = sDef & "         ,IsNull(C.All_Esoa_Income,0) 		as All_Esoa_Income"
		'2009-06-11 권철규 우리사주조합인출금추가
		sDef = sDef & " 	          ,IsNull(B.Pay,0)                                                                                                                                                                                                                                                                              "
		sDef = sDef & " 		 			 +IsNull(B.Bonus,0)                                                                                                                                                                                                                                                                            "
		sDef = sDef & " 		  			+IsNull(C.Allow_Bonus,0)                                                                                                                                                                                                                                                                      "
		sDef = sDef & " 		  			+IsNull(C.Pay,0)                                                                                                                                                                                                                                                                              "
		sDef = sDef & " 		 			 +IsNull(C.Bonus,0)                                                                                                                                                                                                                                                                            "
		sDef = sDef & " 		 			 +IsNull(C.All_Esoa_Income,0)                                                                                                                                                                                                                                                                            "
		sDef = sDef & " 		 			 +IsNull(C.All_Stock_Option,0)			as Total_Amt	                                                                                                                                                                                                                                "

		'2010 연말정산 소득세,지방소득세 추가 -2010.07.02 - 이웅
		sDef = sDef & "         ,IsNull(B.Dedu_Amt1,0) as Dedu_Amt1"
		sDef = sDef & "         ,IsNull(B.Dedu_Amt2,0) as Dedu_Amt2"

		sDef = sDef & "         From	  Common.dbo.TB7090 A                                                                                                                                                                                                                                                                           "
		sDef = sDef & "                   Left Outer Join ( 	Select                                                                                                                                                                                                                                                                  "
		sDef = sDef & "            						 Jiguk_Yymm                                                                                                                                                                                                                                             "
		sDef = sDef & "            						,Emp_No                                                                                                                                                                                                                                                 "
		sDef = sDef & "              						,Sum(Case When Seq_No In ('A001','A003','A010') Then Jiguk_Total - IsNull(Etc_TF_Amt,0)  - IsNull(No_Return_Tf_Amt,0) - IsNull(Ngt_Wrk_TF_Amt,0) - IsNull(Frgn_TF_Amt,0) - IsNull(No_Pay_Amt,0) - IsNull(Frgn_Wrk_TF_Amt,0) - IsNull(Upbring_TF_Amt,0) - IsNull(Ngt_Wrk_TF_Amt,0) -IsNull(Frgn_Wrk_TF_Amt,0) - IsNull(Rd_TF_Amt,0) - IsNull(School_TF_Amt,0) Else 0 End) as Pay                 "
		sDef = sDef & "              						,Sum(Case When Seq_No Not In ('A001','A003','A010') Then Jiguk_Total - IsNull(Etc_TF_Amt,0) - IsNull(No_Return_Tf_Amt,0) - IsNull(Ngt_Wrk_TF_Amt,0) - IsNull(Frgn_TF_Amt,0) - IsNull(No_Pay_Amt,0) - IsNull(Frgn_Wrk_TF_Amt,0) - IsNull(Upbring_TF_Amt,0) - IsNull(Ngt_Wrk_TF_Amt,0) - IsNull(Frgn_Wrk_TF_Amt,0) - IsNull(Rd_TF_Amt,0) - IsNull(School_TF_Amt,0) Else 0 End)  as Bonus           "

		'2010 연말정산 소득세,지방소득세 추가 -2010.07.02 - 이웅
		sDef = sDef & "				,IsNull(Sum(Dedu_Amt1),0) As Dedu_Amt1 "
		sDef = sDef & " 			,IsNull(Sum(Dedu_Amt2),0) As Dedu_Amt2 "

		sDef = sDef & " 					From		TB2102                                                                                                                                                                                                                                                  								"
		sDef = sDef & " 					Where		1=1                                                                                                                                                                                                                                                     								"
		sDef = sDef & " 					And             Com_Code = '"& Com_Code &"'                                                                                                                                                                                                                             				"
		sDef = sDef & " 					And		Emp_No = '"& Emp_No &"'                                                                                                                                                                                                                                 									"
		sDef = sDef & " 					And	        Jiguk_Yymm Like '" & Base_Year & "%'                                                                                                                                                                                                                    						"
		sDef = sDef & " 					Group By	 Jiguk_Yymm                                                                                                                                                                                                                                             							"
		sDef = sDef & " 							,Emp_No                                                                                                                                                                                                                                                 										"
		sDef = sDef & "                 ) B                                                                                                                                                                                                                                                                       "
		sDef = sDef & "                 On  A.Base_Yymm = Right(B.Jiguk_Yymm,2)                                                                                                                                                                                                                                   "
		sDef = sDef & "                 Left Outer Join (	Select                                                                                                                                                                                                                                                  "
		sDef = sDef & "                                  	         Com_Code                                                                                                                                                                                                                                       "
		sDef = sDef & "                                  	        ,Emp_No                                                                                                                                                                                                                                         "
		sDef = sDef & "                                  	        ,Tax_Yymm                                                                                                                                                                                                                                       "
		sDef = sDef & " 	 					    													,Sum(Case When Seq_No = 'A001' And (Income_Type <> 'B001' and Income_Type <> 'X001' and Income_Type <> 'X002') Then Tax_Amt - ISNULL(TAX_TF_AMT,0) - ISNULL(NO_RETURN_TF_AMT,0) Else 0 End) as Pay                                              "
		sDef = sDef & " 	 					    													,Sum(Case When Seq_No = 'A002' And (Income_Type <> 'B001' and Income_Type <> 'X001' and Income_Type <> 'X002') Then Tax_Amt - ISNULL(TAX_TF_AMT,0) - ISNULL(NO_RETURN_TF_AMT,0) Else 0 End) as Bonus                                            "
		sDef = sDef & " 	                           	            ,Sum(Case When Income_Type = 'B001' Then Tax_Amt - ISNULL(TAX_TF_AMT,0) - ISNULL(NO_RETURN_TF_AMT,0) Else 0 End) as Allow_Bonus                                                                                                                 "
		sDef = sDef & " 	                           	            ,Sum(Case When Income_Type = 'X001' Then Tax_Amt - ISNULL(TAX_TF_AMT,0) - ISNULL(NO_RETURN_TF_AMT,0) Else 0 End) as All_Stock_Option 		                                                                                                        "
	'2009-06-11 권철규 우리사주조합인출금추가
		sDef = sDef & "                          	            		,Sum(Case When Income_Type = 'X002' Then Tax_Amt - ISNULL(TAX_TF_AMT,0) - ISNULL(NO_RETURN_TF_AMT,0) Else 0 End) as All_Esoa_Income 																																																						"
		sDef = sDef & "                                  	From	    TB2031                                                                                                                                                                                                                                        "
		sDef = sDef & "                                  	Where	    1=1                                                                                                                                                                                                                                           "
		sDef = sDef & "                                  	And	    Com_Code = '"& Com_Code &"'                                                                                                                                                                                                                     "
		sDef = sDef & "                                  	And	    Emp_No = '"& Emp_No &"'                                                                                                                                                                                                                         "
		sDef = sDef & "                                  	And	    Tax_Yymm Like '" & Base_Year & "%'	                                                                                                                                                                                                        		"
		sDef = sDef & "                              		Group By     Com_Code                                                                                                                                                                                                                                     "
		sDef = sDef & " 						    ,Emp_No                                                                                                                                                                                                                                                     							"
		sDef = sDef & " 						    ,Tax_Yymm                                                                                                                                                                                                                                                   							"
		sDef = sDef & "                          ) C                                                                                                                                                                                                                                                              "
		sDef = sDef & "                     On   A.Base_Yymm = Right(C.Tax_Yymm,2)                                                                                                                                                                                                                                "
		sDef = sDef & "         Order By                                                                                                                                                                                                                                                                          "
		sDef = sDef & "             A.Base_Yymm   "

		Set Rs1 = Server.CreateObject("ADODB.Recordset")
		Rs1.Open sDef,Dbcon,1
		jiguk_Cnt = Rs.RecordCount

		'서브리포트 #2
		sDef = ""
		sDef = sDef & " Select																		"
		sDef = sDef & " 		 A.Base_Yymm 												as Base_Yymm		"
		sDef = sDef & " 		,Case When IsNull(B.Jiguk_Yymm,'') <> '' Then IsNull(B.Jiguk_Yymm,'')		                        			"
		sDef = sDef & " 		      When IsNull(B.Jiguk_Yymm,'') = '' and IsNull(C.Tax_Yymm,'') <> '' Then IsNull(C.Tax_Yymm,'')				"
		sDef = sDef & " 		      Else 'z' 															"
		sDef = sDef & " 		 End 													as Jiguk_Yymm		"
		sDef = sDef & " 		,IsNull(B.Emp_No,'') 											as Emp_No		"
		sDef = sDef & " 		,IsNull(B.Frgn_TF_Amt,0) 										as Frgn_TF_Amt 		"
		sDef = sDef & " 		,IsNull(B.Ngt_Wrk_TF_Amt,0)										as Ngt_Wrk_TF_Amt	"
		sDef = sDef & " 		,IsNull(B.RD_TF_Amt,0) 											as RD_TF_Amt 		"
		sDef = sDef & " 		,IsNull(B.Etc_TF_Amt,0) + IsNull(C.TAX_TF_AMT,0)							as Etc_TF_Amt 		"
		sDef = sDef & " 		,IsNull(B.Frgn_Wrk_TF_Amt,0) 										as Frgn_Wrk_TF_Amt 	"
		sDef = sDef & " 		,IsNull(B.Upbring_Tf_Amt,0) 										as Upbring_Tf_Amt 	"
		'2009-06-11 권철규 미신고비과세,비과세 합계 추가
		sDef = sDef & "			,IsNull(B.No_Return_Tf_Amt,0) - IsNull(B.CAR_TF_AMT,0) 															"
		sDef = sDef & "			+IsNull(C.No_Return_Tf_Amt,0) 				as No_Return_Tf_Amt 	"

		'2010-06-28 이웅 학자금비과세 추가
		sDef = sDef & "			,IsNull(B.SCHOOL_TF_AMT,0) as SCHOOL_TF_AMT "

		'2010-06-28 이웅 지급명세 기재 유무에 따른 소계 분리
		sDef = sDef & "			,IsNull(B.Frgn_TF_Amt,0) 				"
		'sDef = sDef & "			+IsNull(B.Ngt_Wrk_TF_Amt,0)			"
		sDef = sDef & "			+IsNull(B.RD_TF_Amt,0) 					"
		sDef = sDef & "			+IsNull(B.Frgn_Wrk_TF_Amt,0) 		"
		sDef = sDef & "			+IsNull(B.SCHOOL_TF_AMT,0) as Subtotal_Tf_Amt 		"
		'sDef = sDef & "			+IsNull(B.Upbring_Tf_Amt,0) 		 				as Subtotal_Tf_Amt 	"

		'2010-06-28	이웅 지급명세 기재 유무에 따른 소계 분리
		sDef = sDef & "			,IsNull(B.Frgn_TF_Amt,0) 				"
		sDef = sDef & "			+IsNull(B.Ngt_Wrk_TF_Amt,0)			"
		sDef = sDef & "			+IsNull(B.RD_TF_Amt,0) 					"
		sDef = sDef & "			+IsNull(B.Etc_TF_Amt,0) 				"
		sDef = sDef & "			+ IsNull(C.TAX_TF_AMT,0)				"
		sDef = sDef & "			+IsNull(B.Frgn_Wrk_TF_Amt,0) 		"
		sDef = sDef & "			+IsNull(B.SCHOOL_TF_AMT,0) 		"
		sDef = sDef & "			+IsNull(B.Upbring_Tf_Amt,0) 					as All_Tf_Amt 	"

		'2010-06-28	이웅 지급명세 기재 유무에 따른 소계 분리
		sDef = sDef & "			,IsNull(B.No_Return_Tf_Amt,0) 	"
		sDef = sDef & "			+IsNull(C.No_Return_Tf_Amt,0) 				as No_All_Tf_Amt 	"
		sDef = sDef & "			,IsNull(B.CAR_TF_AMT,0) 					as CAR_TF_AMT "

		sDef = sDef & " From		COMMON.DBO.TB7090 A                                                                                     			"
		sDef = sDef & " 		Left Outer Join                                                                                         			"
		sDef = sDef & " 		(                                                                                                       			"
		sDef = sDef & " 			Select                                                                                          			"
		sDef = sDef & "  				A.Jiguk_Yymm,                                                                           			"
		sDef = sDef & "  				A.Emp_No,                                                                               			"
		sDef = sDef & "  				IsNull(Sum(A.Frgn_TF_Amt),0)   		as Frgn_TF_Amt,                                 			"
		sDef = sDef & "  				IsNull(Sum(A.Ngt_Wrk_TF_Amt),0)   	as Ngt_Wrk_TF_Amt,                              			"
		sDef = sDef & "  				0					as RD_TF_Amt                                    			"
		' --	'근로소득 원천징수부 수정사항 2008-05-29 권철규                                                                                 			"
		' --	'그박에 비과세 금액에서 외국인 비과세 금액 제외 (별도 필드로 분리)                                                              			"
		' --	'외국인근로자(외국인비과세), 출산보육수당 항목추가                                                                              			"
		sDef = sDef & "  				,IsNull(Sum(Etc_TF_Amt),0)					   as Etc_TF_Amt 				"
		sDef = sDef & "  				,IsNull(Sum(Frgn_Wrk_TF_Amt),0)					   as Frgn_Wrk_TF_Amt				"
		sDef = sDef & "  				,IsNull(Sum(Upbring_Tf_Amt),0)					   as Upbring_Tf_Amt 				"
		'2009-06-11 권철규 미신고비과세 추가
		sDef = sDef & "         ,IsNull(Sum(No_Return_Tf_Amt),0)					 as No_Return_Tf_Amt 	"
		
		'2009-06-11 권철규 미신고비과세 추가
		sDef = sDef & "         ,IsNull(Sum(CAR_TF_AMT),0)					 as CAR_TF_AMT 	"

		'2010-06-28 이웅 학자금비과세 추가
		sDef = sDef & "         		,IsNull(Sum(SCHOOL_TF_AMT),0)					 as SCHOOL_TF_AMT 	"

		sDef = sDef & " 			From	TB2102 A                                                                                			"
		sDef = sDef & " 			LEFT OUTER JOIN ( "
		sDef = sDef & " 				SELECT	A.COM_CODE, A.JIGUK_YYMM, A.SEQ_NO "
		sDef = sDef & " 					,	COMMON.DBO.F_LMT_VALUE(   "
		sDef = sDef & " 					ISNULL(SUM( "
		sDef = sDef & " 			    CASE WHEN B.ITEM_SEQ_NO = '1' THEN A.JIGUK_AMT1 ELSE 0 END +  CASE WHEN B.ITEM_SEQ_NO = '2' THEN A.JIGUK_AMT2 ELSE 0 END "
		sDef = sDef & " 					+ CASE WHEN B.ITEM_SEQ_NO = '3' THEN A.JIGUK_AMT3 ELSE 0 END +  CASE WHEN B.ITEM_SEQ_NO = '4' THEN A.JIGUK_AMT4 ELSE 0 END "
    sDef = sDef & " 					+ CASE WHEN B.ITEM_SEQ_NO = '5' THEN A.JIGUK_AMT5 ELSE 0 END +  CASE WHEN B.ITEM_SEQ_NO = '6' THEN A.JIGUK_AMT6 ELSE 0 END "
		sDef = sDef & " 					+ CASE WHEN B.ITEM_SEQ_NO = '7' THEN A.JIGUK_AMT7 ELSE 0 END +  CASE WHEN B.ITEM_SEQ_NO = '8' THEN A.JIGUK_AMT8 ELSE 0 END "
		sDef = sDef & " 					+ CASE WHEN B.ITEM_SEQ_NO = '9' THEN A.JIGUK_AMT9 ELSE 0 END +  CASE WHEN B.ITEM_SEQ_NO = '10' THEN A.JIGUK_AMT10 ELSE 0 END "
		sDef = sDef & " 					+ CASE WHEN B.ITEM_SEQ_NO = '11' THEN A.JIGUK_AMT11 ELSE 0 END +  CASE WHEN B.ITEM_SEQ_NO = '12' THEN A.JIGUK_AMT12 ELSE 0 END "
		sDef = sDef & " 					+ CASE WHEN B.ITEM_SEQ_NO = '13' THEN A.JIGUK_AMT13 ELSE 0 END +  CASE WHEN B.ITEM_SEQ_NO = '14' THEN A.JIGUK_AMT14 ELSE 0 END "
		sDef = sDef & " 					+ CASE WHEN B.ITEM_SEQ_NO = '15' THEN A.JIGUK_AMT15 ELSE 0 END +  CASE WHEN B.ITEM_SEQ_NO = '16' THEN A.JIGUK_AMT16 ELSE 0 END "
		sDef = sDef & " 					+ CASE WHEN B.ITEM_SEQ_NO = '17' THEN A.JIGUK_AMT17 ELSE 0 END +  CASE WHEN B.ITEM_SEQ_NO = '18' THEN A.JIGUK_AMT18 ELSE 0 END "
		sDef = sDef & " 					+ CASE WHEN B.ITEM_SEQ_NO = '19' THEN A.JIGUK_AMT19 ELSE 0 END +  CASE WHEN B.ITEM_SEQ_NO = '20' THEN A.JIGUK_AMT20 ELSE 0 END "
		sDef = sDef & " 					+ CASE WHEN B.ITEM_SEQ_NO = '21' THEN A.JIGUK_AMT21 ELSE 0 END +  CASE WHEN B.ITEM_SEQ_NO = '22' THEN A.JIGUK_AMT22 ELSE 0 END "
		sDef = sDef & " 					+ CASE WHEN B.ITEM_SEQ_NO = '23' THEN A.JIGUK_AMT23 ELSE 0 END +  CASE WHEN B.ITEM_SEQ_NO = '24' THEN A.JIGUK_AMT24 ELSE 0 END "
		sDef = sDef & " 					+ CASE WHEN B.ITEM_SEQ_NO = '25' THEN A.JIGUK_AMT25 ELSE 0 END +  CASE WHEN B.ITEM_SEQ_NO = '26' THEN A.JIGUK_AMT26 ELSE 0 END "
		sDef = sDef & " 					+ CASE WHEN B.ITEM_SEQ_NO = '27' THEN A.JIGUK_AMT27 ELSE 0 END +  CASE WHEN B.ITEM_SEQ_NO = '28' THEN A.JIGUK_AMT28 ELSE 0 END "
		sDef = sDef & " 					+ CASE WHEN B.ITEM_SEQ_NO = '29' THEN A.JIGUK_AMT29 ELSE 0 END +  CASE WHEN B.ITEM_SEQ_NO = '30' THEN A.JIGUK_AMT30 ELSE 0 END "
		sDef = sDef & " 					),0) , 200000,'A001')        AS CAR_TF_AMT "
		sDef = sDef & " 				FROM	TB2102 A "
		sDef = sDef & " 					INNER JOIN ASP_COMMON.DBO.TB7012 B ON (A.COM_CODE = B.COM_CODE AND A.SEQ_NO = B.SEQ_NO AND A.JIGUK_YYMM = B.JIGUK_YYMM ) "
		sDef = sDef & " 				WHERE	1=1 "
		sDef = sDef & " 					AND		A.COM_CODE = '" & COM_CODE & "'"
		sDef = sDef & " 					AND		A.EMP_NO = '" & EMP_NO & "'"
		sDef = sDef & " 					And		A.Jiguk_Yymm	like '" & BASE_YEAR & "%'"
		sDef = sDef & " 					And		B.TF_CODE = 'A102'"
		sDef = sDef & " 				GROUP BY A.COM_CODE, A.JIGUK_YYMM, A.SEQ_NO "
		sDef = sDef & " 				) B ON ( A.COM_CODE = B.COM_CODE AND A.JIGUK_YYMM = B.JIGUK_YYMM AND A.SEQ_NO = B.SEQ_NO ) "
	  sDef = sDef & " 					LEFT OUTER JOIN TB2001 C ON (A.COM_CODE = C.COM_CODE AND A.EMP_NO = C.EMP_NO ) "
		sDef = sDef & " 					LEFT OUTER JOIN ASP_COMMON.DBO.TB7061 D ON ( A.COM_CODE = D.COM_CODE ) "
		sDef = sDef & " 			Where	1=1                                                                                     			"
		sDef = sDef & "  			and	A.Com_Code = '" & Com_Code & "'                                                         			"
		sDef = sDef & " 			and	A.Emp_No = '" & Emp_No & "'                                                             			"
		sDef = sDef & " 			and	A.Jiguk_Yymm Like '" & Base_Year & "%'                                                  			"
		sDef = sDef & " 			Group By A.Jiguk_Yymm,                                                                          			"
		sDef = sDef & "  				 A.Emp_No                                                                               			"
		sDef = sDef & " 		) B                                                                                                     			"
		sDef = sDef & " 		On Right(A.Base_Yymm,2) = Right(B.Jiguk_Yymm,2)                                                         			"
		sDef = sDef & " 		Left Outer Join                                                                                         			"
		sDef = sDef & " 		(	                                                                                                			"
		sDef = sDef & " 			Select                                                                                          			"
		sDef = sDef & "                   	             Com_Code                                                                           			"
		sDef = sDef & "                   	            ,Emp_No                                                                             			"
		sDef = sDef & "                   	            ,Tax_Yymm                                                                           			"
		sDef = sDef & "                   	            ,Sum(ISNULL(TAX_TF_AMT,0))	 as TAX_TF_AMT 		                                			"
		sDef = sDef & "                          	      ,Sum(ISNULL(No_Return_Tf_Amt,0))	 as No_Return_Tf_Amt "
		'sDef = sDef & "                          	      ,Sum(ISNULL(CAR_TF_AMT,0))	 as CAR_TF_AMT "
		sDef = sDef & "                          	      ,0 as FRGN_WRK_TF_AMT "
		sDef = sDef & "                   	From	    TB2031                                                                              			"
		sDef = sDef & "                   	Where	    1=1	                                                                                			"
		sDef = sDef & "  			And	    Com_Code = '" & Com_Code & "'                                                       			"
		sDef = sDef & " 			And	    Emp_No = '" & Emp_No & "'                                                           			"
		sDef = sDef & "                   	And	    Tax_Yymm Like '" & Base_Year & "%'                                                  			"
		sDef = sDef & "               		Group By    Com_Code                                                                            			"
		sDef = sDef & " 				   ,Emp_No                                                                              			"
		sDef = sDef & " 				   ,Tax_Yymm                                                                            			"
		sDef = sDef & "           ) C                                                                                                           			"
		sDef = sDef & "      On   A.Base_Yymm = Right(C.Tax_Yymm,2) 	                                                                        			"
		sDef = sDef & " Order By	A.Base_Yymm                                                                                             			"

		Set Rs2 = Server.CreateObject("ADODB.Recordset")
		Rs2.Open sDef,Dbcon,1
		NDadu_Cnt = Rs2.RecordCount

		'서브리포트 #3
		sDef = ""
		sDef = sDef & " select															"
		sDef = sDef & " 		 A.Base_Yymm                                                                                            "
		sDef = sDef & " 		,IsNull(B.Jiguk_Yymm,'z') 	as 	Jiguk_Yymm                                                      "
		sDef = sDef & " 		,IsNull(B.Emp_No,'') 		as 	Emp_No                                                          "
		sDef = sDef & " 		,IsNull(B.d1,0)			as	Dedu_Amt1                                                       "
		sDef = sDef & " 		,IsNull(B.d2,0)			as	Dedu_Amt2                                                       "
		sDef = sDef & " 		,IsNull(B.d4,0)			as	Dedu_Amt4                                                       "
		sDef = sDef & " 		,IsNull(B.d5,0)			as	Dedu_Amt5                                                       "
		sDef = sDef & " 		,IsNull(B.d6,0)			as	Dedu_Amt6                                                       "
		sDef = sDef & " 		,IsNull(B.d7,0)			as	Dedu_Amt7                                                       "
		sDef = sDef & " from            Common.dbo.TB7090 A                                                                                     "
		sDef = sDef & " 		left outer join (                                                                                       "
		sDef = sDef & " 			select                                                                                          "
		sDef = sDef & " 				a.com_code,                                                                             "
		sDef = sDef & " 				a.emp_no,                                                                               "
		sDef = sDef & " 				a.jiguk_yymm,                                                                           "
		sDef = sDef & " 				isnull(sum(deduamt1),0)	as d1,                                                          "
		sDef = sDef & " 				isnull(sum(deduamt2),0)	as d2,                                                          "
		sDef = sDef & " 				isnull(sum(deduamt4),0)	as d4,                                                          "
		sDef = sDef & " 				isnull(sum(deduamt5),0)	as d5,                                                          "
		sDef = sDef & " 				isnull(sum(deduamt6),0)	as d6,                                                          "
		sDef = sDef & " 				isnull(sum(deduamt7),0)	as d7                                                           "
		sDef = sDef & " 			from(                                                                                           "
		sDef = sDef & " 				select                                                                                  "
		sDef = sDef & " 					 A.com_code                                                                     "
		sDef = sDef & " 					,A.emp_no                                                                       "
		sDef = sDef & "                             		,A.jiguk_yymm                                                                   "
		sDef = sDef & " 					,a.seq_no                                                                       "
		sDef = sDef & " 					,Case when A.Item_Seq_No = '01' then A.dedu_amt else 0 end	as deduamt1     "
		sDef = sDef & " 					,Case when A.Item_Seq_No = '02' then A.dedu_amt else 0 end	as deduamt2     "
		sDef = sDef & " 					,(case when A.Item_Seq_No = '03' then A.dedu_amt else 0 end)                    "
		sDef = sDef & " 					+(case when A.Dedu_Type = 'A011' then A.dedu_amt else 0 end)	as deduamt4     "
		sDef = sDef & " 					,(case when A.Item_Seq_No = '04' then A.dedu_amt else 0 end)                    "
		sDef = sDef & " 					+(case when A.Dedu_Type = 'A005' then A.dedu_amt else 0 end)                    "
		sDef = sDef & " 					+(case when A.Dedu_Type = 'A024' then A.dedu_amt else 0 end)                    "
		sDef = sDef & " 					+(case when A.Dedu_Type = 'A006' then A.dedu_amt else 0 end)	as deduamt5     "
		sDef = sDef & " 					,(case when A.Item_Seq_No = '05' then A.dedu_amt else 0 end)                    "
		sDef = sDef & " 					+(case when A.Dedu_Type = 'A007' then A.dedu_amt else 0 end)	as deduamt6     "
		sDef = sDef & " 					,(case when A.Dedu_Type = 'A008' then A.dedu_amt else 0 end)	as deduamt7     "
		sDef = sDef & "  				from	dbo.vwtb7022tb2102  A                                                           "
		sDef = sDef & " 				Where	1=1                                                                             "
		sDef = sDef & "  				And	A.Com_Code = '" & Com_Code & "'                                                 "
		sDef = sDef & " 				and 	A.Emp_No = '" & Emp_No & "'                                                     "
		sDef = sDef & " 				and	A.Jiguk_Yymm Like '" & Base_Year & "%'                                          "
		sDef = sDef & " 				) a                                                                                     "
		sDef = sDef & " 				left outer join Tb2102 B                                                                "
		sDef = sDef & " 				on A.Com_Code = B.Com_Code                                                              "
		sDef = sDef & " 				And A.Emp_No = B.Emp_No                                                                 "
		sDef = sDef & " 				And A.jiguk_yymm = B.jiguk_yymm                                                         "
		sDef = sDef & " 				And A.Seq_No = B.Seq_No                                                                 "
		sDef = sDef & " 				Left Outer Join	TB1001 E                                                                "
		sDef = sDef & " 				On A.Com_Code = E.Com_Code                                                              "
		sDef = sDef & " 				And A.Emp_No = E.Emp_No                                                                 "
		sDef = sDef & " 			where	1=1                                                                             	"
		sDef = sDef & " 		group by                                                                                                "
		sDef = sDef & " 				a.emp_no,                                                                               "
		sDef = sDef & " 				a.jiguk_yymm,                                                                           "
		sDef = sDef & " 				a.com_code                                                                              "
		sDef = sDef & " 	) b                                                                                                             "
		sDef = sDef & " 	on A.Base_Yymm = Substring(B.Jiguk_Yymm,6,2)                                                                    "
		sDef = sDef & " 	where	1=1                                                                                                     "
		sDef = sDef & " 	Order By	A.Base_Yymm                                                                                     "

		Set Rs3 = Server.CreateObject("ADODB.Recordset")

		Rs3.Open sDef,Dbcon,1

		Collect = Rs3.RecordCount
%>
	<Com_Name><%=Com_Name%></Com_Name>
	<Boss_Name><%=Boss_Name%></Boss_Name>
	<Regi_No><%=Regi_No%></Regi_No>
	<Print_Date><%=Base_Ymd%></Print_Date>
	<Base_Year><%=Base_Year%></Base_Year>
	<Com_Addr><%=Com_Addr%></Com_Addr>
	<Emp_List id="<%=Emp_No%>">
		<Emp_No><%=Emp_No%></Emp_No>
		<K_Name><%=K_Name%></K_Name>
		<Jumin_No><%=Jumin_No%></Jumin_No>
		<Enter_Date><%=Enter_Date%></Enter_Date>
		<Retire_Date><%=Retire_Date%></Retire_Date>
		<Dedu_Count><%=Dedu_Count%></Dedu_Count>
		<Inout_Gubun2><%=Inout_Gubun2%></Inout_Gubun2>
		<Inout_Gubun3><%=Inout_Gubun3%></Inout_Gubun3>
		<Child_Cnt><%=Child_Cnt%></Child_Cnt>
		<jiguk id="<%=Emp_No%>">
		<%
			While Not Rs1.EOF
		%>
			<jiguk_Sub1>
				<JBase_Yymm><%=Rs1("Base_Yymm")%></JBase_Yymm>
				<Jiguk_Yymm><%=Replace(Rs1("Jiguk_Yymm"),"z","")%></Jiguk_Yymm>
				<JEmp_No><%=Rs1("Emp_No")%></JEmp_No>
				<Pay><%=Rs1("Pay")%></Pay>
				<Bonus><%=Rs1("Bonus")%></Bonus>
				<Allow_Bonus><%=Rs1("Allow_Bonus")%></Allow_Bonus>
				<All_Esoa_Income><%=Rs1("All_Esoa_Income")%></All_Esoa_Income>
				<Total_Amt><%=Rs1("Total_Amt")%></Total_Amt>
				<DEDU_AMT1><%=Rs1("Dedu_Amt1")%></DEDU_AMT1>
				<DEDU_AMT2><%=Rs1("Dedu_Amt2")%></DEDU_AMT2>
			</jiguk_Sub1>
		<%
				Rs1.MoveNext
			Wend
			Set Rs1 = Nothing
		%>
		</jiguk>
		<NDadu id="<%=Emp_No%>">
		<%
			While Not Rs2.EOF
		%>
		<NDadu_Sub1>
			<NBase_Yymm><%=Rs2("Base_Yymm")%></NBase_Yymm>
			<NJiguk_Yymm><%=Replace(Rs2("Jiguk_Yymm"),"z","")%></NJiguk_Yymm>
			<NEmp_No><%=Rs2("Emp_No")%></NEmp_No>
			<NFrgn_TF_Amt><%=Rs2("Frgn_TF_Amt")%></NFrgn_TF_Amt>
			<Ngt_Wrk_TF_Amt><%=Rs2("Ngt_Wrk_TF_Amt")%></Ngt_Wrk_TF_Amt>
			<RD_TF_Amt><%=Rs2("RD_TF_Amt")%></RD_TF_Amt>
			<SCHOOL_TF_AMT><%=Rs2("SCHOOL_TF_AMT")%></SCHOOL_TF_AMT>
			<Etc_TF_Amt><%=Rs2("Etc_TF_Amt")%></Etc_TF_Amt>
			<Frgn_Wrk_TF_Amt><%=Rs2("Frgn_Wrk_TF_Amt")%></Frgn_Wrk_TF_Amt>
			<Upbring_Tf_Amt><%=Rs2("Upbring_Tf_Amt")%></Upbring_Tf_Amt>
			<No_Return_Tf_Amt><%=Rs2("No_Return_Tf_Amt")%></No_Return_Tf_Amt>
			<Subtotal_Tf_Amt><%=Rs2("Subtotal_Tf_Amt")%></Subtotal_Tf_Amt>
			<All_Tf_Amt><%=Rs2("All_Tf_Amt")%></All_Tf_Amt>
			<No_All_Tf_Amt><%=Rs2("No_All_Tf_Amt")%></No_All_Tf_Amt>
			<CAR_TF_AMT><%=Rs2("CAR_TF_AMT")%></CAR_TF_AMT>
		</NDadu_Sub1>
		<%
				Rs2.movenext
			Wend
			Set Rs2 = Nothing
			For i=1 To 12-NDadu_Cnt
		%>
		<NDadu_Sub1>
			<NBase_Yymm></NBase_Yymm>
			<NJiguk_Yymm></NJiguk_Yymm>
			<NEmp_No></NEmp_No>
			<NFrgn_TF_Amt></NFrgn_TF_Amt>
			<Ngt_Wrk_TF_Amt></Ngt_Wrk_TF_Amt>
			<RD_TF_Amt></RD_TF_Amt>
			<Etc_TF_Amt></Etc_TF_Amt>
			<Frgn_Wrk_TF_Amt></Frgn_Wrk_TF_Amt>
			<Upbring_Tf_Amt></Upbring_Tf_Amt>
			<No_Return_Tf_Amt></No_Return_Tf_Amt>
			<CAR_TF_AMT></CAR_TF_AMT>
		</NDadu_Sub1>
		<%
			Next
		%>
		</NDadu>
		<Collect id="<%=Emp_No%>">
		<%
			While Not Rs3.EOF
		%>
		<Collect_Sub1>
			<CBase_Yymm><%=Rs3("Base_Yymm")%></CBase_Yymm>
			<CJiguk_Yymm><%=Replace(Rs3("Jiguk_Yymm"),"z","")%></CJiguk_Yymm>
			<CEmp_No><%=Rs3("Emp_No")%></CEmp_No>
			<Dedu_Amt1><%=Rs3("Dedu_Amt1")%></Dedu_Amt1>
			<Dedu_Amt2><%=Rs3("Dedu_Amt2")%></Dedu_Amt2>
			<Dedu_Amt4><%=Rs3("Dedu_Amt4")%></Dedu_Amt4>
			<Dedu_Amt5><%=Rs3("Dedu_Amt5")%></Dedu_Amt5>
			<Dedu_Amt6><%=Rs3("Dedu_Amt6")%></Dedu_Amt6>
			<Dedu_Amt7><%=Rs3("Dedu_Amt7")%></Dedu_Amt7>
			<Boss_Name><%="<![CDATA[" & Boss_Name & "]]>"%></Boss_Name>
			<Print_Date><%=Print_Date%></Print_Date>
		</Collect_Sub1>
		<%
				Rs3.movenext
			Wend
			Set Rs3 = Nothing
			For i=1 To 12-Collect
		%>
		<Collect_Sub1>
			<CBase_Yymm></CBase_Yymm>
			<CJiguk_Yymm></CJiguk_Yymm>
			<CEmp_No></CEmp_No>
			<Dedu_Amt1></Dedu_Amt1>
			<Dedu_Amt2></Dedu_Amt2>
			<Dedu_Amt4></Dedu_Amt4>
			<Dedu_Amt5></Dedu_Amt5>
			<Dedu_Amt6></Dedu_Amt6>
			<Dedu_Amt7></Dedu_Amt7>
			<Boss_Name><%="<![CDATA[" & Boss_Name & "]]>"%></Boss_Name>
			<Print_Date><%=Print_Date%></Print_Date>
		</Collect_Sub1>
		<%
			Next
		%>
		</Collect>
	</Emp_List>
<%
	Rs.movenext
	Wend
	Set Rs = Nothing
Else
%>
	<Emp_List id="">
		<Emp_No>0</Emp_No>
		<K_Name></K_Name>
		<Jumin_No></Jumin_No>
		<Dedu_Count></Dedu_Count>
		<jiguk id="">
			<jiguk_Sub1>
				<JBase_Yymm></JBase_Yymm>
				<Jiguk_Yymm></Jiguk_Yymm>
				<JEmp_No></JEmp_No>
				<Pay></Pay>
				<Bonus></Bonus>
				<Allow_Bonus></Allow_Bonus>
				<All_Esoa_Income></All_Esoa_Income>
				<Total_Amt></Total_Amt>
			</jiguk_Sub1>
		</jiguk>
		<NDadu id="">
			<NDadu_Sub1>
				<NBase_Yymm></NBase_Yymm>
				<NJiguk_Yymm></NJiguk_Yymm>
				<NEmp_No></NEmp_No>
				<NFrgn_TF_Amt></NFrgn_TF_Amt>
				<Ngt_Wrk_TF_Amt></Ngt_Wrk_TF_Amt>
				<RD_TF_Amt></RD_TF_Amt>
				<Etc_TF_Amt></Etc_TF_Amt>
				<Frgn_Wrk_TF_Amt></Frgn_Wrk_TF_Amt>
				<Upbring_Tf_Amt></Upbring_Tf_Amt>
				<No_Return_Tf_Amt></No_Return_Tf_Amt>
			</NDadu_Sub1>
		</NDadu>
		<Collect id="">
			<Collect_Sub1>
				<CBase_Yymm></CBase_Yymm>
				<CJiguk_Yymm></CJiguk_Yymm>
				<CEmp_No></CEmp_No>
				<Dedu_Amt1></Dedu_Amt1>
				<Dedu_Amt2></Dedu_Amt2>
				<Dedu_Amt4></Dedu_Amt4>
				<Dedu_Amt5></Dedu_Amt5>
				<Dedu_Amt6></Dedu_Amt6>
				<Dedu_Amt7></Dedu_Amt7>
				<Boss_Name></Boss_Name>
				<Print_Date></Print_Date>
			</Collect_Sub1>
		</Collect>
	</Emp_List>
<%
End If
%></root><%
Set Doc = Nothing
%><!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
