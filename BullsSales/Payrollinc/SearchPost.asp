<!--#include virtual="/PayrollInc/dbcon.asp"-->
<%
 
Dim sKeyword, sZip, sAddr,	sNum,	Rs,		sDef
Dim Dong_Nm, Bldg_No2, Area, FormValue1, FormValue

sKeyword  = Request("sKeyword")
Area = Request("area")
Search_Type = Request("Search_Type")
Zip_Code = Request("Zip_Code")
Address = Request("Address")

Call Search_Check(sKeyword)
%>
<HTML>
		
<HEAD>
<TITLE>우편번호 검색</TITLE>
<style>
	 td {font-size:12px;}
	 .zipcode{font-size:12px;color:#688FAC;font-family:돋움,굴림,바탕;}
	a:active { font-size: 9pt; color:"#000000"; text-decoration: none}
	a:visited { font-size: 9pt; color: "#000000"; text-decoration: none}
	a:hover { font-size: 9pt; color:"red"; text-decoration: underline}
	a:link { font-size: 9pt; color: #000000; text-decoration: none}
</style>
</HEAD>
		
<script language="JavaScript">

	function sendData(pzip, padd) {
		opener.document.getElementById("<%=Zip_Code%>").value = pzip;
		opener.document.getElementById("<%=Address%>").value = padd;
		opener.document.getElementById("<%=Address%>").focus();
		window.close();
		}

	function check(){
		var sKeyword = document.post_form.skeyword.value;

		if (sKeyword.length <= 1){
			alert("읍,면,동,도로명을 정확하게 입력해주세요.");
			document.post_form.skeyword.focus();
			return false;
		}else{
			document.post_form.action.value = "SearchPost.asp";
			document.post_form.submit();
		}
	}
	
    function closewin(){
      	self.close();
    }	
</script>

		
<body BGCOLOR="#FFFFFF" leftmargin="0" topmargin="0" Onload="javascript:post_form.skeyword.focus();">

	<form name="post_form" action="SearchPost.asp" Method="Post"	style="text-align: center">
	<!--검색 결과 출력이후에도 ID 값을 유지할 수 있도록 hidden으로 값을 넣어둠-->
		<input type="hidden" name="Zip_Code" value="<%=Zip_Code%>">	
		<input type="hidden" name="Address" value="<%=Address%>">	
		<table width="100%" height="100%" border="" cellpadding="0" cellspacing="0">
			<tr>
  				<td align="center" style="padding-top:5px;padding-bottom:5px" >
				<!--tr테그 안에 새로운 테이블 삽입 bgcolor="#999999"-->
		<table width="98%" height="99%" border="0" cellspacing="0" cellpadding="0" bgcolor="#999999">
			<tr>
	  			<td height="45" align="left" colspan="3"  valign="top" bgcolor="#FFFFFF" ><img border="0" src="../images/Label_Post_Zip.gif"></td>
			</tr>
			<tr>
				<td height="25" align="center" colspan="3" bgcolor="#EDEFEF" >찾고자 하는 주소의 읍,면,동,도로명(예:도곡로1길)을 입력하세요</td>
			</tr>
			<tr>
				<td height="25" align="center" colspan="3" bgcolor="#EDEFEF">
					<input type="radio" name="Search_Type" value="Road" <% If Search_Type = "Road" Or Search_Type = "" Then Response.write "checked" End If%> >도로명 검색 &nbsp;
					<input type="radio" name="Search_Type" value="Dong" <% If Search_Type = "Dong" Then Response.write "checked" End If%>>동이름 검색 
				<td>
			</tr>
			<tr>
				<td align="right" height="30" width="30%" bgcolor="#EDEFEF">
					<select name="area">
						<option value="서울특별시" <%If Area = "서울특별시" then%>selected<%End if%>>서울</option>
						<option value="경기도" <%If Area = "경기도" then%>selected<%End if%>>경기</option>
						<option value="강원도" <%If Area = "강원도" then%>selected<%End if%>>강원</option>
						<option value="충청북도" <%If Area = "충청북도" then%>selected<%End if%>>충북</option>
						<option value="충청남도" <%If Area = "충청남도" then%>selected<%End if%>>충남</option>
						<option value="경상북도" <%If Area = "경상북도" then%>selected<%End if%>>경북</option>
						<option value="경상남도" <%If Area = "경상남도" then%>selected<%End if%>>경남</option>
						<option value="전라북도" <%If Area = "전라북도" then%>selected<%End if%>>전북</option>
						<option value="전라남도" <%If Area = "전라남도" then%>selected<%End if%>>전남</option>
						<option value="대전광역시" <%If Area = "대전광역시" then%>selected<%End if%>>대전</option>
						<option value="부산광역시" <%If Area = "부산광역시" then%>selected<%End if%>>부산</option>
						<option value="대구광역시" <%If Area = "대구광역시" then%>selected<%End if%>>대구</option>
						<option value="인천광역시" <%If Area = "인천광역시" then%>selected<%End if%>>인천</option>
						<option value="울산광역시" <%If Area = "울산광역시" then%>selected<%End if%>>울산</option>
						<option value="광주광역시" <%If Area = "광주광역시" then%>selected<%End if%>>광주</option>
						<option value="제주특별자치도" <%If Area = "제주특별자치도" then%>selected<%End if%>>제주</option>
						<option value="세종특별자치시" <%If Area = "세종특별자치시" then%>selected<%End if%>>세종</option>
					 </select>
				 </td>
				 <td height="30" width="35%" align="center" bgcolor="#EDEFEF"><input type=text size=17 maxlength=100 style = "border:1px solid #CCCCCC;font-size:12px;" name="skeyword" value="<%=sKeyword%>">&nbsp;&nbsp; </td>
				 <td height="30" width="35%" bgcolor="#EDEFEF"><img border="0" src="../images/Btn_Search2_Zip.gif" onclick="javascript:check();" style="cursor:hand;"></td>
			</tr>
			<tr>
				<td width="100%" height="30" colspan="3"  align="center" valign="middle" bgcolor="#EDEFEF">&nbsp;검색결과가 많을 시 CTRL+F 를 이용하여 상세주소 검색 해주세요.</td>
			</tr>
			<tr>
				<td colspan="3" valign="top" align="center" style="padding:5px;" bgcolor="#FFFFFF">
<%
	If Not(sKeyword = "") Then
%>
		<table border="0" width="396" style="border-collapse:collapse;" height="92" >
			<tr>
				<td width="81" align="center" style="border-top:1px solid #CCCCCC;border-bottom:1px solid #CCCCCC;border-left:1px solid #CCCCCC;" bgcolor = "#EDEFEF" height="24">우편번호</td>
				<td width="309" align="center"  style="border-top:1px solid #CCCCCC;border-bottom:1px solid #CCCCCC;border-right:1px solid #CCCCCC;" bgcolor = "#EDEFEF" height="24">주소</td>
			</tr>
			<tr> 
				<td align="center" colspan="2" style="border-left:1px solid #CCCCCC;border-right:1px solid #CCCCCC;" height="1" width="392"></td>
			</tr>				 
<%	
			
		sDef = ""
		sDef = sDef & " Select "
		sDef = sDef & "	Zipcode, Sido, Gungu, Doro_Nm, Gungu_Bldgnm, Bldg_No1, Bldg_No2, Law_Dong_Nm, Ri  "
		sDef = sDef & " From "
		sDef = sDef & "			Common.dbo.RoadZipCode_Temp "
		sDef = sDef & " Where "
		sDef = sDef & "			Sido =  '"&Area&"'"
	If Search_Type = "Road" Then
		sDef = sDef & "			And (Eupmyun Like '"&sKeyword&"%'"
		sDef = sDef & "			Or Doro_Nm Like '"&sKeyword&"%')"
	ElseIf Search_Type = "Dong" Then 
		sDef = sDef & "			And Law_Dong_Nm Like '"&sKeyword&"%' "
	End If
		sDef = sDef & " Order By "
		sDef = sDef & "			Sido,Gungu,Doro_Nm Asc"		

		Set Rs = dbCon.Execute(sDef)	

	If Rs.EOF And Rs.BOF Then
%>
			<tr> 
				<td align="center" colspan="2" style="border-left:1px solid #CCCCCC;border-right:1px solid #CCCCCC;" height="30" width="392">검색결과가 존재하지 않습니다. 다시 검색해주시기 바랍니다.</td>
			</tr>
<%
	Else
		While Not Rs.EOF
			If Rs("Bldg_No2")<>"0" Then
				Bldg_No2 = "-" & Trim(Rs("Bldg_No2"))
			Else
				Bldg_No2 = ""
			End If

			If Rs("Law_Dong_Nm") = "" Then
				Dong_Nm = Trim(Rs("Ri"))
			Else
				Dong_Nm = Trim(Rs("Law_Dong_Nm"))
			End If

			sZip = Left(Rs("Zipcode"),3) &"-"& Right(Rs("Zipcode"),3) 
			sAddr = Trim(Rs("Sido")) &" " & Trim(Rs("Gungu")) & " " & Trim(Rs("Doro_Nm")) & " " & Trim(Rs("Gungu_Bldgnm")) & " " & Trim(Rs("Bldg_No1")) & Bldg_No2 & "(" & Dong_Nm & ")"

			If Not (Trim(sZip) = "" and sAddr = "") Then		  		
%>
			<tr> 
				<td align="center" class="zipcode" style="border-left:1px solid #CCCCCC;" width="81" height="19"><b><%=sZip%></b></td>
				<td width="309" height="19" style="border-right:1px solid #CCCCCC;"><a href = "javascript:sendData('<%=sZip%>','<%=sAddr%>');"><%=sAddr%></a>　</td>
			</tr>
<% 	
			End If
			Rs.MoveNext 
	  	wEnd  
	  	   		
	End If
%>
			<tr> 
			  <td align="center" colspan="2" style="border-left:1px solid #CCCCCC;border-bottom:1px solid #CCCCCC;border-right:1px solid #CCCCCC;" height="" width="392"></td>
			</tr>
		  </table>
<%
	Else
End IF
	Set Rs = Nothing
%>
		</td>
	  </tr>
	  <tr>
	  	<td colspan="3" align="center" bgcolor="#FFFFFF" height="10"><img src="../images/Btn_Close_Zip.gif" style="cursor:hand;" onclick="javascript:closewin();"></td>
	  </tr>
	</table>
   </td>
 </tr>
</table>
</form>
</BODY>
</HTML>
<%
'Dbcon.Close
'Set Dbcon = Nothing
%>
