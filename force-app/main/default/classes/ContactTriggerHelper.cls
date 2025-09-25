public class ContactTriggerHelper implements TriggerHandler{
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
        Set<Id> contactIdSet = newMap.keySet();
        List<Id> contactIdList = new List<Id>();
        for (Id contactId : contactIdSet) {
            contactIdList.add(contactId);
        }
        System.debug('Inside Contact Trigger.');
        QuickBooksIntegrationHandler.handleContactInsert(contactIdList);
    }
    public void AfterUpdate(Map<Id, SObject> newMap, Map<Id, SObject> oldMap){}
    public void AfterDelete(Map<Id, SObject> oldMap){} 
    public void AfterUndelete(Map<Id, SObject> newMap){}
}