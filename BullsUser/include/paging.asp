				<!-- paging -->
				<div class="paging_box">
					<div class="paging">

<%
 '   dim pageList, nextArticle, prevArticle
	pageList = ""

	'이전페이지 설정
	prevArticle = page.prev()
	'Response.write "**" & prevArticle
	If prevArticle Then
		pageList = pageList & "<a href=#><</a>&#160;"
	else

		pageList = pageList & "<a href=" & Request.servervariables("script_name") & "?article=" & page.currPage-10 & "&ForumID=" & intForumID & "&qnaCatID=" & intqnaCatID & "><</a>&#160;"
	End If

	For i = page.startPage To page.endPage
		If i = page.currPage Then
			pageList = pageList & "<strong> " & i & " </strong>&#160;"
		Else
			pageList = pageList & "<a href=" & Request.servervariables("script_name") & "?article=" & page.baseArticle(i) & "&ForumID=" & intForumID & "&qnaCatID=" & intqnaCatID & " class=style01> " & i & " </a>&#160;"
		End If
	Next

	'다음페이지 설정
	nextArticle = page.next()
	'Response.write "**" & nextArticle
	If nextArticle Then
		pageList = pageList & "<a href=#><</a>&#160;"
	else
		pageList = pageList & "<a href=" & Request.servervariables("script_name") & "?article=" & page.currPage+10 & "&ForumID=" & intForumID & "&qnaCatID=" & intqnaCatID & ">></a>&#160;"
	End If
%>
						<!--<a href="#" onclick="fn_linkPage(2); return false;"><<</a>&#160;<a href="#" onclick="fn_linkPage(2); return false;"><</a>&#160;<strong>1</strong>&#160;<a href="#" onclick="fn_linkPage(2); return false;">2</a>&#160;<a href="#" onclick="fn_linkPage(3); return false;">3</a>&#160;<a href="#" onclick="fn_linkPage(2); return false;">></a>&#160;<a href="#" onclick="fn_linkPage(2); return false;">>></a>&#160;-->
<%=pagelist%>
					</div>
				</div>	
				<!--//paging -->