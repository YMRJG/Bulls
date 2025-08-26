<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%
'XML 객체 생성
Set Doc = Server.CreateObject("MSXML2.DomDocument")

Base_Yymm = Request("Base_Yymm")

sDef = ""
sDef = sDef & "	Select								"
sDef = sDef & "			 A.Com_Name                 "
sDef = sDef & "			,A.Regi_No                  "
sDef = sDef & "			,A.Boss_Name                "
sDef = sDef & "			,A.Upte                     "
sDef = sDef & "			,A.JongMok                  "
sDef = sDef & "			,A.Address                  "
sDef = sDef & "			,B.My_Com_Name              "
sDef = sDef & "			,B.My_Boss_Name             "
sDef = sDef & "			,B.My_Regi_Num              "
sDef = sDef & "			,B.My_Addr                  "
sDef = sDef & "			,B.My_Upte                  "
sDef = sDef & "			,B.My_JongMok				"
sDef = sDef & "	From "
sDef = sDef & "			ASP_Common.dbo.TB7001 A "
sDef = sDef & "			Left Outer Join InsaGate.dbo.My_InfoData B"
sDef = sDef & "		On	B.My_Com_Code = 'A002' "
sDef = sDef & "	Where "
sDef = sDef & "			A.Com_Code = '"& Com_Code &"'"

Set Rs = Dbcon.Execute(sDef)

If Not (Rs.EOF and Rs.BOF) Then
	Com_Name = Rs("Com_Name")
	Regi_No  = Rs("Regi_No")
	Boss_Name = Rs("Boss_Name")
	Upte = Rs("Upte")
	JongMok = Rs("JongMok")
	Address = Rs("Address")
	My_Com_Name = Rs("My_Com_Name")
	My_Boss_Name = Rs("My_Boss_Name")
	My_Regi_Num = Rs("My_Regi_Num")
	My_Addr = Rs("My_Addr")
	My_Upte = Rs("My_Upte")
	My_Jong_Mok = Rs("My_JongMok")
End If

Set Rs = Nothing

sDef = ""
sDef = sDef & "	Select								"
sDef = sDef & "			 A.Print_Date               "
sDef = sDef & "			,11-Len(A.Price) as Blank_Cnt"
sDef = sDef & "			,A.Price                    "
sDef = sDef & "			,A.Vat                      "
sDef = sDef & "			,A.Total                    "
sDef = sDef & "			,A.Date1                    "
sDef = sDef & "			,A.Product1                 "
sDef = sDef & "			,A.Amount1                  "
sDef = sDef & "			,A.Unit_Price1              "
sDef = sDef & "			,A.Price1                   "
sDef = sDef & "			,A.Vat1                     "
sDef = sDef & "			,A.Date2                    "
sDef = sDef & "			,A.Product2                 "
sDef = sDef & "			,A.Amount2                  "
sDef = sDef & "			,A.Unit_Price2              "
sDef = sDef & "			,A.Price2                   "
sDef = sDef & "			,A.Vat2                     "
sDef = sDef & "			,A.Date3                    "
sDef = sDef & "			,A.Product3                 "
sDef = sDef & "			,A.Amount3                  "
sDef = sDef & "			,A.Unit_Price3              "
sDef = sDef & "			,A.Price3                   "
sDef = sDef & "			,A.Vat3                     "
sDef = sDef & "			,A.Date4                    "
sDef = sDef & "			,A.Product4                 "
sDef = sDef & "			,A.Amount4                  "
sDef = sDef & "			,A.Unit_Price4              "
sDef = sDef & "			,A.Price4                   "
sDef = sDef & "			,A.Vat4	                    "
sDef = sDef & "			,Case When A.Print_Type = 'A001' Then '영수' Else '청구' End as Print_Type"
sDef = sDef & "	From                                "
sDef = sDef & "			ASP_Common.dbo.TB7520 A                    "
sDef = sDef & "	Where                               "
sDef = sDef & "			A.Com_Code = '"& Com_Code &"'"
sDef = sDef & "		and	A.Base_Yymm = '"& Base_Yymm &"'"

Set Rs = Dbcon.Execute(sDef)

'*****************************************************************메인쿼리 시작 ***************************************************************
Rs.Save Doc, 1 'adPersistXML
'===================================================
' 응답 속성 설정
'===================================================
Response.ContentType = "text/xml"

'===================================================
' 출력
'===================================================
Response.Write "<?xml version=""1.0"" encoding=""EUC-KR"" ?>" & vbcrlf


If Not (Rs.EOF and Rs.BOF) Then
	Print_Date  = Rs("Print_Date")
	Blank_Cnt   = Rs("Blank_Cnt")  																							
	Price       = Rs("Price")      																							
	Vat         = Rs("Vat")        																							
	Total       = Rs("Total")      																							
	Date1       = Replace(Rs("Date1"),"/","")      																							
	Product1    = Rs("Product1")   																							
	Amount1     = Rs("Amount1")    																							
	Unit_Price1 = Rs("Unit_Price1")																							
	Price1      = Rs("Price1")     																							
	Vat1        = Rs("Vat1")       																							
	Date2       = Replace(Rs("Date2"),"/","")      																							
	Product2    = Rs("Product2")   																							
	Amount2     = Rs("Amount2")    																							
	Unit_Price2 = Rs("Unit_Price2")																							
	Price2      = Rs("Price2")     																							
	Vat2        = Rs("Vat2")       																							
	Date3       = Replace(Rs("Date3"),"/","")      																							
	Product3    = Rs("Product3")   																							
	Amount3     = Rs("Amount3")    																							
	Unit_Price3 = Rs("Unit_Price3")																							
	Price3      = Rs("Price3")     																							
	Vat3        = Rs("Vat3")       																							
	Date4       = Replace(Rs("Date4"),"/","")      																							
	Product4    = Rs("Product4")   																							
	Amount4     = Rs("Amount4")    																							
	Unit_Price4 = Rs("Unit_Price4")																							
	Price4      = Rs("Price4")     																							
	Vat4	    = Rs("Vat4")
	Print_Type = Rs("Print_Type")	   																						
End If

Set Rs = Nothing

%>
<root>
<Taxpaper>
<provider>
  	<Regi_No><%=My_Regi_Num%></Regi_No> 
  	<Com_Name><%=My_Com_Name%></Com_Name> 
  	<Boss_Name><%=My_Boss_Name%></Boss_Name> 
  	<Address><%=My_Addr%></Address> 
  	<Upte><%=My_Upte%></Upte> 
  	<Jongmok><%=My_Jong_Mok%></Jongmok>
  	</provider>
<getsupply>
  	<Get_Regi_No><%=Regi_No%></Get_Regi_No>
  	<Get_Com_Name><%=Com_Name%></Get_Com_Name>
  	<Get_Boss_Name><%=Boss_Name%></Get_Boss_Name>
  	<Get_Address><%=Address%></Get_Address>
  	<Get_Upte><%=Upte%></Get_Upte><Get_Jongmok><%=JongMok%></Get_Jongmok> 
</getsupply>
<Print_Date><%=Print_Date%></Print_Date> 
<Blank_Cnt><%=Blank_Cnt%></Blank_Cnt> 
<Price><%=Price%></Price> 
<Vat><%=Vat%></Vat> 
<Item1>
  	<Base_Date1><%=Date1%></Base_Date1> 
  	<Product1><%=Product1%></Product1> 
  	<Amount1><%=Amount1%></Amount1> 
  	<Unit_Price1><%=Unit_Price1%></Unit_Price1> 
  	<Price1><%=Price1%></Price1> 
  	<Vat1><%=Vat1%></Vat1> 
</Item1>
<Item2>
  	<Base_Date2><%=Date2%></Base_Date2> 
  	<Product2><%=Product2%></Product2> 
  	<Amount2><%=Amount2%></Amount2> 
  	<Unit_Price2><%=Unit_Price2%></Unit_Price2> 
  	<Price2><%=Price2%></Price2> 
  	<Vat2><%=Vat2%></Vat2> 
</Item2>
<Item3>
  	<Base_Date3><%=Date3%></Base_Date3> 
  	<Product3><%=Product3%></Product3> 
  	<Amount3><%=Amount3%></Amount3> 
  	<Unit_Price3><%=Unit_Price3%></Unit_Price3> 
  	<Price3><%=Price3%></Price3> 
  	<Vat3><%=Vat3%></Vat3> 
</Item3>
<Item4>
  	<Base_Date4><%=Date4%></Base_Date4> 
  	<Product4><%=Product4%></Product4> 
  	<Amount4><%=Amount4%></Amount4> 
  	<Unit_Price4><%=Unit_Price4%></Unit_Price4> 
  	<Price4><%=Price4%></Price4> 
  	<Vat4><%=Vat4%></Vat4> 
</Item4>
<Total_Amt><%=Total%></Total_Amt> 
<Print_Type><%=Print_Type%></Print_Type> 
</Taxpaper>
</root>
<%
Set Doc = Nothing
%><!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
