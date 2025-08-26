<script language=javascript runat=server>

	function createPage(OBJName)
	{
		eval(OBJName + ' = new _pageCreator()');
	}


	function _pageCreator()
	{
		// property
		this.listSize = 0;
		this.pageListSize = 0;
		this.articleCount = 0;
		this.pageCount = 0;
		this.currArticle = 0;
	
		this.currPage = 0;
		this.currPageList = 0;
		this.startArticle = 0;
		this.endArticle = 0;
		this.startPage = 0;
		this.endPage = 0;
		
		// method
		this.init = init;
		this.setArticleCount = setArticleCount;
		this.go = go;
		this.prev = prev;
		this.next = next;
		this.baseArticle = baseArticle;
	}


	function init(listSize, pageListSize, articleCount)
	{
		this.listSize = listSize;
		this.pageListSize = pageListSize;
		this.articleCount = articleCount;

		return this.setArticleCount(articleCount);
	}

	
	function setArticleCount(articleCount)
	{
		this.articleCount = articleCount;
		if (!this.articleCount || this.articleCount < 1)
			return false;
		return true;
	}


	function go(article)
	{
		if (isNaN(article)) article = 0;
		this.currArticle = article;

		if (!this.currArticle || this.currArticle < 1)
			this.currArticle = 1;

		t = this.currArticle / this.listSize;
		this.currPage = CutDot(t.toString());
		if ((this.currArticle % this.listSize) > 0) this.currPage++;

		t = this.currPage / this.pageListSize;
		this.currPageList = CutDot(t.toString());
		if ((this.currPage % this.pageListSize) > 0) this.currPageList++;

		this.startArticle = ((this.currPage - 1) * this.listSize) + 1;
		this.endArticle = this.startArticle + (this.listSize - 1);
		if (this.articleCount < this.endArticle) this.endArticle = this.articleCount;

		t = this.articleCount / this.listSize;
		this.pageCount = CutDot(t.toString());
		if (this.articleCount % this.listSize > 0) this.pageCount++;
		if (this.pageCount < 1) this.pageCount = 1;

		this.startPage = ((this.currPageList - 1) * this.pageListSize) + 1;
		this.endPage = this.startPage + (this.pageListSize - 1);
		if (this.pageCount < this.endPage) this.endPage = this.pageCount;
	}


	function prev()
	{
		this.prevArticle = ((this.startPage - 2) * this.listSize) + 1;
		if (this.currPage > this.pageListSize) {
			return this.prevArticle;
		}
		return false;
	}


	function next()
	{
		this.nextArticle = (this.endPage * this.listSize) + 1;
		if (this.nextArticle > this.articleCount) {
			return false;
		}
		return this.nextArticle;
	}


	function baseArticle(article)
	{
		return ((article - 1) * this.listSize) + 1;
	}

</script>
<script language=vbscript runat=server>
	Function CutDot(s)
		Dim tempString
		tempString = Split(s, ".")
		CutDot = tempString(0)
	End Function
</script>