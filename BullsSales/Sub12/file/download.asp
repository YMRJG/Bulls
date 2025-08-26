<!--#include virtual="/uniqueInc/dbCon.asp"-->
<% 
Session.CodePage = 65001
Response.Charset = "utf-8"
Response.Expires = 0 %>
<html xmlns:o="urn:schemas-microsoft-com:office:office" xmlns:x="urn:schemas-microsoft-com:office:excel" xmlns="http://www.w3.org/TR/REC-html40">
<head>
<meta http-equiv=Content-Type content="text/html; chaRset=utf-8">

<!-- SheetJS -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/xlsx/0.14.3/xlsx.full.min.js"></script>
<!--FileSaver [savaAs 함수 이용] -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/FileSaver.js/1.3.8/FileSaver.min.js"></script>
<script lang="javascript" src="/js/xlsx.bundle.js"></script>
<style>
td {
mso-number-format:"\@";
}
</style>
</head>

<%
'table=request("Table_Name")
'Response.write "aa" & table
'Response.end
'If table="tbltcbaf" then
%>
<!--#include file="tbltcbaf_inc.asp"-->
<%
down_name="sampleeaba_" & session.sessionId
reUrl="/Sub02/aaF60.kmf"
'End If
%>

</html>
<script>
window.onload = () => { excelFileExport() };
function excelFileExport() {
    // step 1. workbook 생성
    let wb = XLSX.utils.book_new();
	
    // step 2. 시트 만들기
    let newWorksheet = excelHandler.getWorksheet();
    

	for (i in newWorksheet) {
		if (typeof(newWorksheet[i]) != "object") continue;
		let cell = XLSX.utils.decode_cell(i);
		newWorksheet[i].s = { // styling for all cells
			font: {
				name: "arial",
				sz:"9",
				bold:true
			}
		};
	
	}
	
	newWorksheet['!cols'].push({ width: 10 },{ width: 10 },{ width: 20 },{ width: 10 },{ width: 20 },{ width: 10 },{ width: 15 },{ width: 20 })
	newWorksheet['!rows'].push({htp:5})

	
	//newWorksheet['!cols'] = [{ width: 30 }, { width: 20 }, { width: 20 }]
    // step 3. workbook에 새로만든 워크시트에 이름을 주고 붙인다.
    XLSX.utils.book_append_sheet(wb, newWorksheet, excelHandler.getSheetName());

    // step 4. 엑셀 파일 만들기
    let wbout = XLSX.write(wb, {bookType:'xlsx',  type: 'binary'});

    // step 5. 엑셀 파일 내보내기
    saveAs(new Blob([s2ab(wbout)],{type:"application/octet-stream"}), excelHandler.getExcelFileName());
	document.location = "<%=reUrl%>";
}

const excelHandler = {
    getExcelFileName : function(){
        return '<%=down_name%>.xlsx';
    },
    getSheetName : function(){
        return 'Sheet1';
    },
    getExcelData : function(){
        return document.getElementById('testTbl');
    },
    getWorksheet : function(){
        return XLSX.utils.table_to_sheet(this.getExcelData());
    }
}

function s2ab(s) {
    let buf = new ArrayBuffer(s.length); //convert s to arrayBuffer
    let view = new Uint8Array(buf);  //create uint8array as viewer
    for (let i=0; i<s.length; i++) view[i] = s.charCodeAt(i) & 0xFF; //convert to octet
    return buf;
}

</script>