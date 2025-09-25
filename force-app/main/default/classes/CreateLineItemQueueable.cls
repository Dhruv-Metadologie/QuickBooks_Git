public class CreateLineItemQueueable implements Queueable{
    public List<Id> itemIds = new List<Id>();
    public CreateLineItemQueueable(List<Id> requestIds) {
        itemIds = requestIds;
        System.debug('List of Item Ids passed for Line Item creation in Queueable: ' + itemIds);
    }
    public void execute(QueueableContext context) {
        System.debug('Inside Line Item Queueable class.');
        QuickBooksIntegrationHandler.handleLineItemInsert(itemIds);
        LogRecords.logIntegration('Completed Line Item Queue', 'Queueable Job', null, null, 'Under Process', null);
        Id job = System.enqueueJob(new CreateInvoiceQueueable(itemIds), 1);
        LogRecords.logIntegration('Completed Invoice Queue', 'Queueable Job', null, null, 'Process Complete', null);
    }
}