using { Donation_Management_App as my } from '../db/schema.cds';

@path: '/service/donation_Management_App'
@requires: 'authenticated-user'
service donation_Management_AppSrv {
  @odata.draft.enabled
  entity Donors as projection on my.Donors;
  
  @odata.draft.enabled
  entity Donations as projection on my.Donations;
}