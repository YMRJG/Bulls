kendo.ui.FilterMenu.prototype.options.messages = $.extend(kendo.ui.FilterMenu.prototype.options.messages, {
    and: "그리고",
    clear: "초기화",
    filter: "검색",
    info: "검색조건을 선택하거나 입력하세요",
    isFalse: "N",
    isTrue: "Y",
    or: "또는",
    selectValue: "- 선택하세요 -"
});

kendo.ui.FilterMenu.prototype.options.operators = $.extend(kendo.ui.FilterMenu.prototype.options.operators, {

      string: {
          eq: "Is equal to",
          neq: "Is not equal to",
          startswith: "Starts with",
          contains: "Contains",
          doesnotcontain: "Does not contain",
          endswith: "Ends with"
      },
      number: {
          eq: "Is equal to",
          neq: "Is not equal to",
          gte: "Is greater than or equal to",
          gt: "Is greater than",
          lte: "Is less than or equal to",
          lt: "Is less than"
      },
      date: {
          eq: "Is equal to",
          neq: "Is not equal to",
          gte: "Is after or equal to",
          gt: "Is after",
          lte: "Is before or equal to",
          lt: "Is before"
      },
      enums: {
          eq: "Is equal to",
          neq: "Is not equal to"
      }
});

kendo.ui.Pager.prototype.options.messages = $.extend(kendo.ui.Pager.prototype.options.messages, {

      display: "총 {2}개 No.{0} ~ {1}",
      empty: "표시할 결과가 없습니다. ",
      page: "페이지",
      of: "of {0}",
      itemsPerPage: "",
      first: "처음 페이지로 가기",
      previous: "이전페이지로 가기",
      next: "다음 페이지로 가기",
      last: "마지막 페이지로 가기",
      refresh: "새로고침"
  });