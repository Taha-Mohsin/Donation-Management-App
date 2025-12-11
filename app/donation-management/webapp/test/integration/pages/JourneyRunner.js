sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"donationmanagement/test/integration/pages/DonationsList",
	"donationmanagement/test/integration/pages/DonationsObjectPage"
], function (JourneyRunner, DonationsList, DonationsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('donationmanagement') + '/test/flpSandbox.html#donationmanagement-tile',
        pages: {
			onTheDonationsList: DonationsList,
			onTheDonationsObjectPage: DonationsObjectPage
        },
        async: true
    });

    return runner;
});

