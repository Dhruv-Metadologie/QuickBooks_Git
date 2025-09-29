public class QuickBooksAPIService {

    // Base Url for calling QuickBooks API
    public static final string BASE_URL = 'https://sandbox-quickbooks.api.intuit.com/v3/company/';

    public static HTTPResponse createQBOCustomer(string requestBody){
		
        QuickBooks_Details__c qbRec = [SELECT Id, RealmId__c, Access_Token__c FROM QuickBooks_Details__c LIMIT 1];

        // We use this in case of Named Credential with 'callout:<Your_Named_Credential>/v3/company/<Company_Number/RealmId>/customer?minorversion=<Your_MinorVersion>'
        //String reqURL = 'callout:QuickBooks_CL/v3/company/9341455323173591/customer?minorversion=75';
        String reqURL = BASE_URL+qbRec.RealmId__c+'/customer?minorversion=75';
        
        HttpResponse res = new HttpResponse();
       try{
        HttpRequest request = new HttpRequest();
        request.setEndpoint(reqURL);
        request.setHeader('Accept', '*/*');
        request.setHeader('Accept-Encoding', 'gzip, deflate, br');
        request.setHeader('Content-Type', 'application/json');
        
        // this will be used when using named credential
        //request.setHeader('Authorization', 'Bearer ' + UserInfo.getSessionId());
        request.setHeader('Authorization', 'Bearer '+qbRec.Access_Token__c);
        
        request.setMethod('POST');
        request.setBody(requestBody.replace('\"','"'));
        
        Http http = new Http();
        res = http.send(request);
        if(res.getStatusCode() == 200 && res.getBody() != NULL){
            String responseBody = res.getBody();
            system.debug('responseBody ::: '+responseBody);
            LogRecords.logIntegration('Create Customer Authentication', 'Customer', null, null, 'Success', res.getBody()); 
            return res;
        }
        else if(res.getStatusCode() == 401){
                // Token Expired - Please refresh the token
                system.debug('res.getBody() ::: '+res.getBody());                
                LogRecords.logIntegration('Create Customer Authentication', 'Customer', null, null, 'Failed', res.getBody());
                return res;
            }
        else{
                LogRecords.logIntegration('Create Customer Authentication', 'Customer', null, null, 'Failed', res.getBody());
                
        }
        return res;
       }
       
       catch(Exception e){
        LogRecords.logIntegration('Create Customer Authentication', 'Customer', null, null, 'Error', e.getMessage());
       }
       return res;
        
    }

    public static HTTPResponse updateQBOCustomer(string requestBody){

        QuickBooks_Details__c qbRec = [SELECT Id, RealmId__c, Access_Token__c FROM QuickBooks_Details__c LIMIT 1];
        
		//String reqURL = 'callout:QuickBooks_CL/v3/company/9341455323173591/customer?minorversion=75';

        String reqURL = BASE_URL+qbRec.RealmId__c+'/customer?minorversion=75';
        HttpResponse res = new HttpResponse();
       try{
        HttpRequest request = new HttpRequest();
        request.setEndpoint(reqURL);
        request.setHeader('Accept', '*/*');
        request.setHeader('Accept-Encoding', 'gzip, deflate, br');
        request.setHeader('Content-Type', 'application/json');
        
        // this will be used when using named credential
        //request.setHeader('Authorization', 'Bearer ' + UserInfo.getSessionId());
        request.setHeader('Authorization', 'Bearer '+qbRec.Access_Token__c);
        
        request.setMethod('POST');
        request.setBody(requestBody.replace('\"','"'));
        
        Http http = new Http();
        res = http.send(request);
        if(res.getStatusCode() == 200 && res.getBody() != NULL){
            String responseBody = res.getBody();
            system.debug('responseBody ::: '+responseBody);
            LogRecords.logIntegration('Update Customer Authentication', 'Customer', null, null, 'Success', res.getBody()); 
            return res;
        }
        else if(res.getStatusCode() == 401){
                // Token Expired - Please refresh the token
                system.debug('res.getBody() ::: '+res.getBody());                
                LogRecords.logIntegration('Update Customer Authentication', 'Customer', null, null, 'Failed', res.getBody());
                return res;
            }
        else{
                LogRecords.logIntegration('Update Customer Authentication', 'Customer', null, null, 'Failed', res.getBody());
                
        }
        return res;
       }
       
       catch(Exception e){
        LogRecords.logIntegration('Update Customer Authentication', 'Customer', null, null, 'Error', e.getMessage());
       }
       return res;
        
    }
    public static HTTPResponse createQBOLineItem(string requestBody){
		
        QuickBooks_Details__c qbRec = [SELECT Id, RealmId__c, Access_Token__c FROM QuickBooks_Details__c LIMIT 1];
        
        //String reqURL = 'callout:QuickBooks_CL/v3/company/9341455323173591/item';
        String reqURL = BASE_URL+qbRec.RealmId__c+'/item';
        HttpResponse res = new HttpResponse();
       try{
        HttpRequest request = new HttpRequest();
        request.setEndpoint(reqURL);
        request.setHeader('Accept', '*/*');
        request.setHeader('Accept-Encoding', 'gzip, deflate, br');
        request.setHeader('Content-Type', 'application/json');
        
        // this will be used when using named credential
        //request.setHeader('Authorization', 'Bearer ' + UserInfo.getSessionId());
        request.setHeader('Authorization', 'Bearer '+qbRec.Access_Token__c);
        
        request.setMethod('POST');
        request.setBody(requestBody);
        
        Http http = new Http();
        res = http.send(request);
        if(res.getStatusCode() == 200 && res.getBody() != NULL){
            String responseBody = res.getBody();
            system.debug('responseBody ::: '+responseBody);
            LogRecords.logIntegration('Create Line Item Authentication', 'Invoice Line Item', null, null, 'Success', res.getBody()); 
            return res;
        }
        else if(res.getStatusCode() == 401){
                // Token Expired - Please refresh the token
                system.debug('res.getBody() ::: '+res.getBody());                
                LogRecords.logIntegration('Create Line Item Authentication', 'Invoice Line Item', null, null, 'Failed', res.getBody());
                return res;
            }
        else{
                LogRecords.logIntegration('Create Line Item Authentication', 'Invoice Line Item', null, null, 'Failed', res.getBody());
                
        }
        return res;
       }
       
       catch(Exception e){
        LogRecords.logIntegration('Create Line Item Authentication', 'Invoice Line Item', null, null, 'Error', e.getMessage());
       }
       return res;
        
    }

    public static HttpResponse createQBOInvoice(string requestBody){
        
        QuickBooks_Details__c qbRec = [SELECT Id, RealmId__c, Access_Token__c FROM QuickBooks_Details__c LIMIT 1];
        
        //String reqURL = 'callout:QuickBooks_CL/v3/company/9341455323173591/invoice?minorversion=75';
        String reqURL = BASE_URL+qbRec.RealmId__c+'/invoice?minorversion=75';

        HttpResponse res = new HttpResponse();
        try{
            HttpRequest request = new HttpRequest();
        request.setEndpoint(reqURL);
        request.setHeader('Accept', '*/*');
        request.setHeader('Accept-Encoding', 'gzip, deflate, br');
        request.setHeader('Content-Type', 'application/json');
        
        // this will be used when using named credential
        //request.setHeader('Authorization', 'Bearer ' + UserInfo.getSessionId());
        request.setHeader('Authorization', 'Bearer '+qbRec.Access_Token__c);
        
        request.setMethod('POST');
        request.setBody(requestBody);
        
        Http http = new Http();
        res = http.send(request);
        if(res.getStatusCode() == 200 && res.getBody() != NULL){
            String responseBody = res.getBody();
            system.debug('responseBody ::: '+responseBody);
            LogRecords.logIntegration('Create Invoice Authentication', 'Invoice', null, null, 'Success', res.getBody()); 
            return res;
        }
        else if(res.getStatusCode() == 401){
                // Token Expired - Please refresh the token
                system.debug('res.getBody() ::: '+res.getBody());                
                LogRecords.logIntegration('Create Line Item Authentication', 'Invoice', null, null, 'Failed', res.getBody());
                return res;
            }
        else{
                LogRecords.logIntegration('Create Line Item Authentication', 'Invoice', null, null, 'Failed', res.getBody());
                
        }
        return res;
        }
        catch(Exception e){
        LogRecords.logIntegration('Create Line Item Authentication', 'Invoice Line Item', null, null, 'Error', e.getMessage());
       }
       return res;
    }

}