public class qboOAuthHandlerClass {
    
    public String buttonUrl {get; private set;}
    public boolean showOAuthButton {get; private set;}
    public boolean isAuthorizationSuccess {get; private set;}
    public String code;
    public String realmId;
    QuickBooks_Details__c qbRec;
    FINAL String redirect_uri = 'https://orgfarm-d5f3034507-dev-ed.develop.my.salesforce.com/apex/qboOAuthRedirect';
    //'https://orgfarm-d5f3034507-dev-ed.develop.my.salesforce.com/apex/qboOAuthRedirect'; // Replace this with your Org based Domain and Visualforce Page name
    //base URL was provided by QuickBooks
    FINAL String base_url = 'https://appcenter.intuit.com/connect/oauth2?response_type=code&scope=com.intuit.quickbooks.accounting&state=testStateSecurity';
    
    public qboOAuthHandlerClass(){
        showOAuthButton = false;
        isAuthorizationSuccess = false;
        qbRec = [SELECT Id, Client_Id__c, Client_Secret__c FROM QuickBooks_Details__c LIMIT 1];
        Map<String, String> urlParams = ApexPages.currentPage().getParameters();
        if(urlParams.containsKey('code')){
            code = urlParams.get('code');
            System.debug('Inside qboOAuthHandlerClass and this is the code: '+code);
            realmId = urlParams.get('realmId');
        }
        else{
            showOAuthButton = true;
            buttonUrl = base_url + '&client_id='+qbRec.Client_Id__c + '&redirect_uri='+redirect_uri;
        }
    }
    
    public pageReference getOAuthTokens(){
       try{
        if(String.isNotBlank(code) && String.isNotBlank(realmId)){
            Blob headerValue = Blob.valueOf(qbRec.Client_Id__c + ':' + qbRec.Client_Secret__c);
            String authorizationHeader = 'Basic ' + EncodingUtil.base64Encode(headerValue);
            String payload = 'grant_type=authorization_code&code='+code+'&redirect_uri='+redirect_uri;
            
            httpRequest req = new HttpRequest();
            req.setEndpoint('https://oauth.platform.intuit.com/oauth2/v1/tokens/bearer');
            req.setMethod('POST');
            req.setHeader('Authorization', authorizationHeader);
            req.setHeader('Content-Type', 'application/x-www-form-urlencoded');
            req.setHeader('Accept', 'application/json');
            req.setBody(payload);
            
            system.debug('req ::: '+req);
            
            Http http = new Http();
            HTTPResponse res = http.send(req);
            
            if(res.getStatusCode() == 200 && res.getBody() != NULL){
                String responseBody = res.getBody();
                isAuthorizationSuccess = true;
                updateTokensinSalesforce(responseBody, realmId, qbRec.Id); // Update data in SalesForce
            }
        }
       }
       catch(Exception e){
        System.debug('Exception in qboOAuthHandlerClass');
        LogRecords.logIntegration('Create Customer Authentication', 'Customer', null, null, 'Error', e.getMessage());
       }
        
        return null;
    }
    
    
    public static void updateTokensinSalesforce(String responseBody, String realmId, Id qbRecId){
        Map<String, Object> respMap = (Map<String, Object>)JSON.deserializeUntyped(responseBody);
        QuickBooks_Details__c qbRec = new QuickBooks_Details__c(Id = qbRecId);
        if(respMap.containsKey('access_token')) qbRec.Access_Token__c = String.valueOf(respMap.get('access_token'));
        if(respMap.containsKey('refresh_token')) qbRec.Refresh_Token__c    = String.valueOf(respMap.get('refresh_token'));
        if(respMap.containsKey('expires_in')) qbRec.Access_Token_Expiry__c  = Integer.valueOf(respMap.get('expires_in'));
        if(respMap.containsKey('x_refresh_token_expires_in')) qbRec.Refresh_Token_Expiry__c  = Integer.valueOf(respMap.get('x_refresh_token_expires_in'));
        if(String.isNotBlank(realmId)) qbRec.RealmId__c = realmId;
        
        update qbRec;
    } 
}


//LogRecords.logIntegration('Create Customer Authentication', 'Customer', null, null, 'Failed', res.getBody());