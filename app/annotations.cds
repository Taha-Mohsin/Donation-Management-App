using { donation_Management_AppSrv } from '../srv/service.cds';

// =====================
// Donors annotations
// =====================

annotate donation_Management_AppSrv.Donors with @UI.HeaderInfo: {
  TypeName       : 'Donor',
  TypeNamePlural : 'Donors',
  Title          : { Value: donorID }
};

annotate donation_Management_AppSrv.Donors with {
  ID @UI.Hidden @Common.Text: { $value: donorID, ![@UI.TextArrangement]: #TextOnly }
};

annotate donation_Management_AppSrv.Donors with @UI.Identification: [
  { Value: donorID }
];

annotate donation_Management_AppSrv.Donors with {
  donorID          @title: 'Donor ID';
  name             @title: 'Name';
  email            @title: 'Email';
  phone            @title: 'Phone';
  status           @title: 'Status';
  donorType        @title: 'Donor Type';
  isRecurringDonor @title: 'Is Recurring Donor';
  isHNI            @title: 'Is HNI';
};

annotate donation_Management_AppSrv.Donors with @UI.LineItem: [
  { $Type: 'UI.DataField', Value: donorID },
  { $Type: 'UI.DataField', Value: name },
  { $Type: 'UI.DataField', Value: email },
  { $Type: 'UI.DataField', Value: phone },
  { $Type: 'UI.DataField', Value: status },
  { $Type: 'UI.DataField', Value: donorType },
  { $Type: 'UI.DataField', Value: isRecurringDonor },
  { $Type: 'UI.DataField', Value: isHNI }
];

annotate donation_Management_AppSrv.Donors with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType',
  Data : [
    { $Type: 'UI.DataField', Value: donorID },
    { $Type: 'UI.DataField', Value: name },
    { $Type: 'UI.DataField', Value: email },
    { $Type: 'UI.DataField', Value: phone },
    { $Type: 'UI.DataField', Value: status },
    { $Type: 'UI.DataField', Value: donorType },
    { $Type: 'UI.DataField', Value: isRecurringDonor },
    { $Type: 'UI.DataField', Value: isHNI }
  ]
};

annotate donation_Management_AppSrv.Donors with @UI.Facets: [
  {
    $Type  : 'UI.ReferenceFacet',
    ID     : 'Main',
    Label  : 'General Information',
    Target : '@UI.FieldGroup#Main'
  }
];

annotate donation_Management_AppSrv.Donors with @UI.SelectionFields: [
  donorID
];
