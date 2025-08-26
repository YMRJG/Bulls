<!--#include virtual="/COMMON/DBConnect.asp"-->
<!--#include virtual="/COMMON/BoraScript.asp"-->
<!--#include file="FD11_Img_Handl.asp"-->
<%
Dim com_code, emp_no,base_year,sql
com_code = request("com_code")
emp_no=request("emp_no")
base_year=request("base_year")

sql= "delete from TB6803 where com_code='"&com_code&"' and base_year='"&base_year&"' and emp_no='"&emp_no&"'"
DBcon.execute sql

sql= "delete from TB6028 where com_code='"&com_code&"' and base_year='"&base_year&"' and emp_no='"&emp_no&"'"
DBcon.execute sql

%>
<script language="javascript">
alert("상세정보 삭제 되었습니다.");


	ur = "FD11026.asp?Base_Year=<%=Base_Year%>&Emp_No=<%=Emp_No%>&Com_Code=<%=Com_Code%>&detail_gubun=";
	window.open(ur,"Human_Add1","width=1160,height=480,top=10,left=120,scrollbars=yes,center=yes,border=thin,help=no,status=yes,toolbar=no");
window.close();
//location.href="FD11026.asp?com_code=<%=com_code%>&emp_no=<%=emp_no%>&base_year=<%=base_year%>"
</script>
