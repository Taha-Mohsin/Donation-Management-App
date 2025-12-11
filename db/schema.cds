namespace Donation_Management_App;
using { cuid } from '@sap/cds/common';

@assert.unique: { donorID: [donorID] }
entity Donors : cuid {
  donorID: String(36) @mandatory;
  name: String(150);
  email: String(255);
  phone: String(30);
  status: String(20);
  donorType: String(20);
  isRecurringDonor: Boolean;
  isHNI: Boolean;
}

@assert.unique: { donationID: [donationID] }
entity Donations : cuid {
  donationID: String(36) @mandatory;
  city: String(100);
  amount: Decimal(15,2);
  currencyCode: String(3);
  donationDate: Date;
  cause: String(255);
  campaign: String(255);
  donor: Association to Donors;
}