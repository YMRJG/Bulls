<!--#include virtual="/COMMON/DBConnect.asp"-->
<!--#include virtual="/COMMON/BoraScript.asp"-->
<!--#include file="FD11_Img_Handl.asp"-->
<%
Dim com_code, emp_no,base_year,sql
com_code = request("com_code")
emp_no=request("emp_no")
base_year=request("base_year")
'idx=request("idx")

sql= "delete from TB6803 where com_code='"&com_code&"' and base_year='"&base_year&"' and emp_no='"&emp_no&"' "
'Response.WRITE "**" & SQL
'Response.END

DBcon.execute sql

'sql= "delete from TB6028 where com_code='"&com_code&"' and base_year='"&base_year&"' and emp_no='"&emp_no&"' and DETAIL_GUBUN = '"&idx&"'"
'DBcon.execute sql

%>
<script language="javascript">
alert("상세정보 삭제 되었습니다.");

window.close();
//location.href="FD14026.asp?com_code=<%=com_code%>&emp_no=<%=emp_no%>&base_year=<%=base_year%>"
</script>
