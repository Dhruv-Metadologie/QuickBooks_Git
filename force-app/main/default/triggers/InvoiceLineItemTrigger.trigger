trigger InvoiceLineItemTrigger on Invoice_Line_Item__c (before insert, before update, after insert, after update, after delete, after undelete) 
{
    System.debug(Trigger.operationType);
    TriggerDispatcher.Run(new InvoiceLineitemHelper(), Trigger.operationType);
}