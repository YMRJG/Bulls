<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%

'===================================================
' XML 객체 생성
'===================================================
Set Doc = Server.CreateObject("MSXML2.DomDocument")

Emp_No = Request("Emp_No")

'****************************************사업장 및 대상자  기본정보 가져오기***************************************************
sDef = ""
sDef = sDef & " SELECT																														"
sDef = sDef & " 			 IsNull(C.EI_CODE,'')																		As		EI_CODE			"
sDef = sDef & " 			,Case When IsNull(C.Fac_Front_Name,'') = '' Then B.Com_Name Else C.Fac_Front_Name  End 		As		Com_Name                "
sDef = sDef & " 			,B.Com_Tel																					As		Com_Tel                 "
sDef = sDef & " 			,Case When IsNull(C.Address,'') = '' Then B.Address Else C.Address End 						As 		Fac_Address             "
sDef = sDef & "				,Case When IsNull(C.Fac_Boss_Name,'') = '' Then B.Boss_Name Else C.Fac_Boss_Name End		As		Boss_Name		"
sDef = sDef & " 			,A.K_Name																					As		K_name                  "
sDef = sDef & " 			,A.Jumin_No1+'-'+A.Jumin_No2																AS		Jumin_No                "
sDef = sDef & " 			,IsNull(A.Address,'')																		As		Address                 "
sDef = sDef & " 			,Case When IsNull(A.Reenter_Date,'') = '' Then A.Enter_Date Else A.Reenter_Date End 		As 		ACQUSITION_DATE         "
sDef = sDef & " 			,A.Retire_Date																				As		Retire_Date             "
sDef = sDef & " 			,IsNull(D.Ei_Loss_Code,'')																	As		Ei_Loss_Code            "
sDef = sDef & " 			,IsNull(D.Ei_Loss_Reason,'')																As		Ei_Loss_Reason          "
sDef = sDef & " From		 TB1001 A                                                                                                                   "
sDef = sDef & " 			 Left outer Join ASP_COMMON.DBO.TB7001 B                                                                                    "
sDef = sDef & " 			 On A.Com_Code = B.Com_Code                                                                                                 "
sDef = sDef & " 			 Left Outer Join ASP_COMMON.DBO.TB7002 C                                                                                    "
sDef = sDef & " 			 On A.Com_Code = C.Com_Code                                                                                                 "
sDef = sDef & " 			 And A.Fac_Code = C.Fac_Code                                                                                                "
sDef = sDef & " 			 Left Outer Join  TB3110 D                                                                                                  "
sDef = sDef & " 			 On A.Com_Code = D.Com_Code                                                                                                 "
sDef = sDef & " 			 And A.Emp_No = D.Emp_No                                                                                                    "
sDef = sDef & " Where 		 1=1																											"
sDef = sDef & "	And			 A.Com_Code = '" & Com_Code & "'																				"
sDef = sDef & "	And 		 A.Emp_No = '" & Emp_No & "'																					"

Set Rs = Dbcon.Execute(sDef)
	
	EI_CODE		=  Rs("EI_CODE")		   
	Com_Name        =  Rs("Com_Name")               
	Com_Tel         =  Rs("Com_Tel")              
	Fac_Address     =  Rs("Fac_Address")             
	Boss_Name	=  Rs("Boss_Name")	        
	K_name          =  Rs("K_name")                  
	Jumin_No        =  Rs("Jumin_No")                
	Address         =  Rs("Address")                 
	ACQUSITION_DATE =  Rs("ACQUSITION_DATE")         
	Retire_Date     =  Rs("Retire_Date")             
	Ei_Loss_Code    =  Rs("Ei_Loss_Code")            
	Ei_Loss_Reason  =  Rs("Ei_Loss_Reason")          
	Boss_Name_Print = Com_Name & "    " & Boss_Name & "  (서명 또는 인)  "
	
Set Rs = Nothing




'**********************************************************메인쿼리**************************************************************

sDef = ""
sDef = sDef & " Select "
sDef = sDef & "				 A.Gugan1_From 	,A.Gugan1_To	,A.Gugan2_From 	,A.Gugan2_To "
sDef = sDef & "				,A.Gugan3_From 	,A.Gugan3_To 	,A.Gugan4_From 	,A.Gugan4_To "
sDef = sDef & "				,A.WorkGugan_01 ,A.WorkGugan_02 ,A.WorkGugan_03 ,A.WorkGugan_04 "
sDef = sDef & "				,A.WorkGugan_05 ,A.WorkGugan_06 ,A.WorkGugan_07 ,A.WorkGugan_08 "
sDef = sDef & "				,A.WorkGugan_09 ,A.WorkGugan_10 ,A.WorkGugan_11 ,A.WorkGugan_12 "
sDef = sDef & "				,A.Gugan_Day1 	,A.Gugan_Day2 	,A.Gugan_Day3 	,A.Gugan_Day4 "
sDef = sDef & "				,A.Gugan_Day5 	,A.Gugan_Day6 	,A.Gugan_DayTot "
sDef = sDef & "				,A.Work_Day1 	,A.Work_Day2 	,A.Work_Day3 	,A.Work_Day4 "
sDef = sDef & "				,A.Calcu_Day "
sDef = sDef & "				,A.Pay1 		,A.Pay2 		,A.Pay3 		,A.Pay4 "
sDef = sDef & "				,A.Pay_Tot "
sDef = sDef & "				,A.SuDang1 		,A.SuDang2 		,A.SuDang3 		,A.SuDang4 "
sDef = sDef & "				,A.SuDang_Tot	,A.Bonus_M 		,A.Bonus_Tot	,A.Yyam_Pay "
sDef = sDef & "				,A.Yyam_Tot 	,A.Averg_Pay 	,Round(A.Averg_Day,2) as Averg_Day 	,A.Tong_Amt "
sDef = sDef & "				,A.Print_Date 												"
sDef = sDef & "	From "
sDef = sDef & "				TB3112 A"
sDef = sDef & "				Left Outer Join TB3110 B"
sDef = sDef & "				On 	A.Com_Code = B.Com_Code "
sDef = sDef & "				and A.Emp_No = B.Emp_No "
sDef = sDef & "				and B.Ei_Loss_Code <> ''"
sDef = sDef & "				and B.Ei_Loss_Reason <> ''"
sDef = sDef & " Where "
sDef = sDef & "				A.Com_Code = '" & Com_Code & "'"
sDef = sDef & "				And A.Emp_No = '" & Emp_No & "'"

Set Rs = Dbcon.Execute(sDef) 

If Not (Rs.EOF and Rs.BOF) Then
	 Gugan1_From 	= Rs("Gugan1_From") 	
	 Gugan1_To	= Rs("Gugan1_To")	    
	 Gugan2_From 	= Rs("Gugan2_From") 	
	 Gugan2_To      = Rs("Gugan2_To")       
	 Gugan3_From 	= Rs("Gugan3_From") 	
	 Gugan3_To 	= Rs("Gugan3_To") 	    
	 Gugan4_From 	= Rs("Gugan4_From") 	
	 Gugan4_To      = Rs("Gugan4_To")       
	 WorkGugan_01   = Rs("WorkGugan_01")    
	 WorkGugan_02   = Rs("WorkGugan_02")    
	 WorkGugan_03   = Rs("WorkGugan_03")    
	 WorkGugan_04   = Rs("WorkGugan_04")    
	 WorkGugan_05   = Rs("WorkGugan_05")    
	 WorkGugan_06   = Rs("WorkGugan_06")    
	 WorkGugan_07   = Rs("WorkGugan_07")    
	 WorkGugan_08   = Rs("WorkGugan_08")    
	 WorkGugan_09   = Rs("WorkGugan_09")    
	 WorkGugan_10   = Rs("WorkGugan_10")    
	 WorkGugan_11   = Rs("WorkGugan_11")    
	 WorkGugan_12   = Rs("WorkGugan_12")    
	 Gugan_Day1 	= Rs("Gugan_Day1") 	    
	 Gugan_Day2 	= Rs("Gugan_Day2") 	    
	 Gugan_Day3 	= Rs("Gugan_Day3") 	    
	 Gugan_Day4     = Rs("Gugan_Day4")      
	 Gugan_Day5 	= Rs("Gugan_Day5") 	    
	 Gugan_Day6 	= Rs("Gugan_Day6") 	    
	 Gugan_DayTot   = Rs("Gugan_DayTot")    
	 Work_Day1 	= Rs("Work_Day1") 	    
	 Work_Day2 	= Rs("Work_Day2") 	    
	 Work_Day3 	= Rs("Work_Day3") 	    
	 Work_Day4      = Rs("Work_Day4")       
	 Calcu_Day      = Rs("Calcu_Day")       
	 Pay1 		= Rs("Pay1") 		    
	 Pay2 		= Rs("Pay2") 		    
	 Pay3 		= Rs("Pay3") 		    
	 Pay4           = Rs("Pay4")            
	 Pay_Tot        = Rs("Pay_Tot")         
	 SuDang1 	= Rs("SuDang1") 		
	 SuDang2 	= Rs("SuDang2") 		
	 SuDang3 	= Rs("SuDang3") 		
	 SuDang4        = Rs("SuDang4")         
	 SuDang_Tot     = Rs("SuDang_Tot")	    
	 Bonus_M 	= Rs("Bonus_M") 		
	 Bonus_Tot      = Rs("Bonus_Tot")	    
	 Yyam_Pay       = Rs("Yyam_Pay")        
	 Yyam_Tot       = Rs("Yyam_Tot") 	    
	 Averg_Pay      = Rs("Averg_Pay") 	    
	 Averg_Day      = Rs("Averg_Day") 	    
	 Tong_Amt       = Rs("Tong_Amt")        
	 Print_Date 	= Rs("Print_Date") 	    
    
End If

Response.Write "<?xml version=""1.0"" encoding=""EUC-KR"" ?>" & vbcrlf
%>
<root>
	<Insur_Data>

		<EI_CODE>		   <%=EI_CODE%>      	</EI_CODE>
		<Com_Name>	   	   <%=Com_Name%>		</Com_Name>
		<Com_Tel>	   	   <%=Com_Tel%>			</Com_Tel>
		<Fac_Address>	   <%=Fac_Address%>	</Fac_Address>
		<Boss_Name>	   	   <%=Boss_Name%>		</Boss_Name>
		<K_name>		   <%=K_name%>			</K_name>
		<Jumin_No>		   <%=Jumin_No%>		</Jumin_No>
		<Address>		   <%=Address%>			</Address>
		<ACQUSITION_DATE>  <%=ACQUSITION_DATE%>		</ACQUSITION_DATE>
		<Retire_Date>	   <%=Retire_Date%>		</Retire_Date>
		<Ei_Loss_Code>	   <%=Ei_Loss_Code%>		</Ei_Loss_Code>
		<Ei_Loss_Reason>   <%=Ei_Loss_Reason%> 	</Ei_Loss_Reason>
		<Boss_Name_Print>	<%=Boss_Name_Print%>   	</Boss_Name_Print>
		<Gugan1_From>	<%=Gugan1_From%> 		</Gugan1_From>
		<Gugan1_To>		<%=Gugan1_To%>   	</Gugan1_To>
		<Gugan2_From>	<%=Gugan2_From%> 		</Gugan2_From>
		<Gugan2_To>		<%=Gugan2_To%>   	</Gugan2_To>
		<Gugan3_From>	<%=Gugan3_From%> 		</Gugan3_From>
		<Gugan3_To>		<%=Gugan3_To%>   	</Gugan3_To>
		<Gugan4_From>	<%=Gugan4_From%> 		</Gugan4_From>
		<Gugan4_To>		<%=Gugan4_To%>   	</Gugan4_To>
		<WorkGugan_01>	<%=WorkGugan_01%>		</WorkGugan_01>
		<WorkGugan_02>	<%=WorkGugan_02%>		</WorkGugan_02>
		<WorkGugan_03>	<%=WorkGugan_03%>		</WorkGugan_03>
		<WorkGugan_04>	<%=WorkGugan_04%>		</WorkGugan_04>
		<WorkGugan_05>	<%=WorkGugan_05%>		</WorkGugan_05>
		<WorkGugan_06>	<%=WorkGugan_06%>		</WorkGugan_06>
		<WorkGugan_07>	<%=WorkGugan_07%>		</WorkGugan_07>
		<WorkGugan_08>	<%=WorkGugan_08%>		</WorkGugan_08>
		<WorkGugan_09>	<%=WorkGugan_09%>		</WorkGugan_09>
		<WorkGugan_10>	<%=WorkGugan_10%>		</WorkGugan_10>
		<WorkGugan_11>	<%=WorkGugan_11%>		</WorkGugan_11>
		<WorkGugan_12>	<%=WorkGugan_12%>		</WorkGugan_12>
		<Gugan_Day1>	<%=Gugan_Day1%>  		</Gugan_Day1>
		<Gugan_Day2>	<%=Gugan_Day2%>  		</Gugan_Day2>
		<Gugan_Day3>	<%=Gugan_Day3%>  		</Gugan_Day3>
		<Gugan_Day4>	<%=Gugan_Day4%>  		</Gugan_Day4>
		<Gugan_Day5>	<%=Gugan_Day5%>  		</Gugan_Day5>
		<Gugan_Day6>	<%=Gugan_Day6%>  		</Gugan_Day6>
		<Gugan_DayTot>	<%=Gugan_DayTot%>		</Gugan_DayTot>
		<Work_Day1>		<%=Work_Day1%>   	</Work_Day1>
		<Work_Day2>		<%=Work_Day2%>   	</Work_Day2>
		<Work_Day3>		<%=Work_Day3%>   	</Work_Day3>
		<Work_Day4>		<%=Work_Day4%>   	</Work_Day4>
		<Calcu_Day>		<%=Calcu_Day%>   	</Calcu_Day>
		<Pay1>			<%=Pay1%>        </Pay1>
		<Pay2>			<%=Pay2%>        </Pay2>
		<Pay3>			<%=Pay3%>        </Pay3>
		<Pay4>			<%=Pay4%>        </Pay4>
		<Pay_Tot>		<%=Pay_Tot%>     	</Pay_Tot>
		<SuDang1>		<%=SuDang1%>     	</SuDang1>
		<SuDang2>		<%=SuDang2%>     	</SuDang2>
		<SuDang3>		<%=SuDang3%>     	</SuDang3>
		<SuDang4>		<%=SuDang4%>     	</SuDang4>
		<SuDang_Tot>	<%=SuDang_Tot%>  		</SuDang_Tot>
		<Bonus_M>		<%=Bonus_M%>     	</Bonus_M>
		<Bonus_Tot>		<%=Bonus_Tot%>   	</Bonus_Tot>
		<Yyam_Pay>		<%=Yyam_Pay%>    	</Yyam_Pay>
		<Yyam_Tot>		<%=Yyam_Tot%>    	</Yyam_Tot>
		<Averg_Pay>		<%=Averg_Pay%>   	</Averg_Pay>
		<Averg_Day>		<%=Averg_Day%>   	</Averg_Day>
		<Tong_Amt>		<%=Tong_Amt%>    	</Tong_Amt>
		<Print_Date>	<%=Print_Date%>  		</Print_Date>
	</Insur_Data>
</root>
<!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
