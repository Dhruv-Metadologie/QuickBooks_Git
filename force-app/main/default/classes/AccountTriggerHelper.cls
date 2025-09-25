public class AccountTriggerHelper implements TriggerHandler{
    //public static Boolean TriggerDisabled = flase;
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
        Set<Id> accountIdSet = newMap.keySet();
        List<Id> accountIdList = new List<Id>();
        for (Id accountId : accountIdSet) {
            accountIdList.add(accountId);
        }
        QuickBooksIntegrationHandler.handleAccountInsert(accountIdList);
    }
    public void AfterUpdate(Map<Id, SObject> newMap, Map<Id, SObject> oldMap){}
    public void AfterDelete(Map<Id, SObject> oldMap){} 
    public void AfterUndelete(Map<Id, SObject> newMap){}

}