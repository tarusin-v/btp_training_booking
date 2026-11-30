using { anubhav.db.master, anubhav.db.transaction } from '../db/datamodel';

service CatalogService @(path:'CatalogService') {

    //suport all CRUD - Create, Read, Update, Delete CRUD
    entity EmployeeSet as projection on master.employees;
    entity ProductSet as projection on master.product;
    entity BusinessPartnerSet as projection on master.businesspartner;
    entity AddressSet as projection on master.address;
    entity POSet @( 
                odata.draft.enabled : true,
                 Common.DefaultValuesFunction: 'CatalogService.getDefaultValue'
        ) as projection on transaction.purchaseorder{
            *,
            case OVERALL_STATUS
                when 'P' then 'Pending' 
                when 'A' then 'Approved'
                when 'X' then 'Rejected'
                else 'Unknown' end as OverallStatus: String(10),
            case OVERALL_STATUS
                when 'P' then 2
                when 'A' then 3
                when 'X' then 1
                else 3 end as Critic: Integer
        }
        actions{
            //the system will pass the PO primary key - NODE_KEY automatically to input 
            //the system will pass the PO primary key - NODE_KEY automatically to input
            //Add a side-effect - A trigger on below action, require a GET call right after the data was changed
            //                    in the backend
            @Common.SideEffects :{
                TargetProperties: ['GROSS_AMOUNT']
            }
            action boost() returns POSet;
            //called by Fiori Elements when the user presses Create - bound to the collection (no key needed)
            @cds.odata.bindingparameter.collection
            function getDefaultValue() returns POSet;
        };
        
    entity POItemSet as projection on transaction.poitems;
    //non instance bound because they are not connected to any entity
    function getLargestOrder() returns array of POSet;

};

