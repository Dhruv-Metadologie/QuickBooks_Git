public interface TriggerHandler {
    void BeforeInsert(SObject[] newList);
    void BeforeUpdate(Map<Id, SObject> newMap, Map<Id, SObject> oldMap);
    void BeforeDelete(Map<Id, SObject> oldMap);
    void AfterInsert(Map<Id, SObject> newMap);
    void AfterUpdate(Map<Id, SObject> newMap, Map<Id, SObject> oldMap);
    void AfterDelete(Map<Id, SObject> oldMap); 
    void AfterUndelete(Map<Id, SObject> newMap);

    // This method needs to be implemented to check whether or not trigger logic should run.
    Boolean IsDisabled();
}