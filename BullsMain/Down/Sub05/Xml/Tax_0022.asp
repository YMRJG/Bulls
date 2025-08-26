<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%

'===================================================
' XML 객체 생성
'===================================================
Set Doc = Server.CreateObject("MSXML2.DomDocument")

Jumin_Tax_Type = MyRequest(Request("Jumin_Tax_Type"),"x")
Print_Date = MyRequest(Request("Print_Date"),"Date")
'Print_Front_Date = MyRequest(Request("Print_Front_Date"),"Date")

'****************************************사업장 기본정보 가져오기***************************************************

sDef = ""
sDef = sDef & " Select "
sDef = sDef & " 			 Case When IsNull(B.ComTax_Name,'') <> ''   Then B.ComTax_Name "
sDef = sDef & "					  Else A.Com_Name End													as Com_Name "

sDef = sDef & " 			,Case When IsNull(B.ComTax_Regi,'') <> ''   Then B.ComTax_Regi "
sDef = sDef & "					  Else A.Regi_No End													as Regi_No "

sDef = sDef & " 			,Case When IsNull(B.ComTax_Boss,'') <> ''   Then B.ComTax_Boss "
sDef = sDef & " 				  Else A.Boss_Name End													as Boss_Name "

sDef = sDef & "				,Case When IsNull(B.ComTax_Addr,'') <> ''   Then B.ComTax_Addr "
sDef = sDef & "					  Else A.Address End													as Com_Addr "

sDef = sDef & "  			,Case When IsNull(B.ComTax_Tel,'') <> ''    Then B.ComTax_Tel "
sDef = sDef & "  				  Else A.User_Tel End													as Com_Tel "

sDef = sDef & "  			,A.Bubin_Num																as Bubin_Num "


sDef = sDef & "				,Case When IsNull(B.ComTax_Jang,'') <> ''   Then B.ComTax_Jang "
sDef = sDef & "					  Else '' End															as Tax_Office"
sDef = sDef & " From"
sDef = sDef & " 			ASP_Common.dbo.TB7001 A "

sDef = sDef & "				Left Outer Join ASP_Common.dbo.TB7005 B"
sDef = sDef & "			On 	A.Com_Code = B.Com_Code "
sDef = sDef & "			And B.ComTax_Gubun = '"& Jumin_Tax_Type &"'"

sDef = sDef & " Where "
sDef = sDef & "				A.Com_Code = '" & Com_Code & "'"

'If Com_Code = "A004" Then 

'Response.Write sDef
'Response.End

'End If 



Set Rs = Dbcon.Execute(sDef)

	Com_Name = Rs("Com_Name")
	Boss_Name = Rs("Boss_Name")
	Regi_No = Rs("Regi_No")
	Bubin_Num = Rs("Bubin_Num")
	Com_Addr = Rs("Com_Addr")
	Com_Tel = Rs("Com_Tel")
	Tax_Office = Rs("Tax_Office")
	
Set Rs = Nothing

'**************************************** 납부처 알아오기 **************************************************/

If Tax_Office = "" Then

	If Jumin_Tax_Type = "ALL" Then
		sDef = ""
		sDef = sDef & " Select "
		sDef = sDef & "			Top 1 IsNull(ComTax_Jang,'') "
		sDef = sDef & " From "
		sDef = sDef & "			ASP_Common.dbo.TB7005 "
		sDef = sDef & " Where "
		sDef = sDef & "			Com_Code = '" & Com_Code & "'"
		sDef = sDef & "	Order By "
		sDef = sDef & "			ComTax_Gubun" 
		
		Set Rs = Dbcon.Execute(sDef)
		
		If Not Rs.BOF or Not Rs.EOF Then
			Tax_Office = Rs(0)
		Else
			Tax_Office = ""
		End If
		
		Set Rs = Nothing

	Else

		sDef = ""
		sDef = sDef & " Select "
		sDef = sDef & " 		Top 1 IsNull(ComTax_Jang,'') "
		sDef = sDef & " From"
		sDef = sDef & " 		ASP_Common.dbo.TB7005"
		sDef = sDef & " Where"
		sDef = sDef & " 		Com_Code = '" & Com_Code & "'"
		sDef = sDef & " 	and ComTax_Gubun = '"& Jumin_Tax_Type &"'"
	
		Set Rs = Dbcon.Execute(sDef)
	
		If Not Rs.BOF or Not Rs.EOF Then
			Tax_Office = Rs(0)
		Else
			Tax_Office = ""
		End If
	
		Set Rs = Nothing

	End If

End IF

'*************************************************메인쿼리********************************************************

sDef = ""
sDef = sDef & " Select "
sDef = sDef & "			 Jiguk_Date 	,Base_Yymm		,Jiguk_Yymm"
sDef = sDef & "			,A01_Mem 		,A02_Mem 		,A03_Mem 		,IsNull(A04_Mem,0) + IsNull(A10_Mem,0) + IsNull(A11_Mem,0) as A04_Mem"
sDef = sDef & "			,A05_Mem 		,A06_Mem 		,A07_Mem 		,A08_Mem 		,A09_Mem "
sDef = sDef & "			,A01_Dedu1 		,A02_Dedu1 		,A03_Dedu1 		,IsNull(A04_Dedu1,0) + IsNull(A10_Dedu1,0) + IsNull(A11_Dedu1,0)  as A04_Dedu1"
sDef = sDef & "			,A05_Dedu1 		,A06_Dedu1 		,A07_Dedu1 		,A08_Dedu1 		,A09_Dedu1 "
sDef = sDef & "			,A01_Dedu2 		,A02_Dedu2 		,A03_Dedu2 		,IsNull(A04_Dedu2,0) + IsNull(A10_Dedu2,0) + IsNull(A11_Dedu2,0)  as A04_Dedu2"
sDef = sDef & "			,A05_Dedu2 		,A06_Dedu2 		,A07_Dedu2 		,A08_Dedu2 		,A09_Dedu2 "
sDef = sDef & "			,Tot_Mem	 as Mem_Tot "
sDef = sDef & "			,Tot_Dedu1  as Dedu1_Tot"
sDef = sDef & "			,Tot_Dedu2 as Dedu2_Tot"
sDef = sDef & "			,IsNull(Print_Date,'')"
sDef = sDef & "			,A12_Mem 		,A12_Dedu1 		,A12_Dedu2 	"
sDef = sDef & "			,A13_Mem 		,A13_Dedu1 		,A13_Dedu2 	"
sDef = sDef & "			,A14_Mem 		,A14_Dedu1 		,A14_Dedu2 	"
sDef = sDef & " From "
sDef = sDef & "			TB2143 "
sDef = sDef & " Where "
sDef = sDef & " 		Com_Code   = '"& Com_Code &"'"
sDef = sDef & "		And Print_Date = '"& Print_Date &"'"
sDef = sDef & "		And Jumin_Tax_Type = '"& Jumin_Tax_Type &"'"


Set Rs = Dbcon.Execute(sDef)

If Not (Rs.EOF and Rs.BOF) Then
		Base_Yymm = Rs("Base_Yymm")
		Jiguk_Yymm = Rs("Jiguk_Yymm")
		Jiguk_Date = Rs("Jiguk_Date")
		A01_Mem    = Rs("A01_Mem")   
		A02_Mem    = Rs("A02_Mem")   
		A03_Mem    = Rs("A03_Mem")   
		A04_Mem    = Rs("A04_Mem")   
		A05_Mem    = Rs("A05_Mem")   
		A06_Mem    = Rs("A06_Mem")   
		A07_Mem    = Rs("A07_Mem")   
		A08_Mem    = Rs("A08_Mem")   
		A09_Mem    = Rs("A09_Mem")   
		A12_Mem    = Rs("A12_Mem")   
		A13_Mem    = Rs("A13_Mem")   
		A14_Mem    = Rs("A14_Mem")   
		A01_Dedu1  = Rs("A01_Dedu1") 
		A02_Dedu1  = Rs("A02_Dedu1") 
		A03_Dedu1  = Rs("A03_Dedu1") 
		A04_Dedu1  = Rs("A04_Dedu1") 
		A05_Dedu1  = Rs("A05_Dedu1") 
		A06_Dedu1  = Rs("A06_Dedu1") 
		A07_Dedu1  = Rs("A07_Dedu1") 
		A08_Dedu1  = Rs("A08_Dedu1") 
		A09_Dedu1  = Rs("A09_Dedu1") 
		A12_Dedu1  = Rs("A12_Dedu1")   
		A13_Dedu1  = Rs("A13_Dedu1")   
		A14_Dedu1  = Rs("A14_Dedu1")   
		A01_Dedu2  = Rs("A01_Dedu2") 
		A02_Dedu2  = Rs("A02_Dedu2") 
		A03_Dedu2  = Rs("A03_Dedu2") 
		A04_Dedu2  = Rs("A04_Dedu2") 
		A05_Dedu2  = Rs("A05_Dedu2") 
		A06_Dedu2  = Rs("A06_Dedu2") 
		A07_Dedu2  = Rs("A07_Dedu2") 
		A08_Dedu2  = Rs("A08_Dedu2") 
		A09_Dedu2  = Rs("A09_Dedu2")
		A12_Dedu2  = Rs("A12_Dedu2")   
		A13_Dedu2  = Rs("A13_Dedu2")   
		A14_Dedu2  = Rs("A14_Dedu2")   

		Mem_Tot	   = Rs("Mem_Tot")
		Dedu1_Tot  = Rs("Dedu1_Tot")
		Dedu2_Tot  = Rs("Dedu2_Tot")
		'/*** 소득세 계가 - (환급)이면 Zero Setting
		If CDbl(Dedu1_Tot) < 0 Then 
			Dedu1_Tot = "0" 
		End If

		'/*** 주민세 계가 - (환급)이면 Zero Setting
		If CDbl(Dedu2_Tot) < 0 Then 
			Dedu2_Tot = "0" 
		End If

		Temp_Dedu2_Tot = Dedu2_Tot

		Han_Tax    = ConvertHan(Temp_Dedu2_Tot)
End If
		
Set Rs = Nothing

'납부일자 기입해서 넘어오는 경우는 기존 제출일자에서 변경

If Print_Front_Date <> "" Then
	Print_Date = Print_Front_Date
End If

'===================================================
Response.Write "<?xml version=""1.0"" encoding=""EUC-KR"" ?>" & vbcrlf
%>
<root>
	<Tax_Data>

		<Com_Name><%="<![CDATA[" & COM_NAME & "]]>"%></Com_Name>
		<Regi_No><%="<![CDATA[" & Regi_No & "]]>"%></Regi_No>
		<Bubin_Num><%="<![CDATA[" & Bubin_Num & "]]>"%></Bubin_Num>
		<Boss_Name><%="<![CDATA[" & Boss_Name & "]]>"%></Boss_Name>		
		<Com_Addr><%="<![CDATA[" & Com_Addr & "]]>"%></Com_Addr>		
		<Com_Tel><%="<![CDATA[" & Com_Tel & "]]>"%></Com_Tel>		
		<Jiguk_Date><%=Jiguk_Date%>	</Jiguk_Date>
		<Jiguk_Yymm><%=Jiguk_Yymm%>	</Jiguk_Yymm>
		<Base_Yymm>	<%=Base_Yymm%>	</Base_Yymm>
		<Print_Date><%=Print_Date%>	</Print_Date>		
		<Tax_Office><%=Tax_Office%>	</Tax_Office>
		<Han_Tax>	<%=Han_Tax%>	</Han_Tax>
		<A01_Mem>	<%=A01_Mem%>	</A01_Mem>
		<A02_Mem>	<%=A02_Mem%>	</A02_Mem>
		<A03_Mem>	<%=A03_Mem%>	</A03_Mem>
		<A04_Mem>	<%=A04_Mem%>	</A04_Mem>
		<A05_Mem>	<%=A05_Mem%>	</A05_Mem>
		<A06_Mem>	<%=A06_Mem%>	</A06_Mem>
		<A07_Mem>	<%=A07_Mem%>	</A07_Mem>
		<A08_Mem>	<%=A08_Mem%>	</A08_Mem>
		<A09_Mem>	<%=A09_Mem%>	</A09_Mem>
		<A01_Dedu1>	<%=A01_Dedu1%>	</A01_Dedu1>
		<A02_Dedu1>	<%=A02_Dedu1%>	</A02_Dedu1>
		<A03_Dedu1>	<%=A03_Dedu1%>	</A03_Dedu1>
		<A04_Dedu1>	<%=A04_Dedu1%>	</A04_Dedu1>
		<A05_Dedu1>	<%=A05_Dedu1%>	</A05_Dedu1>
		<A06_Dedu1>	<%=A06_Dedu1%>	</A06_Dedu1>
		<A07_Dedu1>	<%=A07_Dedu1%>	</A07_Dedu1>
		<A08_Dedu1>	<%=A08_Dedu1%>	</A08_Dedu1>
		<A09_Dedu1>	<%=A09_Dedu1%>	</A09_Dedu1>
		<A01_Dedu2>	<%=A01_Dedu2%>	</A01_Dedu2>
		<A02_Dedu2>	<%=A02_Dedu2%>	</A02_Dedu2>
		<A03_Dedu2>	<%=A03_Dedu2%>	</A03_Dedu2>
		<A04_Dedu2>	<%=A04_Dedu2%>	</A04_Dedu2>
		<A05_Dedu2>	<%=A05_Dedu2%>	</A05_Dedu2>
		<A06_Dedu2>	<%=A06_Dedu2%>	</A06_Dedu2>
		<A07_Dedu2>	<%=A07_Dedu2%>	</A07_Dedu2>
		<A08_Dedu2>	<%=A08_Dedu2%>	</A08_Dedu2>
		<A09_Dedu2>	<%=A09_Dedu2%>	</A09_Dedu2>
		<Mem_Tot>	<%=Mem_Tot%>	</Mem_Tot>
		<Dedu1_Tot>	<%=Dedu1_Tot%>	</Dedu1_Tot>
		<Dedu2_Tot>	<%=Dedu2_Tot%>	</Dedu2_Tot>
		<A12_Mem>	<%=A12_Mem%>	</A12_Mem>
		<A12_Dedu1>	<%=A12_Dedu1%>	</A12_Dedu1>
		<A12_Dedu2>	<%=A12_Dedu2%>	</A12_Dedu2>
		<A13_Mem>	<%=A13_Mem%>	</A13_Mem>
		<A13_Dedu1>	<%=A13_Dedu1%>	</A13_Dedu1>
		<A13_Dedu2>	<%=A13_Dedu2%>	</A13_Dedu2>		
		<A14_Mem>	<%=A14_Mem%>	</A14_Mem>
		<A14_Dedu1>	<%=A14_Dedu1%>	</A14_Dedu1>
		<A14_Dedu2>	<%=A14_Dedu2%>	</A14_Dedu2>
	</Tax_Data>
</root><!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
