<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%
'XML 객체 생성
Set Doc = Server.CreateObject("MSXML2.DomDocument")

'/**** 중도연말정산에서 넘어오는 사번 ****/
Emp_No = Request("Emp_No")

'/**** 연말정산에서 넘어오는 사번 ****/
Target_All = Request("Target_All")
Emp_No1 = Request("Emp_No1")
Emp_No2 = Request("Emp_No2")
Base_Year = Request("Base_Year")
Target_All = Request("Target_All")
Base_Ymd = Request("Base_Ymd")
Fac_Code_To = Request("Fac_Code_To")
Fac_Code_From = Request("Fac_Code_From")

'/**** 중도연말정산 출력시 Emp_No1 = Emp_No2 = Emp_No ****/
If Emp_No = "" Then
	If Target_All = "On" Then
		Emp_No1 = "0000000000"
		Emp_No2 = "zzzzzzzzzz"
	End If
	Year_Len = "N"
	Max_Base_Yymm = Base_Year & "-12"
	
Else
	Emp_No1 = Emp_No
	Emp_No2 = Emp_No
	Year_Len = "Y"
	Max_Base_Yymm = Base_Year
End IF

sDef = ""
sDef = sDef & " Select 													"
sDef = sDef & "			 A.Emp_No 										"
sDef = sDef & "			,B.Base_Year 										"
sDef = sDef & "			,IsNull(B.Enter_Date,'') 						as Enter_Date	"
sDef = sDef & "			,IsNull(B.Retire_Date,'') 						as Retire_Date	"
sDef = sDef & "			,A.K_Name 										"
sDef = sDef & "			,A.Jumin_No1 + '-' +  A.Jumin_No2 					as Jumin_No	"
sDef = sDef & " 		,Case When IsNull(D.Fac_Front_Name,'') <> '' Then D.Fac_Front_Name			"
sDef = sDef & " 		      Else C.Com_Name									"
sDef = sDef & " 		End  									as Com_Name	"
sDef = sDef & " 		,Case When IsNull(D.Fac_Boss_Name,'') <> ''  Then D.Fac_Boss_Name			"
sDef = sDef & " 		      Else C.Boss_Name									"
sDef = sDef & " 		 End  									as Boss_Name 	"
sDef = sDef & "     		,D.Fac_Regi_No            						as Regi_No 	"
sDef = sDef & "			,CONVERT(VARCHAR(10),(Case When B.Wife_Dedu > 0 Then 1 Else 0 End)			"
sDef = sDef & " 		+ IsNull(B.Family_Cnt,0) + 1)+' 명' 					as Dedu_Count   "


sDef = sDef & " 						,IsNull(B.Com_Addr,'') 			as   Com_Addr                                                                           "
sDef = sDef & " 						,IsNull(B.Inout_Gubun2,'')		as   Inout_Gubun2                                                                       "
sDef = sDef & " 						,IsNull(B.Inout_Gubun3,'')		as   Inout_Gubun3                                                                       "
sDef = sDef & " 						,CASE WHEN IsNull(E.Frgner_Entry_1,'')='Y' and IsNull(E.Frgner_Entry_2,'')='Y' and IsNull(E.Frgner_Entry_3,'')='Y' THEN '정부간협약'	"
sDef = sDef & " 						  WHEN IsNull(E.Frgner_Entry_1,'')='Y' and IsNull(E.Frgner_Entry_2,'')='Y' and IsNull(E.Frgner_Entry_3,'')='N' THEN '정부간협약' "
sDef = sDef & " 						  WHEN IsNull(E.Frgner_Entry_1,'')='Y' and IsNull(E.Frgner_Entry_2,'')='N' and IsNull(E.Frgner_Entry_3,'')='Y' THEN '정부간협약'    "
sDef = sDef & " 						  WHEN IsNull(E.Frgner_Entry_1,'')='Y' and IsNull(E.Frgner_Entry_2,'')='N' and IsNull(E.Frgner_Entry_3,'')='N' THEN '정부간협약'   "
sDef = sDef & " 						  WHEN IsNull(E.Frgner_Entry_1,'')='N' and IsNull(E.Frgner_Entry_2,'')='Y' and IsNull(E.Frgner_Entry_3,'')='Y' THEN '기술도입협약'   "
sDef = sDef & " 						  WHEN IsNull(E.Frgner_Entry_1,'')='N' and IsNull(E.Frgner_Entry_2,'')='Y' and IsNull(E.Frgner_Entry_3,'')='N' THEN '기술도입협약'   "
sDef = sDef & " 						  WHEN IsNull(E.Frgner_Entry_1,'')='N' and IsNull(E.Frgner_Entry_2,'')='N' and IsNull(E.Frgner_Entry_3,'')='Y' THEN '조특법상감면'   "
sDef = sDef & " 						 ELSE '' END		as   Frgner_Entry   "
sDef = sDef & " 						,IsNull(E.RD_EndDate,'')			as   RD_EndDate                                                                       "
sDef = sDef & " 						,IsNull(E.RD_ApplyDate,'')			as   RD_ApplyDate                                                                       "
sDef = sDef & " 						,IsNull(E.RD_Offer_Date,'')			as   RD_Offer_Date                                                                       "
sDef = sDef & " 						,CONVERT(VARCHAR(10),IsNull(F.Child_Cnt,0)) +' 명'						as   Child_Cnt                                                                       "

sDef = sDef & " From 		TB1001 A 										"
sDef = sDef & "			Left Outer Join TB6002 B								"
sDef = sDef & "    		On A.Com_Code = B.Com_Code 								"
sDef = sDef & "	 		And A.Emp_No = B.Emp_No 								"
sDef = sDef & "			Left Outer Join ASP_Common.dbo.TB7001 C 						"
sDef = sDef & "			On A.Com_Code = C.Com_Code 								"
sDef = sDef & "			Left Outer Join	ASP_Common.dbo.TB7002 D							"
sDef = sDef & "	 		On A.Com_Code = D.Com_Code								"
sDef = sDef & "	 		And A.Fac_Code	= D.Fac_Code								"


sDef = sDef & "  						Left Outer Join TB6001  E                                                                                               "
sDef = sDef & "      					On  B.Com_Code = E.Com_Code                                                                                             "
sDef = sDef & " 	 					And B.Emp_No = E.Emp_No                                                                                                 "
sDef = sDef & " 	 					And B.Base_Year = E.Base_Year                                                                                           "
sDef = sDef & "						    Left Outer Join                                                                                                             "
sDef = sDef & "										(SELECT A.COM_CODE                                                                                          "
sDef = sDef & "												,A.BASE_YEAR                                                                                        "
sDef = sDef & "												,A.EMP_NO                                                                                           "
sDef = sDef & "												,isnull(sum(case when basic = 'y' and relation = 'A021' then 1 else 0 end),0) as Child_Cnt          "
sDef = sDef & "											FROM TB6004 A                                                                                           "
sDef = sDef & "										 WHERE 1=1                                                                                                  "
sDef = sDef & "											AND A.COM_CODE = '" & Com_Code & "'                                                                                 "
sDef = sDef & "										GROUP BY A.COM_CODE	,A.BASE_YEAR ,A.EMP_NO) F                                                               "
sDef = sDef & "      					On  B.Com_Code = F.Com_Code                                                                                             "
sDef = sDef & " 	 					And B.Emp_No = F.Emp_No                                                                                                 "
sDef = sDef & " 	 					And B.Base_Year = F.Base_Year																			"


sDef = sDef & " Where 		1=1											"
sDef = sDef & "	And		A.Com_Code = '" & Com_Code & "'								"
sDef = sDef & "	And 		B.Base_Year = '" & Base_Year & "'							"
sDef = sDef & "	And 		B.Mid_Calcu_YN = '"& Year_Len  &"'							"
sDef = sDef & "	And 		A.Emp_No Between '" & Emp_No1 &"' And '"& Emp_No2 &"'					"
If Fac_Code_From <> "" And Fac_Code_To <> "" Then
	sDef = sDef & " And 		A.Fac_Code Between '" & Fac_Code_From &"' And '" & Fac_Code_To &"'		"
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
%>
<root>
<%
If Not(Rs.BOF or Rs.EOF) Then

	While Not Rs.EOF
	
		Base_Year = Rs("Base_Year")
		K_Name = Rs("K_Name")
		Jumin_No = Rs("Jumin_No")
		Com_Name = Rs("Com_Name")
		Boss_Name = Rs("Boss_Name")
		Regi_No = Rs("Regi_No")
		Dedu_Count = Rs("Dedu_Count")
		Emp_No = Rs("Emp_No")
		Retire_Date = Rs("Retire_Date")
		Enter_Date = Rs("Enter_Date")
		
	
		Com_Addr  		= Rs("Com_Addr")
		Inout_Gubun2	= Rs("Inout_Gubun2")		
		Inout_Gubun3	= Rs("Inout_Gubun3")
		RD_EndDate		= Rs("RD_EndDate")
		RD_ApplyDate	= Rs("RD_ApplyDate")
		RD_Offer_Date	= Rs("RD_Offer_Date")
		Frgner_Entry	= Rs("Frgner_Entry")										
		Child_Cnt		= Rs("Child_Cnt")		
		
		'연계사번의 연말정산 내역을 찾는다(중도정산일시만)
		sDef = ""
		sDef = sDef & " Select "
		sDef = sDef & " 		 IsNull(Max(D.Base_Year),'')	 as Link_Base_Year "
		'연말정산 사번의 입사일,재일사일 체크
		sDef = sDef & " 		,Substring(IsNull(Case When IsNull(A.ReEnter_Date,'') <> '' Then A.ReEnter_Date Else A.Enter_Date End,''),1,7) as Me_Enter_Date  "
		'연계사번의 입사일, 제입사일 체크
		sDef = sDef & " 		,Substring(IsNull(Case When IsNull(C.ReEnter_Date,'') <> '' Then C.ReEnter_Date Else C.Enter_Date End,''),1,7) as Link_Enter_Date "
		sDef = sDef & " From "
		sDef = sDef & " 		TB1001 A "
		sDef = sDef & " 		Left Outer Join TB6001 B "
		sDef = sDef & " 		On A.Com_Code = B.Com_Code "
		sDef = sDef & " 		And A.Emp_No = B.Emp_No "      
		sDef = sDef & " 		Left Outer Join TB1001 C "
		sDef = sDef & " 		On A.Com_Code = C.Com_Code "
		sDef = sDef & " 		And B.Linked_Emp_No = C.Emp_No "
		sDef = sDef & " 		Left Outer Join TB6001 D "
		sDef = sDef & " 		On A.Com_Code = D.Com_Code "
		sDef = sDef & " 		And B.Linked_Emp_No = D.Emp_No "
		
		'중도정산여주체크
		If Year_Len = "N" Then
			sDef = sDef & "				And D.Base_Year like B.Base_Year + '%' "
		Else
			sDef = sDef & "				And B.Base_Year > D.Base_Year "
		End If
						
		sDef = sDef & " Where 		1=1"
		sDef = sDef & " And		A.Com_Code = '"& Com_Code &"' "
		sDef = sDef & " And B.Mid_Calcu_YN = 'Y'"
		sDef = sDef & " And B.Base_Year = '"& Base_Year &"'"
		sDef = sDef & " And A.Emp_No = '"& Emp_No &"'"
		sDef = sDef & " Group by "
		sDef = sDef & " 		A.Enter_Date, A.ReEnter_Date	,C.Enter_Date ,C.ReEnter_Date "
	
		Set Rs1 = Dbcon.Execute(sDef)
		
		If Not (Rs1.EOF and Rs1.BOF) Then 
			
			'연계사번의 연말정산 내역이 존재하고, 연계사번의 입사일자가 연계사번의 연말정산 이전일시 기준년도는 
			If (Rs1("Link_Base_Year") <>"") and (Rs1("Link_Enter_Date") < Rs1("Link_Base_Year")) Then 	
				Min_Base_Yymm = Rs1("Link_Base_Year")
			elseIf Rs1("Link_Enter_Date")  <> "" Then 
				Min_Base_Yymm = Rs1("Link_Enter_Date")
			else
				Min_Base_Yymm = Rs1("Me_Enter_Date")
			End If 
		End If
		
		Set Rs1 = Nothing
		
		'-->> 근로소득,비과세,원천징수액 금액 가지고 오는 기준 
		'- 연계사번이 있을시 : 연계사번의 재입사일 혹은 입사일 이후의 금액만 가지고 온다
		'- 연계사번이 있을시 : 해당사번의 재입사일 혹은 입사일 이후의 금액만 가지고 온다
		
		If Retire_Date = "" Then
			Print_Date = Left(Base_Year,4) & "-12-31"
		Else
			Print_Date = Retire_Date
		End IF

		If Base_Ymd <> "" Then	
			Print_Date  = Base_Ymd
		End If
		
		'서브리포트 #1
		
		sDef = ""
		sDef = sDef & " Select																																	"
		sDef = sDef & "          A.Base_Yymm                                                                                                                                                                                                                                                    "
		sDef = sDef & "         ,IsNull(B.Jiguk_Yymm,'z') as Jiguk_Yymm                                                                                                                                                                                                                         "
		sDef = sDef & "         ,IsNull(B.Emp_No,'') as Emp_no                                                                                                                                                                                                                                  "
		sDef = sDef & "         ,IsNull(B.Pay,0) +  IsNull(C.Pay,0) as Pay                                                                                                                                                                                                                      "
		sDef = sDef & "         ,IsNull(B.Bonus,0) +  IsNull(C.Bonus,0) as Bonus                                                                                                                                                                                                                "
		sDef = sDef & "         ,IsNull(C.Allow_Bonus,0) as Allow_Bonus                                                                                                                                                                                                                         "
		sDef = sDef & "         ,IsNull(C.All_Stock_Option,0) as All_Stock_Option                                                                                                                                                                                                               "
 
		sDef = sDef & "         ,IsNull(C.All_Esoa_Income,0) 		as All_Esoa_Income"	
	 		
		sDef = sDef & " 	          ,IsNull(B.Pay,0)                                                                                                                                                                                                                                                                              "
		sDef = sDef & " 		 			 +IsNull(B.Bonus,0)                                                                                                                                                                                                                                                                            "
		sDef = sDef & " 		  			+IsNull(C.Allow_Bonus,0)                                                                                                                                                                                                                                                                      "
		sDef = sDef & " 		  			+IsNull(C.Pay,0)                                                                                                                                                                                                                                                                              "
		sDef = sDef & " 		 			 +IsNull(C.Bonus,0)                                                                                                                                                                                                                                                                            "
		sDef = sDef & " 		 			 +IsNull(C.All_Esoa_Income,0)                                                                                                                                                                                                                                                                            "		
		sDef = sDef & " 		 			 +IsNull(C.All_Stock_Option,0)			as Total_Amt	                                                                                                                                                                                                                                "

		
		sDef = sDef & "         ,IsNull(B.Dedu_Amt1,0) as Dedu_Amt1"		
		sDef = sDef & "         ,IsNull(B.Dedu_Amt2,0) as Dedu_Amt2"	
		
		sDef = sDef & " From	 Asp_Common.dbo.TB7090 A                                                                                                                                                                                                                                            "
		sDef = sDef & "         Left Outer Join                                                                                                                                                                                                                                                 "
		sDef = sDef & " 	( 	                                                                                                                                                                                                                                                                "
		sDef = sDef & " 	Select                                                                                                                                                                                                                                                          "
		sDef = sDef & " 			 Jiguk_Yymm                                                                                                                                                                                                                                     "
		sDef = sDef & " 			,Emp_No                                                                                                                                                                                                                                         "
		sDef = sDef & " 			,Sum(Case When Seq_No In ('A001','A003','A010') Then Jiguk_Total - IsNull(Etc_TF_Amt,0) - IsNull(No_Return_Tf_Amt,0) - IsNull(Ngt_Wrk_TF_Amt,0) - IsNull(Frgn_TF_Amt,0) - IsNull(No_Pay_Amt,0) - IsNull(Frgn_Wrk_TF_Amt,0) Else 0 End) as Pay          "
		sDef = sDef & " 			,Sum(Case When Seq_No Not In ('A001','A003','A010') Then Jiguk_Total - IsNull(Etc_TF_Amt,0) - IsNull(No_Return_Tf_Amt,0) - IsNull(Ngt_Wrk_TF_Amt,0) - IsNull(Frgn_TF_Amt,0) - IsNull(No_Pay_Amt,0) - IsNull(Frgn_Wrk_TF_Amt,0) Else 0 End)  as Bonus   "

		
		sDef = sDef & "				,IsNull(Sum(Dedu_Amt1),0) As Dedu_Amt1 "        
		sDef = sDef & " 			,IsNull(Sum(Dedu_Amt2),0) As Dedu_Amt2 "     
		
		sDef = sDef & " 	From		TB2102                                                                                                                                                                                                                                          "
		sDef = sDef & "         Where		1=1                                                                                                                                                                                                                                             "
		sDef = sDef & " 	And		Com_Code = '"& Com_Code &"'                                                                                                                                                                                                                     "
		sDef = sDef & "         And		Emp_No = '"& Emp_No &"'                                                                                                                                                                                                                         "
		sDef = sDef & "     	And		Jiguk_Yymm like '"& Left(Base_Year,4) &"%'                                                                                                                                                                                                      "
		sDef = sDef & " 	And		Jiguk_Yymm > '" & Min_Base_Yymm & "'                                                                                                                                                                                                            "
		sDef = sDef & "         Group By	 Jiguk_Yymm                                                                                                                                                                                                                                     "
		sDef = sDef & " 			,Emp_No                                                                                                                                                                                                                                         "
		sDef = sDef & "         ) B                                                                                                                                                                                                                                                             "
		sDef = sDef & "         On  A.Base_Yymm = Right(B.Jiguk_Yymm,2)                                                                                                                                                                                                                         "
		sDef = sDef & "         Left Outer Join                                                                                                                                                                                                                                                 "
		sDef = sDef & " 	(	                                                                                                                                                                                                                                                                "
		sDef = sDef & " 	Select                                                                                                                                                                                                                                                          "
		sDef = sDef & "          	       Com_Code                                                                                                                                                                                                                                 "
		sDef = sDef & "          	      ,Emp_No                                                                                                                                                                                                                                   "
		sDef = sDef & "          	      ,Tax_Yymm                                                                                                                                                                                                                                 "
		sDef = sDef & " 	 					    ,Sum(Case When Seq_No = 'A001' And (Income_Type <> 'B001' and Income_Type <> 'X001' and Income_Type <> 'X002') Then Tax_Amt - ISNULL(TAX_TF_AMT,0) - ISNULL(NO_RETURN_TF_AMT,0) Else 0 End) as Pay                                                                                    "
		sDef = sDef & " 	 					    ,Sum(Case When Seq_No = 'A002' And (Income_Type <> 'B001' and Income_Type <> 'X001' and Income_Type <> 'X002') Then Tax_Amt - ISNULL(TAX_TF_AMT,0) - ISNULL(NO_RETURN_TF_AMT,0) Else 0 End) as Bonus                                                                                  "
		sDef = sDef & " 	              ,Sum(Case When Income_Type = 'B001' Then Tax_Amt - ISNULL(TAX_TF_AMT,0) - ISNULL(NO_RETURN_TF_AMT,0) Else 0 End) as Allow_Bonus                                                                                                                             "
		sDef = sDef & " 	              ,Sum(Case When Income_Type = 'X001' Then Tax_Amt - ISNULL(TAX_TF_AMT,0) - ISNULL(NO_RETURN_TF_AMT,0) Else 0 End) as All_Stock_Option 		                                                                                                        "
		
		sDef = sDef & "                 ,Sum(Case When Income_Type = 'X002' Then Tax_Amt - ISNULL(TAX_TF_AMT,0) - ISNULL(NO_RETURN_TF_AMT,0) Else 0 End) as All_Esoa_Income "								
		sDef = sDef & " 	From	      TB2031                                                                                                                                                                                                                                           "
		sDef = sDef & "         Where	      1=1 	                                                                                                                                                                                                                                        "
		sDef = sDef & "         And	      Com_Code = '"& Com_Code &"'                                                                                                                                                                                                                      "
		sDef = sDef & " 	And	      Emp_No = '"& Emp_No &"'                                                                                                                                                                                                                          "
		sDef = sDef & " 	And	      Tax_Yymm like '"& Left(Base_Year,4) &"%'                                                                                                                                                                                                         "
		sDef = sDef & "        	And           Tax_Yymm > '" & Min_Base_Yymm & "'		                                                                                                                                                                                                "
		sDef = sDef & "         Group By       Com_Code                                                                                                                                                                                                                                        "
		sDef = sDef & " 		      ,Emp_No                                                                                                                                                                                                                                          "
		sDef = sDef & " 		      ,Tax_Yymm                                                                                                                                                                                                                                        "
		sDef = sDef & "                  ) C                                                                                                                                                                                                                                                    "
		sDef = sDef & "              On   A.Base_Yymm = Right(C.Tax_Yymm,2)                                                                                                                                                                                                                     "
		sDef = sDef & " order By A.Base_Yymm                                                                                                                                                                                                                                                     "

		Set Rs1 = Server.CreateObject("ADODB.Recordset")
		Rs1.Open sDef,Dbcon,1
		jiguk_Cnt = Rs1.RecordCount

		'서브리포트 #2
		sDef = ""
		sDef = sDef & " Select 													"
		sDef = sDef & " 		 A.Base_Yymm                                                                            "
		sDef = sDef & " 		,IsNull(B.Jiguk_Yymm,'z')				as Jiguk_Yymm                   "
		sDef = sDef & " 		,IsNull(B.Emp_No,'') 					as Emp_No                       "
		sDef = sDef & " 		,IsNull(B.Frgn_TF_Amt,0) 				as Frgn_TF_Amt                  "
		sDef = sDef & " 		,IsNull(B.Ngt_Wrk_TF_Amt,0) 				as Ngt_Wrk_TF_Amt               "
		sDef = sDef & " 		,IsNull(B.RD_TF_Amt,0) 					as RD_TF_Amt                    "
		sDef = sDef & " 		,IsNull(B.Etc_TF_Amt,0) + IsNull(C.TAX_TF_AMT,0)	as Etc_TF_Amt                   "
		sDef = sDef & " 		,IsNull(B.Frgn_Wrk_TF_Amt,0) 				as Frgn_Wrk_TF_Amt              "
		sDef = sDef & " 		,IsNull(B.Upbring_Tf_Amt,0) 				as Upbring_Tf_Amt               "
		
		sDef = sDef & "					,IsNull(B.No_Return_Tf_Amt,0) 															"		
		sDef = sDef & "					+IsNull(C.No_Return_Tf_Amt,0) 				as No_Return_Tf_Amt 	"			
		
		
		sDef = sDef & "			,IsNull(B.SCHOOL_TF_AMT,0) as SCHOOL_TF_AMT "	
		
		 
		sDef = sDef & "			,IsNull(B.Frgn_TF_Amt,0) 				"
		sDef = sDef & "			+IsNull(B.Ngt_Wrk_TF_Amt,0)			"
		sDef = sDef & "			+IsNull(B.RD_TF_Amt,0) 					"
		sDef = sDef & "			+IsNull(B.Frgn_Wrk_TF_Amt,0) 		"
		sDef = sDef & "			+IsNull(B.SCHOOL_TF_AMT,0) 		"		
		sDef = sDef & "			+IsNull(B.Upbring_Tf_Amt,0) 		 				as Subtotal_Tf_Amt 	"		
		
		 		
		sDef = sDef & "			,IsNull(B.Frgn_TF_Amt,0) 				"
		sDef = sDef & "			+IsNull(B.Ngt_Wrk_TF_Amt,0)			"
		sDef = sDef & "			+IsNull(B.RD_TF_Amt,0) 					"
		sDef = sDef & "			+IsNull(B.Etc_TF_Amt,0) 				"
		sDef = sDef & "			+ IsNull(C.TAX_TF_AMT,0)				"
		sDef = sDef & "			+IsNull(B.Frgn_Wrk_TF_Amt,0) 		"
		sDef = sDef & "			+IsNull(B.SCHOOL_TF_AMT,0) 		"				
		sDef = sDef & "			+IsNull(B.Upbring_Tf_Amt,0) 					as All_Tf_Amt 	"				
		
		 		
		sDef = sDef & "			,IsNull(B.No_Return_Tf_Amt,0) 	"			
		sDef = sDef & "			+IsNull(C.No_Return_Tf_Amt,0) 				as No_All_Tf_Amt 	"				
				
		sDef = sDef & " From		Asp_Common.dbo.TB7090 A                                                                 "
		sDef = sDef & " 		Left Outer Join                                                                         "
		sDef = sDef & " 		(                                                                                       "
		sDef = sDef & " 			Select                                                                          "
		sDef = sDef & "  					 A.Jiguk_Yymm                                                   "
		sDef = sDef & "  					,A.Emp_No                                                       "
		sDef = sDef & "  					,IsNull(Sum(Frgn_TF_Amt),0)   		 as Frgn_TF_Amt         "
		sDef = sDef & "  					,IsNull(Sum(Ngt_Wrk_TF_Amt),0)   	 as Ngt_Wrk_TF_Amt      "
		sDef = sDef & "  					,0			         	 as RD_TF_Amt           "
		sDef = sDef & "  					,IsNull(Sum(Etc_TF_Amt),0)		 as Etc_TF_Amt          "
		sDef = sDef & "  					,IsNull(Sum(Frgn_Wrk_TF_Amt),0)		 as Frgn_Wrk_TF_Amt     "
		sDef = sDef & "  					,IsNull(Sum(Upbring_Tf_Amt),0)		 as Upbring_Tf_Amt      "
		
		sDef = sDef & "         ,IsNull(Sum(No_Return_Tf_Amt),0)					 as No_Return_Tf_Amt 	"

		
		sDef = sDef & "         		,IsNull(Sum(SCHOOL_TF_AMT),0)					 as SCHOOL_TF_AMT 	"
															
		sDef = sDef & " 			From		TB2102 A                                                        "
		sDef = sDef & " 			Where		1=1                                                             "
		sDef = sDef & "  			And		A.Com_Code = '" & Com_Code & "'                                 "
		sDef = sDef & " 			And		A.Emp_No = '" & Emp_No & "'                                     "
		sDef = sDef & " 			And		A.Jiguk_Yymm like '"& Left(Base_Year,4) &"%'                    "
		sDef = sDef & " 			And		A.Jiguk_Yymm > '" & Min_Base_Yymm & "'                          "
		sDef = sDef & " 			Group By	 A.Jiguk_Yymm                                                   "
		sDef = sDef & "  					,A.Emp_No                                                       "
		sDef = sDef & " 		) B                                                                                     "
		sDef = sDef & " 		On A.Base_Yymm = Substring(B.Jiguk_Yymm,6,2)                                            "
		sDef = sDef & " 		 Left Outer Join                                                                        "
		sDef = sDef & " 		(                                                                                       "
		sDef = sDef & " 			Select                                                                          "
		sDef = sDef & "                   	             Com_Code                                                           "
		sDef = sDef & "                   	            ,Emp_No                                                             "
		sDef = sDef & "                   	            ,Tax_Yymm                                                           "
		sDef = sDef & "                   	            ,Sum(ISNULL(TAX_TF_AMT,0))	 as TAX_TF_AMT 		                                			"
		sDef = sDef & "                          	      ,Sum(ISNULL(No_Return_Tf_Amt,0))	 as No_Return_Tf_Amt "								
		sDef = sDef & "                   	From	    TB2031                                                              "
		sDef = sDef & "                   	Where	    1=1                                                                 "
		sDef = sDef & "                   	And	    Com_Code = '" & Com_Code & "'                                       "
		sDef = sDef & "                   	And 	    Emp_No = '" & Emp_No & "'                                           "
		sDef = sDef & " 			And 	    Tax_Yymm like '"& Left(Base_Year,4) &"%'                            "
		sDef = sDef & " 	       		And 	    Tax_Yymm > '" & Min_Base_Yymm & "'                                  "
		sDef = sDef & "               		Group By    Com_Code                                                            "
		sDef = sDef & " 				   ,Emp_No                                                              "
		sDef = sDef & " 				   ,Tax_Yymm                                                            "
		sDef = sDef & " 		) C                                                                                     "
		sDef = sDef & " 		On A.Base_Yymm = Right(C.Tax_Yymm,2) 		                                        "
		sDef = sDef & " Order By	A.Base_Yymm                                                                             "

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
		sDef = sDef & " 					+(case when A.Dedu_Type = 'A006' then A.dedu_amt else 0 end)	as deduamt5     "
		sDef = sDef & " 					,(case when A.Item_Seq_No = '05' then A.dedu_amt else 0 end)                    "
		sDef = sDef & " 					+(case when A.Dedu_Type = 'A007' then A.dedu_amt else 0 end)	as deduamt6     "
		sDef = sDef & " 					,(case when A.Dedu_Type = 'A008' then A.dedu_amt else 0 end)	as deduamt7     "
		sDef = sDef & "  				from	dbo.vwtb7022tb2102  A                                                           "
		sDef = sDef & " 				Where	1=1                                                                             "
		sDef = sDef & "  				And	A.Com_Code = '" & Com_Code & "'                                                 "
		sDef = sDef & " 				and 	A.Emp_No = '" & Emp_No & "'                                                     "
		sDef = sDef & " 				and	A.Jiguk_Yymm Like '"& Left(Base_Year,4) &"%'                            	"
		sDef = sDef & " 				And	A.Jiguk_Yymm > '" & Min_Base_Yymm & "'                                          "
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
		sDef = sDef & " 			group by                                                                                        "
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
	<Base_Year><%=Base_Year%></Base_Year>
	<Com_Addr><%=Com_Addr%></Com_Addr>		
	<Emp_List id="<%=Emp_No%>">
		<Print_Date><%=Print_Date%></Print_Date>
		<Emp_No><%=Emp_No%></Emp_No>
		<K_Name><%=K_Name%></K_Name>
		<Jumin_No><%=Jumin_No%></Jumin_No>
		<Enter_Date><%=Enter_Date%></Enter_Date>
		<Retire_Date><%=Retire_Date%></Retire_Date>		
		<Dedu_Count><%=Dedu_Count%></Dedu_Count>
		<Inout_Gubun2><%=Inout_Gubun2%></Inout_Gubun2>
		<Inout_Gubun3><%=Inout_Gubun3%></Inout_Gubun3>
		<RD_EndDate><%=RD_EndDate%></RD_EndDate>
		<RD_ApplyDate><%=RD_ApplyDate%></RD_ApplyDate>
		<RD_Offer_Date><%=RD_Offer_Date%></RD_Offer_Date>
		<Frgner_Entry><%=Frgner_Entry%></Frgner_Entry>			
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
			For i=1 To 12-jiguk_Cnt 
		%>
			<jiguk_Sub1>
				<JBase_Yymm></JBase_Yymm>
				<Jiguk_Yymm></Jiguk_Yymm>
				<JEmp_No></JEmp_No>
				<Pay></Pay>
				<Bonus></Bonus>
				<Allow_Bonus></Allow_Bonus>
				<All_Esoa_Income></All_Esoa_Income>				
				<Total_Amt></Total_Amt>
				<DEDU_AMT1></DEDU_AMT1>
				<DEDU_AMT2></DEDU_AMT2>				
			</jiguk_Sub1>
		<%
			Next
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
				<SCHOOL_TF_AMT></SCHOOL_TF_AMT>												
				<Etc_TF_Amt></Etc_TF_Amt>
				<Frgn_Wrk_TF_Amt></Frgn_Wrk_TF_Amt>
				<Upbring_Tf_Amt></Upbring_Tf_Amt>		
				<No_Return_Tf_Amt></No_Return_Tf_Amt>
				<Subtotal_Tf_Amt></Subtotal_Tf_Amt>																														
				<All_Tf_Amt></All_Tf_Amt>																															
				<No_All_Tf_Amt></No_All_Tf_Amt>																						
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
		<Emp_No></Emp_No>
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
