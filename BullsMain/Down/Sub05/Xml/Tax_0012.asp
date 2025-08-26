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

'****************************************사업장 기본정보 가져오기***************************************************

sDef = ""
sDef = sDef & " Select "
sDef = sDef & " 			 Case When IsNull(B.ComTax_Name ,'') <> ''   Then B.ComTax_Name "
sDef = sDef & "					  Else A.Com_Name End													as Com_Name "

sDef = sDef & " 			,Case When IsNull(B.ComTax_Regi,'') <> ''   Then B.ComTax_Regi "
sDef = sDef & "					  Else A.Regi_No End													as Regi_No "

sDef = sDef & " 			,Case When IsNull(B.ComTax_Boss,'') <> ''   Then B.ComTax_Boss "
sDef = sDef & " 				  Else A.Boss_Name End													as Boss_Name "

sDef = sDef & "				,Case When IsNull(B.ComTax_Addr,'') <> ''   Then B.ComTax_Addr "
sDef = sDef & "					  Else A.Address End													as Com_Addr "

sDef = sDef & "  			,Case When IsNull(B.ComTax_Tel,'') <> ''    Then B.ComTax_Tel "
sDef = sDef & "  				  Else A.User_Tel End													as Com_Tel "

sDef = sDef & "				,Case When IsNull(B.ComTax_Jang,'') <> ''   Then B.ComTax_Jang  + ' 귀하'"
sDef = sDef & "					  Else '' End															as Tax_Office"
sDef = sDef & " From"
sDef = sDef & " 			ASP_Common.dbo.TB7001 A "

sDef = sDef & "				Left Outer Join ASP_Common.dbo.TB7005 B"
sDef = sDef & "			On 	A.Com_Code = B.Com_Code "
sDef = sDef & "			And B.ComTax_Gubun = '"& Jumin_Tax_Type &"'"

sDef = sDef & " Where "
sDef = sDef & "				A.Com_Code = '" & Com_Code & "'"

Set Rs = Dbcon.Execute(sDef)

	Com_Name = Rs("Com_Name")
	Boss_Name = Rs("Boss_Name")
	Regi_No = Rs("Regi_No")
	Com_Addr = Rs("Com_Addr")
	Com_Tel = Rs("Com_Tel")
	Boss_Print = "신고인(사용자·대표자)  :   " & Boss_name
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
			Tax_Office = Rs(0) & " 귀하"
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
			Tax_Office = Rs(0) & " 귀하"
		Else
			Tax_Office = ""
		End If
	
		Set Rs = Nothing

	End If

End IF

'***************************************************메인쿼리*****************************************************************

	sDef = ""
	sDef = sDef & " Select A.Base_Yymm AS Jiguk_Yymm"
	sDef = sDef & "			,A.Jiguk_Date"
	sDef = sDef & "			,A.Print_Date"
	sDef = sDef & "			,ISNULL(A.A01_Mem,0)		AS A01_Mem	"
	sDef = sDef & "			,ISNULL(A.A01_Dedu1,0)		AS A01_Dedu1  "
	sDef = sDef & "			,ISNULL(A.A01_Dedu2,0)		AS A01_Dedu2	"
	sDef = sDef & "			,ISNULL(A.A01_Note,'')		AS A01_Note	"
	sDef = sDef & "			,ISNULL(A.A02_Mem,0)		AS A02_Mem	"
	sDef = sDef & "			,ISNULL(A.A02_Dedu1,0)		AS A02_Dedu1	"
	sDef = sDef & "			,ISNULL(A.A02_Dedu2,0)		AS A02_Dedu2  "
	sDef = sDef & "			,ISNULL(A.A02_Note,'')		AS A02_Note	"
	sDef = sDef & "			,ISNULL(A.A03_Mem,0)		AS A03_Mem	"
	sDef = sDef & "			,ISNULL(A.A03_Dedu1,0)		AS A03_Dedu1	"
	sDef = sDef & "			,ISNULL(A.A03_Dedu2,0)		AS A03_Dedu2	"
	sDef = sDef & "			,ISNULL(A.A03_Note,0)		AS A03_Note   "
	sDef = sDef & "			,ISNULL(A.A04_Mem,0)		AS A04_Mem	"
	sDef = sDef & "			,ISNULL(A.A04_Dedu1,0)		AS A04_Dedu1	"
	sDef = sDef & "			,ISNULL(A.A04_Dedu2,0)		AS A04_Dedu2	"
	sDef = sDef & "			,ISNULL(A.A04_Note,'')		AS A04_Note	"
	sDef = sDef & "			,ISNULL(A.A05_Mem,0)		AS A05_Mem    "
	sDef = sDef & "			,ISNULL(A.A05_Dedu1,0)		AS A05_Dedu1	"
	sDef = sDef & "			,ISNULL(A.A05_Dedu2,0)		AS A05_Dedu2	"
	sDef = sDef & "			,ISNULL(A.A05_Note,'')		AS A05_Note	"
	sDef = sDef & "			,ISNULL(A.A06_Mem,0)		AS A06_Mem	"
	sDef = sDef & "			,ISNULL(A.A06_Dedu1,0)		AS A06_Dedu1  "
	sDef = sDef & "			,ISNULL(A.A06_Dedu2,0)		AS A06_Dedu2	"
	sDef = sDef & "			,ISNULL(A.A06_Note,'')		AS A06_Note	"
	sDef = sDef & "			,ISNULL(A.A07_Mem,0)		AS A07_Mem	"
	sDef = sDef & "			,ISNULL(A.A07_Dedu1,0)		AS A07_Dedu1	"
	sDef = sDef & "			,ISNULL(A.A07_Dedu2,0)		AS A07_Dedu2  "
	sDef = sDef & "			,ISNULL(A.A07_Note,'')		AS A07_Note	"
	sDef = sDef & "			,ISNULL(A.A08_Mem,0)		AS A08_Mem	"
	sDef = sDef & "			,ISNULL(A.A08_Dedu1,0)		AS A08_Dedu1	"
	sDef = sDef & "			,ISNULL(A.A08_Dedu2,0)		AS A08_Dedu2	"
	sDef = sDef & "			,ISNULL(A.A08_Note,0)		AS A08_Note   "
	sDef = sDef & "			,ISNULL(A.A09_Mem,0)		AS A09_Mem	"
	sDef = sDef & "			,ISNULL(A.A09_Dedu1,0)		AS A09_Dedu1	"
	sDef = sDef & "			,ISNULL(A.A09_Dedu2,0)		AS A09_Dedu2	"
	sDef = sDef & "			,ISNULL(A.A09_Note,'')		AS A09_Note	"
	sDef = sDef & "			,ISNULL(A.A10_Mem,0)		AS A10_Mem    "
	sDef = sDef & "			,ISNULL(A.A10_Dedu1,0)		AS A10_Dedu1	"
	sDef = sDef & "			,ISNULL(A.A10_Dedu2,0)		AS A10_Dedu2	"
	sDef = sDef & "			,ISNULL(A.A10_Note,'')		AS A10_Note	"
	sDef = sDef & "			,ISNULL(A.A11_Mem,0)		AS A11_Mem	"
	sDef = sDef & "			,ISNULL(A.A11_Dedu1,0)		AS A11_Dedu1  "
	sDef = sDef & "			,ISNULL(A.A11_Dedu2,0)		AS A11_Dedu2	"
	sDef = sDef & "			,ISNULL(A.A11_Note,'')		AS A11_Note	"
	sDef = sDef & "			,ISNULL(A.A12_Mem,0)		AS A12_Mem	"
	sDef = sDef & "			,ISNULL(A.A12_Dedu1,0)		AS A12_Dedu1	"
	sDef = sDef & "			,ISNULL(A.A12_Dedu2,0)		AS A12_Dedu2	"
	sDef = sDef & "			,ISNULL(A.A12_Note,'')		AS A12_Note	"
	sDef = sDef & "			,ISNULL(A.A13_Mem,0)		AS A13_Mem    "
	sDef = sDef & "			,ISNULL(A.A13_Dedu1,0)		AS A13_Dedu1	"
	sDef = sDef & "			,ISNULL(A.A13_Dedu2,0)		AS A13_Dedu2	"
	sDef = sDef & "			,ISNULL(A.A13_Note,'')		AS A13_Note	"
	sDef = sDef & "			,ISNULL(A.A14_Mem,0)		AS A14_Mem	"
	sDef = sDef & "			,ISNULL(A.A14_Dedu1,0)		AS A14_Dedu1  "
	sDef = sDef & "			,ISNULL(A.A14_Dedu2,0)		AS A14_Dedu2	"
	sDef = sDef & "			,ISNULL(A.A14_Note,'')		AS A14_Note	"
	sDef = sDef & "			,ISNULL(A.Tot_Mem,0)		AS Tot_Mem	"
	sDef = sDef & "			,ISNULL(A.Tot_Dedu1,0)		AS Tot_Dedu1	"
	sDef = sDef & "			,ISNULL(A.Tot_Dedu2,0)		AS Tot_Dedu2  "
	sDef = sDef & " From 	TB2143 A"
	sDef = sDef & " Where 	1=1 "
	sDef = sDef & "		And	A.Com_Code   = '" & Com_Code & "'"
	sDef = sDef & "		And A.Jumin_Tax_Type = '"& Jumin_Tax_Type &"'"
	sDef = sDef & "		And A.Print_Date = '"& Print_Date &"'"
	

'***************************************************메인쿼리끝***************************************************************
Set Rs = Dbcon.Execute(sDef) 

If Not (Rs.EOF and Rs.BOF) Then
	Jiguk_Yymm     = Rs("Jiguk_Yymm")
	Jiguk_Date     = Rs("Jiguk_Date")
	A01_Mem        = Rs("A01_Mem")
	A02_Mem        = Rs("A02_Mem")
	A03_Mem        = Rs("A03_Mem")
	A04_Mem        = Rs("A04_Mem")
	A05_Mem        = Rs("A05_Mem")
	A06_Mem        = Rs("A06_Mem")
	A07_Mem        = Rs("A07_Mem")
	A08_Mem        = Rs("A08_Mem")
	A09_Mem        = Rs("A09_Mem")
	A10_Mem        = Rs("A10_Mem")
	A11_Mem        = Rs("A11_Mem")
	A12_Mem        = Rs("A12_Mem")
	A13_Mem        = Rs("A13_Mem")
	A14_Mem        = Rs("A14_Mem")
	Tot_Mem        = Rs("Tot_Mem")
	A01_Dedu1      = Rs("A01_Dedu1")
	A02_Dedu1      = Rs("A02_Dedu1")
	A03_Dedu1      = Rs("A03_Dedu1")
	A04_Dedu1      = Rs("A04_Dedu1")
	A05_Dedu1      = Rs("A05_Dedu1")
	A06_Dedu1      = Rs("A06_Dedu1")
	A07_Dedu1      = Rs("A07_Dedu1")
	A08_Dedu1      = Rs("A08_Dedu1")
	A09_Dedu1      = Rs("A09_Dedu1")
	A10_Dedu1      = Rs("A10_Dedu1")
	A11_Dedu1      = Rs("A11_Dedu1")
	A12_Dedu1      = Rs("A12_Dedu1")
	A13_Dedu1      = Rs("A13_Dedu1")
	A14_Dedu1      = Rs("A14_Dedu1")
	Tot_Dedu1      = Rs("Tot_Dedu1")
	A01_Dedu2      = Rs("A01_Dedu2")
	A02_Dedu2      = Rs("A02_Dedu2")
	A03_Dedu2      = Rs("A03_Dedu2")
	A04_Dedu2      = Rs("A04_Dedu2")
	A05_Dedu2      = Rs("A05_Dedu2")
	A06_Dedu2      = Rs("A06_Dedu2")
	A07_Dedu2      = Rs("A07_Dedu2")
	A08_Dedu2      = Rs("A08_Dedu2")
	A09_Dedu2      = Rs("A09_Dedu2")
	A10_Dedu2      = Rs("A10_Dedu2")
	A11_Dedu2      = Rs("A11_Dedu2")
	A12_Dedu2      = Rs("A12_Dedu2")
	A13_Dedu2      = Rs("A13_Dedu2")
	A14_Dedu2      = Rs("A14_Dedu2")
	Tot_Dedu2      = Rs("Tot_Dedu2")
	A01_Note       = Rs("A01_Note")
	A02_Note       = Rs("A02_Note")
	A03_Note       = Rs("A03_Note")
	A04_Note       = Rs("A04_Note")
	A05_Note       = Rs("A05_Note")
	A06_Note       = Rs("A06_Note")
	A07_Note       = Rs("A07_Note")
	A08_Note       = Rs("A08_Note")
	A09_Note       = Rs("A09_Note")
	A10_Note       = Rs("A10_Note")
	A11_Note       = Rs("A11_Note")
	A12_Note       = Rs("A12_Note")
	A13_Note       = Rs("A13_Note")
	A14_Note       = Rs("A14_Note")
End If

Set Rs = Nothing

' 출력
'===================================================
Response.Write "<?xml version=""1.0"" encoding=""EUC-KR"" ?>" & vbcrlf
%>
<root>
	<Tax_Data>
	<Com_Name><%="<![CDATA[" & COM_NAME & "]]>"%></Com_Name>
	<Regi_No><%="<![CDATA[" & Regi_No & "]]>"%></Regi_No>
	<Boss_Name><%="<![CDATA[" & Boss_Name & "]]>"%></Boss_Name>		
	<Zip_Code><%="<![CDATA[" & Zip_Code & "]]>"%></Zip_Code>			
	<Com_Addr><%="<![CDATA[" & Com_Addr & "]]>"%></Com_Addr>			
	<Com_Tel><%=Com_Tel%></Com_Tel>
	<Jigub_YYmm><%=Jiguk_Yymm%></Jigub_YYmm>   
	<Jigub_Date><%=Jiguk_Date%></Jigub_Date>
	<Tax_Office><%=Tax_Office%></Tax_Office>
	<Man_01> <%=A01_Mem%></Man_01>       
	<Man_02> <%=A02_Mem%></Man_02>       
	<Man_03> <%=A03_Mem%></Man_03>       
	<Man_04> <%=A04_Mem%></Man_04>       
	<Man_05> <%=A05_Mem%></Man_05>       
	<Man_06> <%=A06_Mem%></Man_06>       
	<Man_07> <%=A07_Mem%></Man_07>       
	<Man_08> <%=A08_Mem%></Man_08>       
	<Man_09> <%=A09_Mem%></Man_09>       
	<Man_10> <%=A10_Mem%></Man_10>       
	<Man_11> <%=A11_Mem%></Man_11>       
	<Tax_Sta_01> <%=A01_Dedu1%></Tax_Sta_01>   
	<Tax_Sta_02> <%=A02_Dedu1%></Tax_Sta_02>   
	<Tax_Sta_03> <%=A03_Dedu1%></Tax_Sta_03>   
	<Tax_Sta_04> <%=A04_Dedu1%></Tax_Sta_04>   
	<Tax_Sta_05> <%=A05_Dedu1%></Tax_Sta_05>   
	<Tax_Sta_06> <%=A06_Dedu1%></Tax_Sta_06>   
	<Tax_Sta_07> <%=A07_Dedu1%></Tax_Sta_07>   
	<Tax_Sta_08> <%=A08_Dedu1%></Tax_Sta_08>   
	<Tax_Sta_09> <%=A09_Dedu1%></Tax_Sta_09>   
	<Tax_Sta_10> <%=A10_Dedu1%></Tax_Sta_10>   
	<Tax_Sta_11> <%=A11_Dedu1%></Tax_Sta_11>   
	<Tax_Jumin_01> <%=A01_Dedu2%></Tax_Jumin_01> 
	<Tax_Jumin_02> <%=A02_Dedu2%></Tax_Jumin_02> 
	<Tax_Jumin_03> <%=A03_Dedu2%></Tax_Jumin_03> 
	<Tax_Jumin_04> <%=A04_Dedu2%></Tax_Jumin_04> 
	<Tax_Jumin_05> <%=A05_Dedu2%></Tax_Jumin_05> 
	<Tax_Jumin_06> <%=A06_Dedu2%></Tax_Jumin_06> 
	<Tax_Jumin_07> <%=A07_Dedu2%></Tax_Jumin_07> 
	<Tax_Jumin_08> <%=A08_Dedu2%></Tax_Jumin_08> 
	<Tax_Jumin_09> <%=A09_Dedu2%></Tax_Jumin_09> 
	<Tax_Jumin_10> <%=A10_Dedu2%></Tax_Jumin_10> 
	<Tax_Jumin_11> <%=A11_Dedu2%></Tax_Jumin_11> 
	<Tax_Note_01> <%=A01_Note%> </Tax_Note_01>   
	<Tax_Note_02> <%=A02_Note%> </Tax_Note_02>   
	<Tax_Note_03> <%=A03_Note%> </Tax_Note_03>   
	<Tax_Note_04> <%=A04_Note%> </Tax_Note_04>   
	<Tax_Note_05> <%=A05_Note%> </Tax_Note_05>   
	<Tax_Note_06> <%=A06_Note%> </Tax_Note_06>   
	<Tax_Note_07> <%=A07_Note%> </Tax_Note_07>   
	<Tax_Note_08> <%=A08_Note%> </Tax_Note_08>   
	<Tax_Note_09> <%=A09_Note%> </Tax_Note_09>   
	<Tax_Note_10> <%=A10_Note%> </Tax_Note_10>   
	<Tax_Note_11> <%=A11_Note%> </Tax_Note_11>   
	<Man_Tot> <%=Tot_Mem%></Man_Tot>      
	<Tax_Sta_Tot> <%=Tot_Dedu1%></Tax_Sta_Tot>  
	<Tax_Jumin_Tot> <%=Tot_Dedu2%></Tax_Jumin_Tot>
	<Print_Date> <%=Print_Date%></Print_Date>   
	<Man_12>	<%=A12_Mem%></Man_12>       
	<Tax_Sta_12> <%=A12_Dedu1%></Tax_Sta_12>   
	<Tax_Jumin_12> <%=A12_Dedu2%></Tax_Jumin_12> 
	<Tax_Note_12> <%=A12_Note%> </Tax_Note_12>   	
	<Man_13>	<%=A13_Mem%></Man_13>       
	<Tax_Sta_13> <%=A13_Dedu1%></Tax_Sta_13>   
	<Tax_Jumin_13> <%=A13_Dedu2%></Tax_Jumin_13> 
	<Tax_Note_13> <%=A13_Note%> </Tax_Note_13>   	
	<Man_14>	<%=A14_Mem%></Man_14>       
	<Tax_Sta_14> <%=A14_Dedu1%></Tax_Sta_14>   
	<Tax_Jumin_14> <%=A14_Dedu2%></Tax_Jumin_14> 
	<Tax_Note_14> <%=A14_Note%> </Tax_Note_14>   	
	</Tax_Data>
</root>
<!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
