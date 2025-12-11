using donation_Management_AppSrv as service from '../../srv/service';
using from '../annotations';


annotate service.Donations with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'Donation ID',
                Value : donationID,
            },
            {
                // 👇 Donor dropdown – bound to donor_ID (FK)
                $Type : 'UI.DataField',
                Label : 'Donor',
                Value : donor_ID,
            },
            {
                $Type : 'UI.DataField',
                Label : 'City',
                Value : city,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Amount',
                Value : amount,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Currency Code',
                Value : currencyCode,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Donation Date',
                Value : donationDate,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Cause',
                Value : cause,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Campaign',
                Value : campaign,
            },
        ],
    },
    UI.Facets : [
        {
            $Type  : 'UI.ReferenceFacet',
            ID     : 'GeneratedFacet1',
            Label  : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Donor Details',
            ID : 'DonorDetails',
            Target : '@UI.FieldGroup#DonorDetails',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'Donation ID',
            Value : donationID,
        },
        {
            // 👇 Show donor in list too
            $Type : 'UI.DataField',
            Label : 'Donor',
            Value : donor_ID,
        },
        {
            $Type : 'UI.DataField',
            Label : 'City',
            Value : city,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Currency Code',
            Value : currencyCode,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Amount',
            Value : amount,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Donation Date',
            Value : donationDate,
        },
    ],
    UI.FieldGroup #DonorDetails : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : donor.donorID,
            },
            {
                $Type : 'UI.DataField',
                Value : donor.donorType,
            },
            {
                $Type : 'UI.DataField',
                Value : donor.email,
            },
            {
                $Type : 'UI.DataField',
                Value : donor.isHNI,
            },
            {
                $Type : 'UI.DataField',
                Value : donor.isRecurringDonor,
            },
            {
                $Type : 'UI.DataField',
                Value : donor.name,
            },
            {
                $Type : 'UI.DataField',
                Value : donor.phone,
            },
            {
                $Type : 'UI.DataField',
                Value : donor.status,
            },
        ],
    },
    UI.SelectionFields : [
        cause,
        campaign,
        donor_ID,
    ],
);

// ----- Value help + display text for Donor -----
annotate service.Donations with {
    donor_ID @Common.ValueList : {
        Label          : 'Donor',
        CollectionPath : 'Donors',
        Parameters : [
            {
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: donor_ID,    // FK on Donations
                ValueListProperty: 'ID',        // PK on Donors (from cuid)
            },
            {
                $Type            : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty: 'donorID',   // business ID
            },
            {
                $Type            : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty: 'name',      // donor name
            }
        ],
    };

    // Show Donor Name instead of raw donor_ID in view mode
    donor_ID @Common.Text: {
        $value                : donor.name,
        ![@UI.TextArrangement]: #TextOnly
    };
};
annotate service.Donors with {
    ID @Common.Text : name
};

annotate service.Donations with {
    donor @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Donors',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : donor_ID,
                    ValueListProperty : 'ID',
                },
            ],
            Label : 'Donor',
        },
        Common.ValueListWithFixedValues : true,
        Common.ExternalID : donor.donorID,
        Common.Label : 'donor_ID',
)};

annotate service.Donors with {
    donorID @(
        Common.Text : name,
        )
};

annotate service.Donations with {
    cause @Common.Label : 'cause'
};

annotate service.Donations with {
    campaign @Common.Label : 'campaign'
};

