using CatalogService as service from '../../srv/CatalogService';

annotate service.POSet with @(

    UI.SelectionFields: [
        PO_ID,
        PARTNER_GUID.COMPANY_NAME,
        PARTNER_GUID.ADDRESS_GUID.COUNTRY,
        GROSS_AMOUNT,
        OVERALL_STATUS
    ],

    UI.LineItem: [
        {
            $Type: 'UI.DataField',
            Value: PO_ID
        },
        {
            $Type: 'UI.DataField',
            Value: PARTNER_GUID.COMPANY_NAME
        },
        {
            $Type: 'UI.DataField',
            Value: PARTNER_GUID.ADDRESS_GUID.COUNTRY
        },
        {
            $Type: 'UI.DataField',
            Value: GROSS_AMOUNT
        },
        {
            $Type: 'UI.DataFieldForAction',
            Action: 'CatalogService.boost',
            Label: 'boost',
            Inline: true
        },
        {
            $Type: 'UI.DataField',
            Value: OverallStatus,
            Criticality: Critic
        }
    ],
    
    UI.HeaderInfo: {
        TypeName: 'Purchase Order',
        TypeNamePlural: 'Purchase Orders',
        Title: {Value : PO_ID},
        Description: {Value: PARTNER_GUID.COMPANY_NAME},
        ImageUrl: 'https://static.vecteezy.com/system/resources/previews/055/138/459/non_2x/bookingcom-logo-square-rounded-bookingcom-logo-bookingcom-logo-free-download-free-png.png'
    },

    UI.Facets: [
        {
            $Type: 'UI.CollectionFacet',
            Label: 'General Information',
            Facets :[
                {
                    Label:'Basic Info',
                    $Type: 'UI.ReferenceFacet',
                    Target: '@UI.Identification'
                },
                {
                    Label:'Pricing Details',
                    $Type: 'UI.ReferenceFacet',
                    Target: '@UI.FieldGroup#Raichu'
                },
                {
                    Label:'Additional Data',
                    $Type: 'UI.ReferenceFacet',
                    Target: '@UI.FieldGroup#Pikachu'
                }
            ]
        },
        {
            $Type: 'UI.ReferenceFacet',
            Label: 'PO Items',
            Target: 'Items/@UI.LineItem'
        }
    ],

    UI.Identification:[
        {
            $Type: 'UI.DataField',
            Value: PO_ID,
            Criticality: Critic
        },
        {
            $Type: 'UI.DataField',
            Value: PARTNER_GUID_NODE_KEY            
        },
        {
            $Type: 'UI.DataField',
            Value: NOTE
        }
    ],
    UI.FieldGroup #Raichu :{
        Data: [
             {
                $Type: 'UI.DataField',
                Value: GROSS_AMOUNT
            },
            {
                $Type: 'UI.DataField',
                Value: NET_AMOUNT
            },
            {
                $Type: 'UI.DataField',
                Value: TAX_AMOUNT
            }
        ]
    },
    UI.FieldGroup #Pikachu :{
        Data: [
             {
                $Type: 'UI.DataField',
                Value: OVERALL_STATUS
            },
            {
                $Type: 'UI.DataField',
                Value: CURRENCY_code
            },
            {
                $Type: 'UI.DataField',
                Value: LIFECYCLE_STATUS
            }
        ]
    }

);

// ------------------------------------------------------------------------

annotate service.POItemSet with @(
    UI.HeaderInfo: {
        TypeName: 'PO Item',
        TypeNamePlural: 'PO Items',
        Title: {Value: PO_ITEM_POS},
        Description: {Value: PRODUCT_GUID.DESCRIPTION}
    },
    UI.Facets: [
        {
            Label:'Item Info',
            $Type: 'UI.ReferenceFacet',
            Target: '@UI.Identification'
        }
    ],
    UI.Identification:[
        {
            $Type: 'UI.DataField',
            Value: PO_ITEM_POS
        },
        {
            $Type: 'UI.DataField',
            Value: PRODUCT_GUID_NODE_KEY            
        },
        {
            $Type: 'UI.DataField',
            Value: GROSS_AMOUNT
        },
        {
            $Type: 'UI.DataField',
            Value: NET_AMOUNT
        },
        {
            $Type: 'UI.DataField',
            Value: TAX_AMOUNT
        },
        {
            $Type: 'UI.DataField',
            Value: CURRENCY_code
        }
    ],

    UI.LineItem: [
        {
            $Type: 'UI.DataField',
            Value: PO_ITEM_POS
        },
        {
            $Type: 'UI.DataField',
            Value: PRODUCT_GUID.DESCRIPTION,
            Label: 'Description'
        },
        {
            $Type: 'UI.DataField',
            Value: GROSS_AMOUNT
        },
        {
            $Type: 'UI.DataField',
            Value: NET_AMOUNT
        },
        {
            $Type: 'UI.DataField',
            Value: TAX_AMOUNT
        }
    ]

);


annotate service.POSet with {
    @Common.Text: PARTNER_GUID.COMPANY_NAME
    @ValueList.entity: service.BusinessPartnerSet
    PARTNER_GUID;
}


annotate service.POItemSet with {
    @Common.Text: PRODUCT_GUID.DESCRIPTION
    @ValueList.entity: service.ProductSet
    PRODUCT_GUID;
}


//design value help
@cds.odata.valuelist
annotate service.BusinessPartnerSet with @(
    UI.Identification: [
        {
             $Type: 'UI.DataField',
             Value: COMPANY_NAME
        }
    ]
);


@cds.odata.valuelist
annotate service.ProductSet with @(
    UI.Identification: [
        {
             $Type: 'UI.DataField',
             Value: DESCRIPTION
        }
    ]
);
