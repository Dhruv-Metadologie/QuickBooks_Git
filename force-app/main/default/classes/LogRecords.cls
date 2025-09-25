public class LogRecords {
    public static void logIntegration(String operation, String qbObjectType, string sfRecordId, String qbRecordId, String status, String errorMsg) 
    {
        QB_Integration_Log__c log = new QB_Integration_Log__c(
            Operation__c = operation,
            QB_Object_Type__c = qbObjectType,
            SF_Record_Id__c = sfRecordId,
            QB_Record_Id__c = qbRecordId,
            Status__c = status,
            Error_Message__c = errorMsg           
        );
        try{
            System.debug('Saving Log : ' + log);
            insert log;
        }
        catch(Exception e){
            System.debug('Failed to log: ' + e.getMessage()); 
        }
    }
}