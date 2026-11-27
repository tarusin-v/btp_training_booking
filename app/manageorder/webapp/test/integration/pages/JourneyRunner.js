sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"vitalii/manageorder/test/integration/pages/POSetList.gen",
	"vitalii/manageorder/test/integration/pages/POSetObjectPage.gen",
	"vitalii/manageorder/test/integration/pages/POItemSetObjectPage.gen"
], function (JourneyRunner, POSetListGenerated, POSetObjectPageGenerated, POItemSetObjectPageGenerated) {
    'use strict';

    const runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('vitalii/manageorder') + '/test/flp.html#app-preview',
        pages: {
			onThePOSetListGenerated: POSetListGenerated,
			onThePOSetObjectPageGenerated: POSetObjectPageGenerated,
			onThePOItemSetObjectPageGenerated: POItemSetObjectPageGenerated
        },
        async: true
    });

    return runner;
});

