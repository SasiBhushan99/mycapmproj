sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"sap/com/auth/authorapp/test/integration/pages/AuthorsList",
	"sap/com/auth/authorapp/test/integration/pages/AuthorsObjectPage",
	"sap/com/auth/authorapp/test/integration/pages/BooksObjectPage"
], function (JourneyRunner, AuthorsList, AuthorsObjectPage, BooksObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('sap/com/auth/authorapp') + '/test/flpSandbox.html#sapcomauthauthorapp-tile',
        pages: {
			onTheAuthorsList: AuthorsList,
			onTheAuthorsObjectPage: AuthorsObjectPage,
			onTheBooksObjectPage: BooksObjectPage
        },
        async: true
    });

    return runner;
});

