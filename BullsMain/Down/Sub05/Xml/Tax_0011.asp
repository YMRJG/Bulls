<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%

'===================================================
' XML 객체 생성
'===================================================
Set Doc = Server.CreateObject("MSXML2.DomDocument")

Fac_Code = MyRequest(Request("Fac_Code"),"x")
Print_Date = MyRequest(Request("Print_Date"),"Date")

'**************************************** 납부처 알아오기 **************************************************/
If Fac_Code = "ALL" Then

	sDef = ""
	sDef = sDef & " Select "
	sDef = sDef & "			 A.Com_Name "
	sDef = sDef & "			,A.Boss_Name "
	sDef = sDef & "			,A.Com_Tel "
	sDef = sDef & "			,A.Regi_No 		as Regi_No "
	sDef = sDef & "			,A.Address 		as Com_Addr "
	sDef = sDef & "			,C.Tax_Name 	as Tax_Name "
	sDef = sDef & "			,A.User_Email 	as Tax_Email "

	sDef = sDef & " From "
	sDef = sDef & "			ASP_Common.dbo.TB7001 A "

	sDef = sDef & "			Left Outer Join ASP_Common.dbo.TB7002 B"
	sDef = sDef & "		On 	A.Com_Code = B.Com_Code "

	sDef = sDef & " 		Left Outer Join ASP_Common.dbo.TB7037 C "
	sDef = sDef & "		On B.Fac_Tax_Office = C.Tax_Code "
	sDef = sDef & " Where "
	sDef = sDef & "			A.Com_Code = '" & Com_Code & "'"
	sDef = sDef & "		And B.Fac_Code = ( 	Select "
	sDef = sDef & "									Top 1 D.Fac_Code "
	sDef = sDef & "							From "
	sDef = sDef & "									ASP_Common.dbo.TB7002 D "
	sDef = sDef & "							Where "
	sDef = sDef & "									A.Com_Code = D.Com_Code "
	sDef = sDef & "							Order by "
	sDef = sDef & "									D.Fac_Code ) "	
	
	Set Rs = Dbcon.Execute(sDef)

		Com_Name = Trim(Rs("Com_Name"))
		Boss_Name = Trim(Rs("Boss_Name"))
		Com_Tel = Trim(Rs("Com_Tel"))
		Fac_Regi_No = Trim(Rs("Regi_No"))
		Fac_Addr = Trim(Rs("Com_Addr"))
		Tax_Name = Rs("Tax_Name")
		Tax_Email = Rs("Tax_Email")

	Set Rs = Nothing

Else

	sDef = ""
	sDef = sDef & " Select "
	sDef = sDef & "			 Case When IsNull(B.Fac_Front_Name,'') = '' Then A.Com_Name Else B.Fac_Front_Name End	as Com_Name "
	sDef = sDef & "			,Case When IsNull(B.Fac_Boss_Name,'') = ''  Then A.Boss_Name Else B.Fac_Boss_Name End 	as Boss_Name "
	sDef = sDef & "			,A.Com_Tel "
	sDef = sDef & "			,B.Fac_Regi_No 		as Regi_No"
	sDef = sDef & "			,B.Address 			as Com_Addr"
	sDef = sDef & "			,C.Tax_Name "
	sDef = sDef & "			,A.User_Email 		as Tax_Email "
	sDef = sDef & " From "
	sDef = sDef & "			ASP_Common.dbo.TB7001 A "

	sDef = sDef & "			Left Outer Join ASP_Common.dbo.TB7002 B"
	sDef = sDef & "		On 	A.Com_Code = B.Com_Code "

	sDef = sDef & " 		Left Outer Join ASP_Common.dbo.TB7037 C "
	sDef = sDef & "		On B.Fac_Tax_Office = C.Tax_Code "
	sDef = sDef & "	Where "
	sDef = sDef & "			A.Com_Code = '"& Com_Code &"'"
	sDef = sDef & "		And B.Fac_Code = '"& Fac_Code &"'"

	Set Rs = Dbcon.Execute(sDef)

		Com_Name = Trim(Rs("Com_Name"))
		Boss_Name = Trim(Rs("Boss_Name"))
		Com_Tel = Trim(Rs("Com_Tel"))
		Fac_Regi_No = Trim(Rs("Regi_No"))
		Fac_Addr = Trim(Rs("Com_Addr"))
		Tax_Name = Rs("Tax_Name")
		Tax_Email = Rs("Tax_Email")
	
	Set Rs = Nothing

End If

'***************************************************메인쿼리*****************************************************************

	sDef = ""
	sDef = sDef & " Select "
	sDef = sDef & "			 Com_Code "
	sDef = sDef & "			,Base_Yymm "
	sDef = sDef & "			,Jiguk_Yymm "
	sDef = sDef & "			,Print_Date "
	sDef = sDef & "			,Report_Gubun "
	sDef = sDef & "			,All_Give_Gubun "
	sDef = sDef & "			,A01_Mem 				as A01_Mem  "
	sDef = sDef & "			,A01_Tot 				as A01_Tot  "
	sDef = sDef & "			,A01_Dedu1 				as A01_Dedu1  "
	sDef = sDef & "			,A01_Spe 				as A01_Spe  "
	sDef = sDef & "			,A01_Kasan 				as A01_Kasan  "
	sDef = sDef & "			,A02_Mem 				as A02_Mem  "
	sDef = sDef & "			,A02_Tot 				as A02_Tot  "
	sDef = sDef & "			,A02_Dedu1 				as A02_Dedu1  "
	sDef = sDef & "			,A02_Spe 				as A02_Spe  "
	sDef = sDef & "			,A02_Kasan 				as A02_Kasan  "
	sDef = sDef & "			,A03_Mem 				as A03_Mem  "
	sDef = sDef & "			,A03_Tot 				as A03_Tot  "
	sDef = sDef & "			,A03_Dedu1 				as A03_Dedu1  "
	sDef = sDef & "			,A03_Kasan 				as A03_Kasan  "
	sDef = sDef & "			,A04_Mem 				as A04_Mem  "
	sDef = sDef & "			,A04_Tot 				as A04_Tot  "
	sDef = sDef & "			,A04_Dedu1 				as A04_Dedu1  "
	sDef = sDef & "			,A04_Spe 				as A04_Spe  "
	sDef = sDef & "			,A04_Kasan 				as A04_Kasan  "
	sDef = sDef & "			,A10_Mem 				as A10_Mem  "
	sDef = sDef & "			,A10_Tot 				as A10_Tot  "
	sDef = sDef & "			,A10_Dedu1 				as A10_Dedu1  "
	sDef = sDef & "			,A10_Spe 				as A10_Spe  "
	sDef = sDef & "			,A10_Kasan 				as A10_Kasan  "
	sDef = sDef & "			,A10_RePay 				as A10_RePay  "
	sDef = sDef & "			,A10_AddKasan 			as A10_AddKasan "
	sDef = sDef & "			,A10_Spe_1 				as A10_Spe_1  "
	sDef = sDef & "			,A20_Mem 				as A20_Mem  "
	sDef = sDef & "			,A20_Tot 				as A20_Tot  "
	sDef = sDef & "			,A20_Dedu1 				as A20_Dedu1  "
	sDef = sDef & "			,A20_Kasan 				as A20_Kasan  "
	sDef = sDef & "			,A20_RePay 				as A20_RePay  "
	sDef = sDef & "			,A20_AddKasan 			as A20_AddKasan "
	sDef = sDef & "			,A25_Mem 				as A25_Mem  "
	sDef = sDef & "			,A25_Tot 				as A25_Tot  "
	sDef = sDef & "			,A25_Dedu1 				as A25_Dedu1  "
	sDef = sDef & "			,A25_Kasan 				as A25_Kasan  "
	sDef = sDef & "			,A26_Mem 				as A26_Mem  "
	sDef = sDef & "			,A26_Tot 				as A26_Tot  "
	sDef = sDef & "			,A26_Dedu1 				as A26_Dedu1  "
	sDef = sDef & "			,A26_Spe 				as A26_Spe  "
	sDef = sDef & "			,A26_Kasan 				as A26_Kasan  "
	sDef = sDef & "			,A30_Mem 				as A30_Mem  "
	sDef = sDef & "			,A30_Tot 				as A30_Tot  "
	sDef = sDef & "			,A30_Dedu1 				as A30_Dedu1  "
	sDef = sDef & "			,A30_Spe 				as A30_Spe  "
	sDef = sDef & "			,A30_Kasan 				as A30_Kasan  "
	sDef = sDef & "			,A30_RePay 				as A30_RePay  "
	sDef = sDef & "			,A30_AddKasan 			as A30_AddKasan "
	sDef = sDef & "			,A30_Spe_1 				as A30_Spe_1  "
	sDef = sDef & "			,A40_Mem 				as A40_Mem  "
	sDef = sDef & "			,A40_Tot 				as A40_Tot  "
	sDef = sDef & "			,A40_Dedu1 				as A40_Dedu1  "
	sDef = sDef & "			,A40_Kasan 				as A40_Kasan  "
	sDef = sDef & "			,A40_RePay 				as A40_RePay  "
	sDef = sDef & "			,A40_AddKasan 			as A40_AddKasan "
	sDef = sDef & "			,IsNull(A45_Mem,0) 				as A45_Mem  "
	sDef = sDef & "			,IsNull(A45_Tot,0) 				as A45_Tot  "
	sDef = sDef & "			,IsNull(A45_Dedu1,0) 				as A45_Dedu1  "
	sDef = sDef & "			,IsNull(A45_Kasan,0) 				as A45_Kasan  "
	sDef = sDef & "			,IsNull(A45_RePay,0) 				as A45_RePay  "
	sDef = sDef & "			,IsNull(A45_AddKasan,0)				as A45_AddKasan "
	sDef = sDef & "			,IsNull(A46_Mem,0) 				as A46_Mem  "
	sDef = sDef & "			,IsNull(A46_Tot,0) 				as A46_Tot  "
	sDef = sDef & "			,IsNull(A46_Dedu1,0) 				as A46_Dedu1  "
	sDef = sDef & "			,IsNull(A46_Kasan,0) 				as A46_Kasan  "
	sDef = sDef & "			,IsNull(A46_RePay,0) 				as A46_RePay  "
	sDef = sDef & "			,IsNull(A46_AddKasan,0)				as A46_AddKasan "
	sDef = sDef & "			,IsNull(A47_Mem,0) 				as A47_Mem  "
	sDef = sDef & "			,IsNull(A47_Tot,0) 				as A47_Tot  "
	sDef = sDef & "			,IsNull(A47_Dedu1,0) 				as A47_Dedu1  "
	sDef = sDef & "			,IsNull(A47_Kasan,0) 				as A47_Kasan  "
	sDef = sDef & "			,IsNull(A47_RePay,0) 				as A47_RePay  "
	sDef = sDef & "			,IsNull(A47_AddKasan,0)				as A47_AddKasan "
	sDef = sDef & "			,A50_Mem 				as A50_Mem  "
	sDef = sDef & "			,A50_Tot 				as A50_Tot  "
	sDef = sDef & "			,A50_Dedu1 				as A50_Dedu1  "
	sDef = sDef & "			,A50_Spe 				as A50_Spe  "
	sDef = sDef & "			,A50_Kasan 				as A50_Kasan  "
	sDef = sDef & "			,A50_RePay 				as A50_RePay  "
	sDef = sDef & "			,A50_AddKasan 			as A50_AddKasan "
	sDef = sDef & "			,A50_Spe_1 				as A50_Spe_1  "
	sDef = sDef & "			,A60_Mem 				as A60_Mem  "
	sDef = sDef & "			,A60_Tot 				as A60_Tot  "
	sDef = sDef & "			,A60_Dedu1 				as A60_Dedu1  "
	sDef = sDef & "			,A60_Spe 				as A60_Spe  "
	sDef = sDef & "			,A60_Kasan 				as A60_Kasan  "
	sDef = sDef & "			,A60_RePay 				as A60_RePay  "
	sDef = sDef & "			,A60_AddKasan 			as A60_AddKasan "
	sDef = sDef & "			,A60_Spe_1 				as A60_Spe_1  "
	sDef = sDef & "			,A69_Mem 				as A69_Mem  "
	sDef = sDef & "			,A69_Dedu1 				as A69_Dedu1  "
	sDef = sDef & "			,A69_Spe 				as A69_Spe  "
	sDef = sDef & "			,A69_Kasan 				as A69_Kasan  "
	sDef = sDef & "			,A69_RePay 				as A69_RePay  "
	sDef = sDef & "			,A69_AddKasan 			as A69_AddKasan "
	sDef = sDef & "			,A69_Spe_1 				as A69_Spe_1  "
	sDef = sDef & "			,A80_Mem 				as A80_Mem  "
	sDef = sDef & "			,A80_Tot 				as A80_Tot  "
	sDef = sDef & "			,A80_Dedu1 				as A80_Dedu1  "
	sDef = sDef & "			,A80_Kasan 				as A80_Kasan  "
	sDef = sDef & "			,A80_RePay 				as A80_RePay  "
	sDef = sDef & "			,A80_AddKasan 			as A80_AddKasan "
	sDef = sDef & "			,A90_Dedu1 				as A90_Dedu1  "
	sDef = sDef & "			,A90_Spe 				as A90_Spe  "
	sDef = sDef & "			,A90_Kasan 				as A90_Kasan  "
	sDef = sDef & "			,A90_RePay 				as A90_RePay  "
	sDef = sDef & "			,A90_AddKasan 			as A90_AddKasan "
	sDef = sDef & "			,A90_Spe_1 				as A90_Spe_1  "
	sDef = sDef & "			,A99_Mem 				as A99_Mem  "
	sDef = sDef & "			,A99_Tot 				as A99_Tot  "
	sDef = sDef & "			,A99_Dedu1 				as A99_Dedu1  "
	sDef = sDef & "			,A99_Spe 				as A99_Spe  "
	sDef = sDef & "			,A99_Kasan 				as A99_Kasan  "
	sDef = sDef & "			,A99_RePay 				as A99_RePay  "
	sDef = sDef & "			,A99_AddKasan 			as A99_AddKasan "
	sDef = sDef & "			,A99_Spe_1 				as A99_Spe_1 "
	sDef = sDef & "			,LMonth_Dedu 			as LMonth_Dedu "
	sDef = sDef & "			,Req_Dedu 				as Req_Dedu "
	sDef = sDef & "			,Real_Dedu 				as Real_Dedu "
	sDef = sDef & "			,Normal_RePay 			as Normal_RePay "
	sDef = sDef & "			,Invest_RePay 			as Invest_RePay "
	sDef = sDef & "			,Real_RePay 			as Real_RePay "
	sDef = sDef & "			,RePay_Tot 				as RePay_Tot "
	sDef = sDef & "			,NMonth_RePay 			as NMonth_RePay "
	sDef = sDef & "			,ISNULL(ETC_REPAY,0) 				as ETC_REPAY "
	sDef = sDef & "			,ISNULL(MERGE_REPAY,0) 			as MERGE_REPAY "
	sDef = sDef & "			,ISNULL(APPLY_REPAY,0) 			as APPLY_REPAY "
	sDef = sDef & "			,Semu_Name "
	sDef = sDef & "			,Semu_No "
	sDef = sDef & "			,Semu_Tel "
	sDef = sDef & " From "
	sDef = sDef & "			TB2141 "
	sDef = sDef & " Where "
	sDef = sDef & "			Com_Code   = '" & Com_Code & "'"
	sDef = sDef & "		And Fac_Code='"& Fac_Code &"'"
	sDef = sDef & "		And Print_Date = '"& Print_Date &"'"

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
<% While Not Rs.EOF %>
	<Tax_Data>
			<COM_NAME>		<%=COM_NAME%>				</COM_NAME>   
			<BOSS_NAME>		<%=BOSS_NAME%>				</BOSS_NAME>  
			<COM_TEL>		<%=COM_TEL%>				</COM_TEL>    
			<FAC_REGI_NO>	<%=FAC_REGI_NO%>			</FAC_REGI_NO>
			<FAC_ADDR>		<%=FAC_ADDR%>				</FAC_ADDR>
			<TAX_NAME>		<%=Tax_Name%> 세무서장 귀하</TAX_NAME>
			<TAX_EMAIL>		<%=TAX_EMAIL%>	</TAX_EMAIL>
			<BASE_YYMM>		<%=RS("BASE_YYMM")%></BASE_YYMM>
			<JIGUK_YYMM><%=RS("JIGUK_YYMM")%></JIGUK_YYMM>
			<A01_MEM>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A01_MEM")),"-","△")%></A01_MEM>
			<A01_TOT>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A01_TOT")),"-","△")%></A01_TOT>
			<A01_DEDU1>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A01_DEDU1")),"-","△")%>		</A01_DEDU1>
			<A01_SPE>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A01_SPE")),"-","△")%>			</A01_SPE>
			<A01_KASAN>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A01_KASAN")),"-","△")%>		</A01_KASAN>
			<A02_MEM>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A02_MEM")),"-","△")%>			</A02_MEM>
			<A02_TOT>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A02_TOT")),"-","△")%>			</A02_TOT>
			<A02_DEDU1>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A02_DEDU1")),"-","△")%>		</A02_DEDU1>
			<A02_SPE>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A02_SPE")),"-","△")%>			</A02_SPE>
			<A02_KASAN>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A02_KASAN")),"-","△")%>		</A02_KASAN>
			<A03_MEM>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A03_MEM")),"-","△")%>			</A03_MEM>
			<A03_TOT>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A03_TOT")),"-","△")%>			</A03_TOT>
			<A03_DEDU1>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A03_DEDU1")),"-","△")%>		</A03_DEDU1>
			<A03_KASAN>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A03_KASAN")),"-","△")%>		</A03_KASAN>
			<A04_MEM>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A04_MEM")),"-","△")%>			</A04_MEM>
			<A04_TOT>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A04_TOT")),"-","△")%>			</A04_TOT>
			<A04_DEDU1>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A04_DEDU1")),"-","△")%>		</A04_DEDU1>
			<A04_SPE>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A04_SPE")),"-","△")%>			</A04_SPE>
			<A04_KASAN>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A04_KASAN")),"-","△")%>		</A04_KASAN>
			<A10_MEM>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A10_MEM")),"-","△")%>			</A10_MEM>
			<A10_TOT>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A10_TOT")),"-","△")%>			</A10_TOT>
			<A10_DEDU1>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A10_DEDU1")),"-","△")%>		</A10_DEDU1>
			<A10_SPE>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A10_SPE")),"-","△")%>			</A10_SPE>
			<A10_KASAN>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A10_KASAN")),"-","△")%>		</A10_KASAN>
			<A10_REPAY>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A10_REPAY")),"-","△")%>		</A10_REPAY>
			<A10_ADDKASAN>	<%=REPLACE(CONVERT_FORMATNUMBER(RS("A10_ADDKASAN")),"-","△")%>		</A10_ADDKASAN>
			<A10_SPE_1>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A10_SPE_1")),"-","△")%>		</A10_SPE_1>
			<A20_MEM>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A20_MEM")),"-","△")%>			</A20_MEM>
			<A20_TOT>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A20_TOT")),"-","△")%>			</A20_TOT>
			<A20_DEDU1>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A20_DEDU1")),"-","△")%>		</A20_DEDU1>
			<A20_KASAN>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A20_KASAN")),"-","△")%>		</A20_KASAN>
			<A20_REPAY>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A20_REPAY")),"-","△")%>		</A20_REPAY>
			<A20_ADDKASAN>	<%=REPLACE(CONVERT_FORMATNUMBER(RS("A20_ADDKASAN")),"-","△")%>		</A20_ADDKASAN>
			<A25_MEM>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A25_MEM")),"-","△")%>			</A25_MEM>
			<A25_TOT>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A25_TOT")),"-","△")%>			</A25_TOT>
			<A25_DEDU1>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A25_DEDU1")),"-","△")%>		</A25_DEDU1>
			<A25_KASAN>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A25_KASAN")),"-","△")%>		</A25_KASAN>
			<A26_MEM>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A26_MEM")),"-","△")%>			</A26_MEM>
			<A26_TOT>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A26_TOT")),"-","△")%>			</A26_TOT>
			<A26_DEDU1>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A26_DEDU1")),"-","△")%>		</A26_DEDU1>
			<A26_SPE>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A26_SPE")),"-","△")%>			</A26_SPE>
			<A26_KASAN>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A26_KASAN")),"-","△")%>		</A26_KASAN>
			<A30_MEM>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A30_MEM")),"-","△")%>			</A30_MEM>
			<A30_TOT>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A30_TOT")),"-","△")%>			</A30_TOT>
			<A30_DEDU1>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A30_DEDU1")),"-","△")%>		</A30_DEDU1>
			<A30_SPE>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A30_SPE")),"-","△")%>			</A30_SPE>
			<A30_KASAN>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A30_KASAN")),"-","△")%>		</A30_KASAN>
			<A30_REPAY>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A30_REPAY")),"-","△")%>		</A30_REPAY>
			<A30_ADDKASAN>	<%=REPLACE(CONVERT_FORMATNUMBER(RS("A30_ADDKASAN")),"-","△")%>		</A30_ADDKASAN>
			<A30_SPE_1>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A30_SPE_1")),"-","△")%>		</A30_SPE_1>
			<A40_MEM>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A40_MEM")),"-","△")%>			</A40_MEM>
			<A40_TOT>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A40_TOT")),"-","△")%>			</A40_TOT>
			<A40_DEDU1>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A40_DEDU1")),"-","△")%>		</A40_DEDU1>
			<A40_KASAN>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A40_KASAN")),"-","△")%>		</A40_KASAN>
			<A40_REPAY>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A40_REPAY")),"-","△")%>		</A40_REPAY>
			<A40_ADDKASAN>	<%=REPLACE(CONVERT_FORMATNUMBER(RS("A40_ADDKASAN")),"-","△")%>		</A40_ADDKASAN>
			<A45_MEM>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A45_MEM")),"-","△")%>		</A45_MEM>
			<A45_TOT>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A45_TOT")),"-","△")%>		</A45_TOT>
			<A45_DEDU1>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A45_DEDU1")),"-","△")%>		</A45_DEDU1>
			<A45_KASAN>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A45_KASAN")),"-","△")%>		</A45_KASAN>
			<A45_REPAY>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A45_REPAY")),"-","△")%>		</A45_REPAY>
			<A45_ADDKASAN>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A45_ADDKASAN")),"-","△")%>		</A45_ADDKASAN>
			<A46_MEM>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A46_MEM")),"-","△")%>		</A46_MEM>
			<A46_TOT>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A46_TOT")),"-","△")%>		</A46_TOT>
			<A46_DEDU1>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A46_DEDU1")),"-","△")%>		</A46_DEDU1>
			<A46_KASAN>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A46_KASAN")),"-","△")%>		</A46_KASAN>
			<A46_REPAY>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A46_REPAY")),"-","△")%>		</A46_REPAY>
			<A46_ADDKASAN>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A46_ADDKASAN")),"-","△")%>		</A46_ADDKASAN>
			<A47_MEM>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A47_MEM")),"-","△")%>		</A47_MEM>
			<A47_TOT>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A47_TOT")),"-","△")%>		</A47_TOT>
			<A47_DEDU1>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A47_DEDU1")),"-","△")%>		</A47_DEDU1>
			<A47_KASAN>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A47_KASAN")),"-","△")%>		</A47_KASAN>
			<A47_REPAY>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A47_REPAY")),"-","△")%>		</A47_REPAY>
			<A47_ADDKASAN>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A47_ADDKASAN")),"-","△")%>		</A47_ADDKASAN>			
			<A50_MEM>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A50_MEM")),"-","△")%>			</A50_MEM>
			<A50_TOT>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A50_TOT")),"-","△")%>			</A50_TOT>
			<A50_DEDU1>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A50_DEDU1")),"-","△")%>		</A50_DEDU1>
			<A50_SPE>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A50_SPE")),"-","△")%>			</A50_SPE>
			<A50_KASAN>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A50_KASAN")),"-","△")%>		</A50_KASAN>
			<A50_REPAY>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A50_REPAY")),"-","△")%>		</A50_REPAY>
			<A50_ADDKASAN>	<%=REPLACE(CONVERT_FORMATNUMBER(RS("A50_ADDKASAN")),"-","△")%>		</A50_ADDKASAN>
			<A50_SPE_1>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A50_SPE_1")),"-","△")%>		</A50_SPE_1>
			<A60_MEM>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A60_MEM")),"-","△")%>			</A60_MEM>
			<A60_TOT>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A60_TOT")),"-","△")%>			</A60_TOT>
			<A60_DEDU1>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A60_DEDU1")),"-","△")%>		</A60_DEDU1>
			<A60_SPE>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A60_SPE")),"-","△")%>			</A60_SPE>
			<A60_KASAN>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A60_KASAN")),"-","△")%>		</A60_KASAN>
			<A60_REPAY>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A60_REPAY")),"-","△")%>		</A60_REPAY>
			<A60_ADDKASAN>	<%=REPLACE(CONVERT_FORMATNUMBER(RS("A60_ADDKASAN")),"-","△")%>		</A60_ADDKASAN>
			<A60_SPE_1>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A60_SPE_1")),"-","△")%>		</A60_SPE_1>
			<A69_MEM>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A69_MEM")),"-","△")%>			</A69_MEM>
			<A69_DEDU1>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A69_DEDU1")),"-","△")%>		</A69_DEDU1>
			<A69_SPE>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A69_SPE")),"-","△")%>			</A69_SPE>
			<A69_KASAN>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A69_KASAN")),"-","△")%>		</A69_KASAN>
			<A69_REPAY>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A69_REPAY")),"-","△")%>		</A69_REPAY>
			<A69_ADDKASAN>	<%=REPLACE(CONVERT_FORMATNUMBER(RS("A69_ADDKASAN")),"-","△")%>		</A69_ADDKASAN>
			<A69_SPE_1>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A69_SPE_1")),"-","△")%>		</A69_SPE_1>
			<A80_MEM>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A80_MEM")),"-","△")%>			</A80_MEM>
			<A80_TOT>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A80_TOT")),"-","△")%>			</A80_TOT>
			<A80_DEDU1>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A80_DEDU1")),"-","△")%>		</A80_DEDU1>
			<A80_KASAN>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A80_KASAN")),"-","△")%>		</A80_KASAN>
			<A80_REPAY>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A80_REPAY")),"-","△")%>		</A80_REPAY>
			<A80_ADDKASAN>	<%=REPLACE(CONVERT_FORMATNUMBER(RS("A80_ADDKASAN")),"-","△")%>		</A80_ADDKASAN>
			<A90_DEDU1>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A90_DEDU1")),"-","△")%>		</A90_DEDU1>
			<A90_SPE>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A90_SPE")),"-","△")%>			</A90_SPE>
			<A90_KASAN>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A90_KASAN")),"-","△")%>		</A90_KASAN>
			<A90_REPAY>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A90_REPAY")),"-","△")%>		</A90_REPAY>
			<A90_ADDKASAN>	<%=REPLACE(CONVERT_FORMATNUMBER(RS("A90_ADDKASAN")),"-","△")%>		</A90_ADDKASAN>
			<A90_SPE_1>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A90_SPE_1")),"-","△")%>		</A90_SPE_1>
			<A99_MEM>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A99_MEM")),"-","△")%>			</A99_MEM>
			<A99_TOT>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A99_TOT")),"-","△")%>			</A99_TOT>
			<A99_DEDU1>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A99_DEDU1")),"-","△")%>		</A99_DEDU1>
			<A99_SPE>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A99_SPE")),"-","△")%>			</A99_SPE>
			<A99_KASAN>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A99_KASAN")),"-","△")%>		</A99_KASAN>
			<A99_REPAY>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A99_REPAY")),"-","△")%>		</A99_REPAY>
			<A99_ADDKASAN>	<%=REPLACE(CONVERT_FORMATNUMBER(RS("A99_ADDKASAN")),"-","△")%>		</A99_ADDKASAN>
			<A99_SPE_1>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("A99_SPE_1")),"-","△")%>		</A99_SPE_1>
			<LMONTH_DEDU>	<%=REPLACE(CONVERT_FORMATNUMBER(RS("LMONTH_DEDU")),"-","△")%>		</LMONTH_DEDU>
			<REQ_DEDU>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("REQ_DEDU")),"-","△")%>			</REQ_DEDU>
			<REAL_DEDU>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("REAL_DEDU")),"-","△")%>		</REAL_DEDU>
			<NORMAL_REPAY>	<%=REPLACE(CONVERT_FORMATNUMBER(RS("NORMAL_REPAY")),"-","△")%>		</NORMAL_REPAY>
			<INVEST_REPAY>	<%=REPLACE(CONVERT_FORMATNUMBER(RS("INVEST_REPAY")),"-","△")%>		</INVEST_REPAY>
			<REAL_REPAY>	<%=REPLACE(CONVERT_FORMATNUMBER(RS("REAL_REPAY")),"-","△")%>		</REAL_REPAY>
			<REPAY_TOT>		<%=REPLACE(CONVERT_FORMATNUMBER(RS("REPAY_TOT")),"-","△")%>		</REPAY_TOT>
			<NMONTH_REPAY>	<%=REPLACE(CONVERT_FORMATNUMBER(RS("NMONTH_REPAY")),"-","△")%>		</NMONTH_REPAY> 
			<ETC_REPAY>	<%=REPLACE(CONVERT_FORMATNUMBER(RS("ETC_REPAY")),"-","△")%>		</ETC_REPAY> 
			<MERGE_REPAY>	<%=REPLACE(CONVERT_FORMATNUMBER(RS("MERGE_REPAY")),"-","△")%>		</MERGE_REPAY> 
			<APPLY_REPAY>	<%=REPLACE(CONVERT_FORMATNUMBER(RS("APPLY_REPAY")),"-","△")%>		</APPLY_REPAY> 									

			<BOSS_PRINT>원천징수의무자 <%=Boss_Name%> (서명 또는 인) </BOSS_PRINT>
			<PRINT_DATE><%=PRINT_DATE%></PRINT_DATE><SEMU_NAME><%=RS("SEMU_NAME")%></SEMU_NAME><SEMU_TEL><%=RS("SEMU_TEL")%></SEMU_TEL><SEMU_NO><%=RS("SEMU_NO")%></SEMU_NO></Tax_Data><% RS.MOVENEXT 
	wEnd %></root><%
Set Rs = Nothing
Set Doc = Nothing
%><!--#include virtual="/Common_Files/sysAdoDiscon.html" -->

