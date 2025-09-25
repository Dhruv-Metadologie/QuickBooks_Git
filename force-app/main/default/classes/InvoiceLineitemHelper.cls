public class InvoiceLineitemHelper implements TriggerHandler{
    //QuickBooksIntegrationHandler QB = new QuickBooksIntegrationHandler();
    public Boolean IsDisabled(){
        // Use this if you have used Custom Settings to control triggers
        Boolean TriggerDisabled = false;
        if (TriggerDisabled == true)
        {
            return true;
        }
        else{
            return false;
        }
    }
    public void BeforeInsert(SObject[] newList){}
    public void BeforeUpdate(Map<Id, SObject> newMap, Map<Id, SObject> oldMap){}
    public void BeforeDelete(Map<Id, SObject> oldMap){}
    public void AfterInsert(Map<Id, SObject> newMap)
    {
        Set<Id> LineIdSet = newMap.keySet();
        List<Id> LineItemIdList = new List<Id>();

        for (Id LineItemId : LineIdSet) {
            LineItemIdList.add(LineItemId);
        }
        System.debug('This is the list passed in Class : '+json.Serialize(LineItemIdList));
        //QuickBooksIntegrationHandler.handleLineItemInsert(LineItemIdList);
        Id jobId = System.enqueueJob(new CreateLineItemQueueable(LineItemIdList));
        System.debug('This method called QuickBooksIntegrationHandler: handleLineItemInsert.');
        

    }
    public void AfterUpdate(Map<Id, SObject> newMap, Map<Id, SObject> oldMap){}
    public void AfterDelete(Map<Id, SObject> oldMap){} 
    public void AfterUndelete(Map<Id, SObject> newMap){}
}