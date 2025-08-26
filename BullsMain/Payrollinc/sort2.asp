<%
pwstr=""
   qcontent = Replace(qcontent,vbCrLf, "<br>")
   'end if
   qcontent = Replace(qcontent,"<P>", "")
   qcontent = Replace(qcontent,"</P>", "<br>")

pwstr = pwstr&"<style>body {margin:0;padding:0;}</style><html><head><title>이메일인증</title><meta http-equiv=Content-Type content=text/html; charset=euc-kr></head><body><table id=Table_01 width=650 height=200 border=0 cellpadding=0 cellspacing=0><tr><td height=10>온라인 문의가 있습니다!!<br></td></tr><tr><td height=10><b>상품종류</b> : "&qGood&"</td></tr><tr><td height=10><b>회사명</b> : "&qCompany&"</td></tr><tr><td height=10><b>담당지명</b> : "&qDamdang&"</td></tr><tr><td height=10><b>이메일</b> : "&qemail&"</td></tr><tr><td height=10><b>전화번호</b> : "&qPhone&"</td></tr><tr><td height=10><b>내용</b> : <br>"&qcontent&"</td></tr></table></body></html>"
%>