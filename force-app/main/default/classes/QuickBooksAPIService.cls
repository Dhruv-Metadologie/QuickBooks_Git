public class QuickBooksAPIService {

    public static HTTPResponse createQBOCustomer(string requestBody){
		
        String reqURL = 'callout:QuickBooks_CL/v3/company/9341455323173591/customer?minorversion=75';
        HttpResponse res = new HttpResponse();
       try{
        HttpRequest request = new HttpRequest();
        request.setEndpoint(reqURL);
        request.setHeader('Accept', '*/*');
        request.setHeader('Accept-Encoding', 'gzip, deflate, br');
        request.setHeader('Content-Type', 'application/json');
        request.setHeader('Authorization', 'Bearer ' + UserInfo.getSessionId());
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

		String reqURL = 'callout:QuickBooks_CL/v3/company/9341455323173591/customer?minorversion=75';
        HttpResponse res = new HttpResponse();
       try{
        HttpRequest request = new HttpRequest();
        request.setEndpoint(reqURL);
        request.setHeader('Accept', '*/*');
        request.setHeader('Accept-Encoding', 'gzip, deflate, br');
        request.setHeader('Content-Type', 'application/json');
        request.setHeader('Authorization', 'Bearer ' + UserInfo.getSessionId());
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
		
        String reqURL = 'callout:QuickBooks_CL/v3/company/9341455323173591/item';
        HttpResponse res = new HttpResponse();
       try{
        HttpRequest request = new HttpRequest();
        request.setEndpoint(reqURL);
        request.setHeader('Accept', '*/*');
        request.setHeader('Accept-Encoding', 'gzip, deflate, br');
        request.setHeader('Content-Type', 'application/json');
        request.setHeader('Authorization', 'Bearer ' + UserInfo.getSessionId());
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
        String reqURL = 'callout:QuickBooks_CL/v3/company/9341455323173591/invoice?minorversion=75';
        HttpResponse res = new HttpResponse();
        try{
            HttpRequest request = new HttpRequest();
        request.setEndpoint(reqURL);
        request.setHeader('Accept', '*/*');
        request.setHeader('Accept-Encoding', 'gzip, deflate, br');
        request.setHeader('Content-Type', 'application/json');
        request.setHeader('Authorization', 'Bearer ' + UserInfo.getSessionId());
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