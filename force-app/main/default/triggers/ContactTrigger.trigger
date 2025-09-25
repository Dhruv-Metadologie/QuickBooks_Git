trigger ContactTrigger on Contact (before insert, before update, after insert, after update, after delete, after undelete) {
    System.debug(Trigger.operationType);
    TriggerDispatcher.Run(new ContactTriggerHelper(), Trigger.operationType);
}