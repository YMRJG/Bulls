<%
Dim sn
sn=Request.ServerVariables("script_name")
%>
<ul class="tab_s">
	<li <%If InStr(UCase(sn),"MIDF_0112_NEW") > 0 then%>class="current"<%End if%>><span><a class="tab_s" href="MidF_0112_new.html">소득공제신고서</a></span></li>
	<li <%If InStr(UCase(sn),"MIDF_0122_NEW") > 0 then%>class="current"<%End if%>><span><a class="tab_s" href="MidF_0122_New.html">중도정산결과보기</a></span></li>
	<li <%If InStr(UCase(sn),"MIDF_0113") > 0 then%>class="current"<%End if%>><span><a class="tab_s" href="MidF_0113.html">중도정산대상자</a></span></li>
</ul>
