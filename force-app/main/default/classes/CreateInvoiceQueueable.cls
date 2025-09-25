public class CreateInvoiceQueueable implements Queueable{
    public List<Id> itemIds = new List<Id>();
    public CreateInvoiceQueueable(List<Id> reqItemIds) {
        itemIds = reqItemIds;
        System.debug('List of Item Ids passed for Invoice creation: ' + itemIds);
    }
    public void execute(QueueableContext context) {
        System.debug('Inside Invoice Queueable class.');
        QuickBooksIntegrationHandler.handleInvoiceInsert(itemIds);
    }
}