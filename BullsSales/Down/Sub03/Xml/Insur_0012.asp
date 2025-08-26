<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%

'===================================================
' XML 객체 생성
'===================================================
Set Doc = Server.CreateObject("MSXML2.DomDocument")

Submit_Date = Request("Submit_Date")
Emp_No = Request("Emp_No")

'****************************************사업장 기본정보 가져오기***************************************************

sDef = ""
sDef = sDef & " Select "
sDef = sDef & " 			 Case When IsNull(C.Fac_Front_Name,'')='' Then B.Com_Name "
sDef = sDef & " 			 	  Else C.Fac_Front_Name End 									as Com_Name"

sDef = sDef & " 			,Case When IsNull(C.Fac_Boss_Name,'') = '' Then B.Boss_Name "
sDef = sDef & " 				  Else  C.Fac_Boss_Name End										as Boss_Name "
sDef = sDef & " 			,C.Nhi_Code 														as Nhi_Code "
sDef = sDef & " From "
sDef = sDef & " 			TB1001 A "

sDef = sDef & " 			Left Outer Join ASP_Common.dbo.TB7001 B "
sDef = sDef & " 		On 	A.Com_Code = B.Com_Code "

sDef = sDef & " 			Left Outer Join  ASP_Common.dbo.TB7002 C "
sDef = sDef & " 		On 	A.Com_Code = C.Com_Code "
sDef = sDef & " 		And A.Fac_Code = C.Fac_Code "
sDef = sDef & " Where "
sDef = sDef & "				A.Com_Code = '" & Com_Code & "'"
sDef = sDef & "			And A.Emp_No = '" & Emp_No & "'"

Set Rs = Dbcon.Execute(sDef)

	Boss_Name = " 신고인 " & Rs("Boss_Name")
	Com_Name = Rs("Com_Name")
	Nhi_Code = Rs("Nhi_Code")
	
Set Rs = Nothing

'**********************************************************메인쿼리**************************************************************

sDef = ""
sDef = sDef & " Select "
sDef = sDef & " 		 Com_Code "
sDef = sDef & " 		,Emp_No "
sDef = sDef & " 		,Submit_Date "
sDef = sDef & " 		,K_Name "
sDef = sDef & " 		,Jumin_No "
sDef = sDef & " 		,Relation1 "
sDef = sDef & " 		,Relation2 "
sDef = sDef & " 		,Relation3 "
sDef = sDef & " 		,Relation4 "
sDef = sDef & " 		,Relation5 "
sDef = sDef & " 		,Relation6 "
sDef = sDef & " 		,Relation7 "
sDef = sDef & " 		,Care_K_Name1 "
sDef = sDef & " 		,Care_K_Name2 "
sDef = sDef & " 		,Care_K_Name3"
sDef = sDef & " 		,Care_K_Name4 "
sDef = sDef & " 		,Care_K_Name5 "
sDef = sDef & " 		,Care_K_Name6 "
sDef = sDef & " 		,Care_K_Name7 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No1,'-',''),1,1)   as Care_Jumin_1_1 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No1,'-',''),2,1)   as Care_Jumin_1_2 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No1,'-',''),3,1)   as Care_Jumin_1_3 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No1,'-',''),4,1)   as Care_Jumin_1_4 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No1,'-',''),5,1)   as Care_Jumin_1_5 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No1,'-',''),6,1)   as Care_Jumin_1_6 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No1,'-',''),7,1)   as Care_Jumin_1_7 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No1,'-',''),8,1)   as Care_Jumin_1_8 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No1,'-',''),9,1)   as Care_Jumin_1_9 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No1,'-',''),10,1)  as Care_Jumin_1_10 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No1,'-',''),11,1)  as Care_Jumin_1_11 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No1,'-',''),12,1)  as Care_Jumin_1_12 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No1,'-',''),13,1)  as Care_Jumin_1_13 "

sDef = sDef & " 		,Substring(Replace(Care_Jumin_No2,'-',''),1,1)   as Care_Jumin_2_1 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No2,'-',''),2,1)   as Care_Jumin_2_2 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No2,'-',''),3,1)   as Care_Jumin_2_3 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No2,'-',''),4,1)   as Care_Jumin_2_4 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No2,'-',''),5,1)   as Care_Jumin_2_5 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No2,'-',''),6,1)   as Care_Jumin_2_6 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No2,'-',''),7,1)   as Care_Jumin_2_7 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No2,'-',''),8,1)   as Care_Jumin_2_8 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No2,'-',''),9,1)   as Care_Jumin_2_9 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No2,'-',''),10,1)  as Care_Jumin_2_10 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No2,'-',''),11,1)  as Care_Jumin_2_11 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No2,'-',''),12,1)  as Care_Jumin_2_12 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No2,'-',''),13,1)  as Care_Jumin_2_13 "
                                                                        
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No3,'-',''),1,1)   as Care_Jumin_3_1 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No3,'-',''),2,1)   as Care_Jumin_3_2 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No3,'-',''),3,1)   as Care_Jumin_3_3 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No3,'-',''),4,1)   as Care_Jumin_3_4 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No3,'-',''),5,1)   as Care_Jumin_3_5 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No3,'-',''),6,1)   as Care_Jumin_3_6 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No3,'-',''),7,1)   as Care_Jumin_3_7 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No3,'-',''),8,1)   as Care_Jumin_3_8 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No3,'-',''),9,1)   as Care_Jumin_3_9 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No3,'-',''),10,1)  as Care_Jumin_3_10 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No3,'-',''),11,1)  as Care_Jumin_3_11 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No3,'-',''),12,1)  as Care_Jumin_3_12 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No3,'-',''),13,1)  as Care_Jumin_3_13 "
                                                                        
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No4,'-',''),1,1)   as Care_Jumin_4_1 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No4,'-',''),2,1)   as Care_Jumin_4_2 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No4,'-',''),3,1)   as Care_Jumin_4_3 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No4,'-',''),4,1)   as Care_Jumin_4_4 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No4,'-',''),5,1)   as Care_Jumin_4_5 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No4,'-',''),6,1)   as Care_Jumin_4_6 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No4,'-',''),7,1)   as Care_Jumin_4_7 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No4,'-',''),8,1)   as Care_Jumin_4_8 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No4,'-',''),9,1)   as Care_Jumin_4_9 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No4,'-',''),10,1)  as Care_Jumin_4_10 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No4,'-',''),11,1)  as Care_Jumin_4_11 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No4,'-',''),12,1)  as Care_Jumin_4_12 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No4,'-',''),13,1)  as Care_Jumin_4_13 "
                                                                        
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No5,'-',''),1,1)   as Care_Jumin_5_1 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No5,'-',''),2,1)   as Care_Jumin_5_2 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No5,'-',''),3,1)   as Care_Jumin_5_3 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No5,'-',''),4,1)   as Care_Jumin_5_4 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No5,'-',''),5,1)   as Care_Jumin_5_5 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No5,'-',''),6,1)   as Care_Jumin_5_6 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No5,'-',''),7,1)   as Care_Jumin_5_7 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No5,'-',''),8,1)   as Care_Jumin_5_8 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No5,'-',''),9,1)   as Care_Jumin_5_9 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No5,'-',''),10,1)  as Care_Jumin_5_10 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No5,'-',''),11,1)  as Care_Jumin_5_11 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No5,'-',''),12,1)  as Care_Jumin_5_12 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No5,'-',''),13,1)  as Care_Jumin_5_13 "
                                                                        
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No6,'-',''),1,1)   as Care_Jumin_6_1 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No6,'-',''),2,1)   as Care_Jumin_6_2 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No6,'-',''),3,1)   as Care_Jumin_6_3 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No6,'-',''),4,1)   as Care_Jumin_6_4 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No6,'-',''),5,1)   as Care_Jumin_6_5 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No6,'-',''),6,1)   as Care_Jumin_6_6 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No6,'-',''),7,1)   as Care_Jumin_6_7 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No6,'-',''),8,1)   as Care_Jumin_6_8 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No6,'-',''),9,1)   as Care_Jumin_6_9 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No6,'-',''),10,1)  as Care_Jumin_6_10 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No6,'-',''),11,1)  as Care_Jumin_6_11 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No6,'-',''),12,1)  as Care_Jumin_6_12 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No6,'-',''),13,1)  as Care_Jumin_6_13 "

sDef = sDef & " 		,Substring(Replace(Care_Jumin_No7,'-',''),1,1)   as Care_Jumin_7_1 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No7,'-',''),2,1)   as Care_Jumin_7_2 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No7,'-',''),3,1)   as Care_Jumin_7_3 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No7,'-',''),4,1)   as Care_Jumin_7_4 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No7,'-',''),5,1)   as Care_Jumin_7_5 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No7,'-',''),6,1)   as Care_Jumin_7_6 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No7,'-',''),7,1)   as Care_Jumin_7_7 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No7,'-',''),8,1)   as Care_Jumin_7_8 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No7,'-',''),9,1)   as Care_Jumin_7_9 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No7,'-',''),10,1)  as Care_Jumin_7_10 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No7,'-',''),11,1)  as Care_Jumin_7_11 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No7,'-',''),12,1)  as Care_Jumin_7_12 "
sDef = sDef & " 		,Substring(Replace(Care_Jumin_No7,'-',''),13,1)  as Care_Jumin_7_13 "
sDef = sDef & " From "
sDef = sDef & "				TB3103 "
sDef = sDef & " Where "
sDef = sDef & " 			Com_Code = '" & Com_Code & "'"
sDef = sDef & " 		And	Emp_No = '" & Emp_No & "'"
sDef = sDef & " 		And Submit_Date = '" & Submit_Date & "'"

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
	<Insur_Data>
		<Com_Name> 	<%=Com_Name%>	</Com_Name>
		<Boss_Name> 	<%=Boss_Name%>	</Boss_Name>
		<Nhi_Code>		<%=Nhi_Code%>	</Nhi_Code>
		<Com_Code>		<%=Rs("Com_Code")%></Com_Code>
		<Emp_No>		<%=Rs("Emp_No")%>		</Emp_No>
		<Submit_Date>	<%=Rs("Submit_Date")%>	</Submit_Date>
		<K_Name>		<%=Rs("K_Name")%>		</K_Name>
		<Jumin_No>		<%=Rs("Jumin_No")%>		</Jumin_No>
		<Relation1>		<%=Rs("Relation1")%>	</Relation1>
		<Relation2>		<%=Rs("Relation2")%>	</Relation2>
		<Relation3>		<%=Rs("Relation3")%>	</Relation3>
		<Relation4>		<%=Rs("Relation4")%>	</Relation4>
		<Relation5>		<%=Rs("Relation5")%>	</Relation5>
		<Relation6>		<%=Rs("Relation6")%>	</Relation6>
		<Relation7>		<%=Rs("Relation7")%>	</Relation7>
		<Care_K_Name1>	<%=Rs("Care_K_Name1")%>	</Care_K_Name1>
		<Care_K_Name2>	<%=Rs("Care_K_Name2")%>	</Care_K_Name2>
		<Care_K_Name3>	<%=Rs("Care_K_Name3")%>	</Care_K_Name3>
		<Care_K_Name4>	<%=Rs("Care_K_Name4")%>	</Care_K_Name4>
		<Care_K_Name5>	<%=Rs("Care_K_Name5")%>	</Care_K_Name5>
		<Care_K_Name6>	<%=Rs("Care_K_Name6")%>	</Care_K_Name6>
		<Care_K_Name7>	<%=Rs("Care_K_Name7")%>	</Care_K_Name7>
		<Care_Jumin_1_1>	<%=Rs("Care_Jumin_1_1")%> 	</Care_Jumin_1_1> 
		<Care_Jumin_1_2>    <%=Rs("Care_Jumin_1_2")%>   </Care_Jumin_1_2> 
		<Care_Jumin_1_3>    <%=Rs("Care_Jumin_1_3")%>   </Care_Jumin_1_3> 
		<Care_Jumin_1_4>    <%=Rs("Care_Jumin_1_4")%>   </Care_Jumin_1_4> 
		<Care_Jumin_1_5>    <%=Rs("Care_Jumin_1_5")%>   </Care_Jumin_1_5> 
		<Care_Jumin_1_6>    <%=Rs("Care_Jumin_1_6")%>   </Care_Jumin_1_6> 
		<Care_Jumin_1_7>    <%=Rs("Care_Jumin_1_7")%>   </Care_Jumin_1_7> 
		<Care_Jumin_1_8>    <%=Rs("Care_Jumin_1_8")%>   </Care_Jumin_1_8> 
		<Care_Jumin_1_9>    <%=Rs("Care_Jumin_1_9")%>   </Care_Jumin_1_9> 
		<Care_Jumin_1_10>   <%=Rs("Care_Jumin_1_10")%>  </Care_Jumin_1_10>
		<Care_Jumin_1_11>   <%=Rs("Care_Jumin_1_11")%>  </Care_Jumin_1_11>
		<Care_Jumin_1_12>   <%=Rs("Care_Jumin_1_12")%>  </Care_Jumin_1_12>
		<Care_Jumin_1_13>   <%=Rs("Care_Jumin_1_13")%>  </Care_Jumin_1_13>
		<Care_Jumin_2_1>    <%=Rs("Care_Jumin_2_1")%>   </Care_Jumin_2_1> 
		<Care_Jumin_2_2>    <%=Rs("Care_Jumin_2_2")%>   </Care_Jumin_2_2> 
		<Care_Jumin_2_3>    <%=Rs("Care_Jumin_2_3")%>   </Care_Jumin_2_3> 
		<Care_Jumin_2_4>    <%=Rs("Care_Jumin_2_4")%>   </Care_Jumin_2_4> 
		<Care_Jumin_2_5>    <%=Rs("Care_Jumin_2_5")%>   </Care_Jumin_2_5> 
		<Care_Jumin_2_6>    <%=Rs("Care_Jumin_2_6")%>   </Care_Jumin_2_6> 
		<Care_Jumin_2_7>    <%=Rs("Care_Jumin_2_7")%>   </Care_Jumin_2_7> 
		<Care_Jumin_2_8>    <%=Rs("Care_Jumin_2_8")%>   </Care_Jumin_2_8> 
		<Care_Jumin_2_9>    <%=Rs("Care_Jumin_2_9")%>   </Care_Jumin_2_9> 
		<Care_Jumin_2_10>   <%=Rs("Care_Jumin_2_10")%>  </Care_Jumin_2_10>
		<Care_Jumin_2_11>   <%=Rs("Care_Jumin_2_11")%>  </Care_Jumin_2_11>
		<Care_Jumin_2_12>   <%=Rs("Care_Jumin_2_12")%>  </Care_Jumin_2_12>
		<Care_Jumin_2_13>   <%=Rs("Care_Jumin_2_13")%>  </Care_Jumin_2_13>
		<Care_Jumin_3_1>    <%=Rs("Care_Jumin_3_1")%>   </Care_Jumin_3_1> 
		<Care_Jumin_3_2>    <%=Rs("Care_Jumin_3_2")%>   </Care_Jumin_3_2> 
		<Care_Jumin_3_3>    <%=Rs("Care_Jumin_3_3")%>   </Care_Jumin_3_3> 
		<Care_Jumin_3_4>    <%=Rs("Care_Jumin_3_4")%>   </Care_Jumin_3_4> 
		<Care_Jumin_3_5>    <%=Rs("Care_Jumin_3_5")%>   </Care_Jumin_3_5> 
		<Care_Jumin_3_6>    <%=Rs("Care_Jumin_3_6")%>   </Care_Jumin_3_6> 
		<Care_Jumin_3_7>    <%=Rs("Care_Jumin_3_7")%>   </Care_Jumin_3_7> 
		<Care_Jumin_3_8>    <%=Rs("Care_Jumin_3_8")%>   </Care_Jumin_3_8> 
		<Care_Jumin_3_9>    <%=Rs("Care_Jumin_3_9")%>   </Care_Jumin_3_9> 
		<Care_Jumin_3_10>   <%=Rs("Care_Jumin_3_10")%>  </Care_Jumin_3_10>
		<Care_Jumin_3_11>   <%=Rs("Care_Jumin_3_11")%>  </Care_Jumin_3_11>
		<Care_Jumin_3_12>   <%=Rs("Care_Jumin_3_12")%>  </Care_Jumin_3_12>
		<Care_Jumin_3_13>   <%=Rs("Care_Jumin_3_13")%>  </Care_Jumin_3_13>
		<Care_Jumin_4_1>    <%=Rs("Care_Jumin_4_1")%>   </Care_Jumin_4_1> 
		<Care_Jumin_4_2>    <%=Rs("Care_Jumin_4_2")%>   </Care_Jumin_4_2> 
		<Care_Jumin_4_3>    <%=Rs("Care_Jumin_4_3")%>   </Care_Jumin_4_3> 
		<Care_Jumin_4_4>    <%=Rs("Care_Jumin_4_4")%>   </Care_Jumin_4_4> 
		<Care_Jumin_4_5>    <%=Rs("Care_Jumin_4_5")%>   </Care_Jumin_4_5> 
		<Care_Jumin_4_6>    <%=Rs("Care_Jumin_4_6")%>   </Care_Jumin_4_6> 
		<Care_Jumin_4_7>    <%=Rs("Care_Jumin_4_7")%>   </Care_Jumin_4_7> 
		<Care_Jumin_4_8>    <%=Rs("Care_Jumin_4_8")%>   </Care_Jumin_4_8> 
		<Care_Jumin_4_9>    <%=Rs("Care_Jumin_4_9")%>   </Care_Jumin_4_9> 
		<Care_Jumin_4_10>   <%=Rs("Care_Jumin_4_10")%>  </Care_Jumin_4_10>
		<Care_Jumin_4_11>   <%=Rs("Care_Jumin_4_11")%>  </Care_Jumin_4_11>
		<Care_Jumin_4_12>   <%=Rs("Care_Jumin_4_12")%>  </Care_Jumin_4_12>
		<Care_Jumin_4_13>   <%=Rs("Care_Jumin_4_13")%>  </Care_Jumin_4_13>
		<Care_Jumin_5_1>    <%=Rs("Care_Jumin_5_1")%>   </Care_Jumin_5_1> 
		<Care_Jumin_5_2>    <%=Rs("Care_Jumin_5_2")%>   </Care_Jumin_5_2> 
		<Care_Jumin_5_3>    <%=Rs("Care_Jumin_5_3")%>   </Care_Jumin_5_3> 
		<Care_Jumin_5_4>    <%=Rs("Care_Jumin_5_4")%>   </Care_Jumin_5_4> 
		<Care_Jumin_5_5>    <%=Rs("Care_Jumin_5_5")%>   </Care_Jumin_5_5> 
		<Care_Jumin_5_6>    <%=Rs("Care_Jumin_5_6")%>   </Care_Jumin_5_6> 
		<Care_Jumin_5_7>    <%=Rs("Care_Jumin_5_7")%>   </Care_Jumin_5_7> 
		<Care_Jumin_5_8>    <%=Rs("Care_Jumin_5_8")%>   </Care_Jumin_5_8> 
		<Care_Jumin_5_9>    <%=Rs("Care_Jumin_5_9")%>   </Care_Jumin_5_9> 
		<Care_Jumin_5_10>   <%=Rs("Care_Jumin_5_10")%>  </Care_Jumin_5_10>
		<Care_Jumin_5_11>   <%=Rs("Care_Jumin_5_11")%>  </Care_Jumin_5_11>
		<Care_Jumin_5_12>   <%=Rs("Care_Jumin_5_12")%>  </Care_Jumin_5_12>
		<Care_Jumin_5_13>   <%=Rs("Care_Jumin_5_13")%>  </Care_Jumin_5_13>
		<Care_Jumin_6_1>    <%=Rs("Care_Jumin_6_1")%>   </Care_Jumin_6_1> 
		<Care_Jumin_6_2>    <%=Rs("Care_Jumin_6_2")%>   </Care_Jumin_6_2> 
		<Care_Jumin_6_3>    <%=Rs("Care_Jumin_6_3")%>   </Care_Jumin_6_3> 
		<Care_Jumin_6_4>    <%=Rs("Care_Jumin_6_4")%>   </Care_Jumin_6_4> 
		<Care_Jumin_6_5>    <%=Rs("Care_Jumin_6_5")%>   </Care_Jumin_6_5> 
		<Care_Jumin_6_6>    <%=Rs("Care_Jumin_6_6")%>   </Care_Jumin_6_6> 
		<Care_Jumin_6_7>    <%=Rs("Care_Jumin_6_7")%>   </Care_Jumin_6_7> 
		<Care_Jumin_6_8>    <%=Rs("Care_Jumin_6_8")%>   </Care_Jumin_6_8> 
		<Care_Jumin_6_9>    <%=Rs("Care_Jumin_6_9")%>   </Care_Jumin_6_9> 
		<Care_Jumin_6_10>   <%=Rs("Care_Jumin_6_10")%>  </Care_Jumin_6_10>
		<Care_Jumin_6_11>   <%=Rs("Care_Jumin_6_11")%>  </Care_Jumin_6_11>
		<Care_Jumin_6_12>   <%=Rs("Care_Jumin_6_12")%>  </Care_Jumin_6_12>
		<Care_Jumin_6_13>   <%=Rs("Care_Jumin_6_13")%>  </Care_Jumin_6_13>
		<Care_Jumin_7_1>    <%=Rs("Care_Jumin_7_1")%>   </Care_Jumin_7_1> 
		<Care_Jumin_7_2>    <%=Rs("Care_Jumin_7_2")%>   </Care_Jumin_7_2> 
		<Care_Jumin_7_3>    <%=Rs("Care_Jumin_7_3")%>   </Care_Jumin_7_3> 
		<Care_Jumin_7_4>    <%=Rs("Care_Jumin_7_4")%>   </Care_Jumin_7_4> 
		<Care_Jumin_7_5>    <%=Rs("Care_Jumin_7_5")%>   </Care_Jumin_7_5> 
		<Care_Jumin_7_6>    <%=Rs("Care_Jumin_7_6")%>   </Care_Jumin_7_6> 
		<Care_Jumin_7_7>    <%=Rs("Care_Jumin_7_7")%>   </Care_Jumin_7_7> 
		<Care_Jumin_7_8>    <%=Rs("Care_Jumin_7_8")%>   </Care_Jumin_7_8> 
		<Care_Jumin_7_9>    <%=Rs("Care_Jumin_7_9")%>   </Care_Jumin_7_9> 
		<Care_Jumin_7_10>   <%=Rs("Care_Jumin_7_10")%>  </Care_Jumin_7_10>
		<Care_Jumin_7_11>   <%=Rs("Care_Jumin_7_11")%>  </Care_Jumin_7_11>
		<Care_Jumin_7_12>   <%=Rs("Care_Jumin_7_12")%>  </Care_Jumin_7_12>
		<Care_Jumin_7_13>   <%=Rs("Care_Jumin_7_13")%>  </Care_Jumin_7_13>
		
	</Insur_Data>
<%
		Rs.MoveNext
	wEnd

Set Rs = Nothing
%>
</root>
<%
Set Doc = Nothing
%><!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
