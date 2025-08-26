<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%
Base_Qurt = Request("Base_Qurt")
Fac_Code = Request("Fac_Code")
Tax_Office = Request("Tax_Office")
Produce_Date = Request("Produce_Date")


'XML 객체 생성
Set Doc = Server.CreateObject("MSXML2.DomDocument")

sDef = ""
sDef = sDef & " Exec Pr_8041_All "
sDef = sDef & "				 '" & Com_Code & "'"
sDef = sDef & "				,'" & Base_Qurt & "'"
sDef = sDef & "				,'" & Fac_Code & "'"
sDef = sDef & "				,'" & Tax_Office & "'"
sDef = sDef & "				,'" & Produce_Date & "'"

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
   If Not (Rs.EOF and Rs.BOF) Then 
	While Not Rs.EOF
%>
	<소득구분 id="<%=Rs("Income_Name")%>" Base_Year="<%=Rs("Base_Year")%>">
		<법인명><%=Rs("Com_Name")%></법인명>
		<법인번호><%=Rs("Bubin_Num")%></법인번호>
		<대표자명><%=Rs("Boss_Name")%></대표자명>
		<사업자등록번호><%=Rs("Regi_No")%></사업자등록번호>
		<사업장주소><%=Rs("Com_Addr")%></사업장주소>
		<관할세무서><%=Rs("Tax_Office_Name")%></관할세무서>
		<담당자명><%=Rs("Charge_Name")%></담당자명>
		<담당자부서><%=Rs("Charge_Dept_Name")%></담당자부서>
		<담당자전화번호><%=Rs("Charge_Tel")%></담당자전화번호>
		<레코드길이><%=Rs("Byte_Length")%></레코드길이>
		<총건수><%=Rs("Total_Count")%></총건수>
		<A레코드><%=Rs("A_Count")%></A레코드>
		<B레코드><%=Rs("B_Count")%></B레코드>
		<C레코드><%=Rs("C_Count")%></C레코드>
		<D레코드><%=Rs("D_Count")%></D레코드>
		<총급여계><%=FormatNumber(Rs("Total_Amt"),0)%></총급여계>
		<비과세계><%=FormatNumber(Rs("Total_TF_Amt"),0)%></비과세계>
		<차감소득세><%=FormatNumber(Rs("Total_Bal_Income"),0)%></차감소득세>
		<제출일자><%=Rs("PRODUCE_DATE")%></제출일자>	
		<귀속년도><%=Rs("Base_year1")%></귀속년도>			
	</소득구분>
<%
	Rs.MoveNext
	wEnd
  Else
%>
	<소득구분 id="" Base_Year="">
		<법인명></법인명>
		<법인번호></법인번호>
		<대표자명></대표자명>
		<사업자등록번호></사업자등록번호>
		<사업장주소></사업장주소>
		<관할세무서></관할세무서>
		<담당자명></담당자명>
		<담당자부서></담당자부서>
		<담당자전화번호></담당자전화번호>
		<레코드길이></레코드길이>
		<총건수></총건수>
		<A레코드></A레코드>
		<B레코드></B레코드>
		<C레코드></C레코드>
		<D레코드></D레코드>
		<총급여계></총급여계>
		<비과세계></비과세계>
		<차감소득세></차감소득세>
		<제출일자></제출일자>
		<귀속년도></귀속년도>		
	</소득구분>
<%
 End If
 
 Set Rs = Nothing
%></root><%
Set Doc = Nothing
%><!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
