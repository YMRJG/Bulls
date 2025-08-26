// 좋아요(1개)
var go_joayo = function (qID) {

                jQuery.ajax({
                    type: "GET",
                    url: "/after/joayo.asp",
                    data: "qID=" + qID,
                    cache: false,
                    success: function (result) {
						var man = eval("(" + result + ")");
						 $("#devJoayoCnt").text(man.joayo); //관심기업 카운트 노출
                            alert("좋아요 반영 되었습니다.");

                    }
                });
}

var go_joayo_recruit = function (qID) {

                jQuery.ajax({
                    type: "GET",
                    url: "/recruit/joayo.asp",
                    data: "recruitID=" + qID,
                    cache: false,
                    success: function (result) {
						var man = eval("(" + result + ")");
						 $("#devJoayoCnt").text(man.joayo); //관심기업 카운트 노출
                            alert("좋아요 반영 되었습니다.");

                    }
                });
}
var go_joayo_company = function (qID) {

                jQuery.ajax({
                    type: "GET",
                    url: "/recruit/joayo_company.asp",
                    data: "companyID=" + qID,
                    cache: false,
                    success: function (result) {
						var man = eval("(" + result + ")");
						 $("#devJoayoCnt").text(man.joayo); //관심기업 카운트 노출
                            alert("좋아요 반영 되었습니다.");

                    }
                });
}
var go_joayo_service = function (qID) {

                jQuery.ajax({
                    type: "GET",
                    url: "/service/joayo.asp",
                    data: "qID=" + qID,
                    cache: false,
                    success: function (result) {
						var man = eval("(" + result + ")");
						 $("#devJoayoCnt").text(man.joayo); //관심기업 카운트 노출
                            alert("좋아요 반영 되었습니다.");

                    }
                });
}
var go_joayo_mascom = function (qID) {

                jQuery.ajax({
                    type: "GET",
                    url: "/company/joayo.asp",
                    data: "qID=" + qID,
                    cache: false,
                    success: function (result) {
						var man = eval("(" + result + ")");
						 $("#devJoayoCnt").text(man.joayo); //관심기업 카운트 노출
                            alert("좋아요 반영 되었습니다.");

                    }
                });
}
// 스크랩(1개)
var go_scrap_recruit = function (qID) {

                jQuery.ajax({
                    type: "GET",
                    url: "/recruit/scrap.asp",
                    data: "qID=" + qID,
                    cache: false,
                    success: function (result) {
						var man = eval("(" + result + ")");
						 $("#devScrapCnt").text(man.scrapcnt); //관심기업 카운트 노출
                            alert("스크랩 되었습니다.");

                    }
                });
}

var go_scrap_company = function (qID) {

                jQuery.ajax({
                    type: "GET",
                    url: "/recruit/company_scrap.asp",
                    data: "qID=" + qID,
                    cache: false,
                    success: function (result) {
						var man = eval("(" + result + ")");
						 $("#devScrapCnt").text(man.scrapcnt); //관심기업 카운트 노출
                            alert("관심기업추가 되었습니다.");

                    }
                });
}
// 좋아요(1개)
var go_good = function (qID,docnum,tbl) {

                jQuery.ajax({
                    type: "GET",
                    url: "/include/good.asp",
                    data: "qID=" + qID+"&docnum=" + docnum+"&tbl="+tbl,
                    cache: false,
                    success: function (result) {
						var man = eval("(" + result + ")");
						 $("#devGoodCnt").text(man.good); //관심기업 카운트 노출
                            alert("좋아요 반영 되었습니다.");

                    }
                });
}
var go_bad = function (qID,docnum,tbl) {

                jQuery.ajax({
                    type: "GET",
                    url: "/include/bad.asp",
                    data: "qID=" + qID+"&docnum=" + docnum+"&tbl="+tbl,
                    cache: false,
                    success: function (result) {
						var man = eval("(" + result + ")");
						 $("#devBadCnt").text(man.bad); //관심기업 카운트 노출
                            alert("싫어요 반영 되었습니다.");

                    }
                });
}
