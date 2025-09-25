public class QuickBooksIntegrationHandler {     
    @future(callout=true) 
    public static void handleAccountInsert(List<Id> accountIds) { 
        List<Account> accounts = [ 
            SELECT Id, Name, Phone, Website, BillingStreet, BillingCity, BillingState,  
                   BillingPostalCode, BillingCountry, 
                   (SELECT Id, FirstName, LastName, Email FROM Contacts WHERE IsPrimary__c = true LIMIT 1) 
            FROM Account WHERE Id IN :accountIds 
        ]; 
        System.debug(accounts);
        Account updateAcc = accounts[0];
        //System.debug('Account: ' + updateAcc);
        for (Account acc : accounts) { 
            Contact primaryContact = acc.Contacts.isEmpty() ? null : acc.Contacts[0]; 
            System.debug('Primary Contact: ' + primaryContact);
            string requestBody = '{'+
            '"DisplayName": "'+acc.Name+'"'+ 
            '}';
            System.debug('Request Body:' + requestBody);
            
            //System.debug(requestBody);
             
            try { 
                //HttpResponse response = QuickBooksAPIService.createCustomer(acc, primaryContact); 
                HttpResponse response = QuickBooksAPIService.createQBOCustomer(requestBody); 
                 
                if (response.getStatusCode() == 200) { 
                    
                    //Get the XML response body
                    String xmlResponse = response.getBody();

                    Dom.Document doc = new Dom.Document();
                    doc.load(xmlResponse);

                    // The namespace from the root element:
                    String ns = 'http://schema.intuit.com/finance/v3';

                    // Get the root element <IntuitResponse>
                    Dom.XmlNode root = doc.getRootElement();

                    // Get <Customer> element under the root, specifying the namespace!
                    Dom.XmlNode customerNode = root.getChildElement('Customer', ns);

                    // Now get the <Id> element under <Customer> with the same namespace
                    Dom.XmlNode idNode = customerNode.getChildElement('Id', ns);

                    // Extract the text value inside <Id>
                    String qbCustomerId = idNode.getText();

                    System.debug('ID: ' + qbCustomerId);
                     
                    // Update Account with QB Customer ID 
                    updateAcc.QB_Customer_Id__c = qbCustomerId;
                    updateAcc.IsSyncedWithQB__c  = true; 
                    //update acc; 
                     
                    // Log success 
                    LogRecords.logIntegration('Create Customer', 'Customer', acc.Id, qbCustomerId, 'Success', response.getBody()); 
                } else { 
                    LogRecords.logIntegration('Create Customer', 'Customer', acc.Id, null, 'Failed', response.getBody()); 
                } 
            } catch (Exception e) { 
                LogRecords.logIntegration('Create Customer', 'Customer', acc.Id, null, 'Error', e.getMessage()); 
            } 
        } 
        update updateAcc;
    } 

    @future(callout=true) 
    public static void handleContactInsert(List<Id> contactIds) { 
        
        List<Contact> contacts = [SELECT ID, Account.Name, Account.BillingStreet, Account.BillingCity, Account.BillingState,  
                            Account.BillingPostalCode, Account.BillingCountry, Account.QB_Customer_Id__c,Account.Description, 
                            Name, FirstName, LastName, Email, Suffix__c, Salutation,Phone FROM Contact WHERE Id IN :contactIds];
        Account acc = [SELECT IsSyncedWithQB__c, DisplayName__c FROM Account Where Id = :contacts[0].Account.Id LIMIT 1];
        System.debug('List of Contacts'+ contacts);
        List<ID> accountIds = new List<ID>();
        for(Contact c : contacts){
            // accountIds.add(c.AccountId);
            // Account acc = [SELECT Name, BillingStreet, BillingCity, BillingState,  
            //                 BillingPostalCode, BillingCountry, QB_Customer_Id__c,Description FROM Account WHERE Id = :c.AccountId];
            // Contact primaryContact = [SELECT  Name, FirstName, LastName, Email, Suffix__c, Salutation,Phone FROM Contact WHERE Id = :c.Id AND IsPrimary__c = true LIMIT 1];

            string requestBody = '{' +
            '"SyncToken": "0",'+
            '"sparse": true,'+
            '"Id":' + (String)c.Account.QB_Customer_Id__c +','+
            '"FullyQualifiedName":' + 
            (c.Account.Name != null ? '"'+c.Account.Name + ' ' : '"') + 
            (c.Name != null ? c.Name + '",' : '"",') + 

            '"PrimaryEmailAddr":{"Address":' + 
            (c.Email != null ? '"'+c.Email +'"},' : null+'},') + 

            '"DisplayName":' + 
            (c.Name != null ? '"'+c.Name+'",' : '"",') +
            
            '"Suffix":' + (c.Suffix__c != null ? '"'+(String)c.Suffix__c+'",'  : '"",') + 
            '"Title":' + (c.Salutation != null ? '"'+(String)c.Salutation+'",'  : '"",') + 
            '"Notes":' + (c.Account.Description != null ? '"'+c.Account.Description+'",' : '"",') +  
            '"FamilyName":' + (c.LastName != null ? '"'+c.LastName+'",' : '"",') + 

            '"PrimaryPhone":{"FreeFormNumber":' + 
            (c.Phone != null ? '"'+(String)c.Phone+'"},' : '"",') +  

            '"CompanyName":' + (c.Account.Name != null ? '"'+c.Account.Name+'",' : '"",') +

            '"BillAddr":{' +
            '"CountrySubDivisionCode":' + (c.Account.BillingState != null ? '"'+(String)c.Account.BillingState + '",' : '"",') +
            '"City":' + (c.Account.BillingCity != null ? '"'+(String)c.Account.BillingCity + '",' : '"",') +
            '"PostalCode":' + (c.Account.BillingPostalCode != null ? '"'+(String)c.Account.BillingPostalCode + '",' : '"",') +
            '"Line1":' + (c.Account.BillingStreet != null ? '"'+(String)c.Account.BillingStreet + '",' : '"",') +
            '"Country":' + (c.Account.BillingCountry != null ? '"'+(String)c.Account.BillingCountry + '"' : '""') +
            '},' +

            '"GivenName":' + (c.FirstName != null ? '"'+c.FirstName + '"' : '"",') +
            '}';

            System.debug('This is Request Json: '+requestBody);
             
            try { 
                HttpResponse response = QuickBooksAPIService.updateQBOCustomer(requestBody); 
                 
                if (response.getStatusCode() == 200) { 
                    acc.IsSyncedWithQB__c  = true; 
                    acc.DisplayName__c = (c.FirstName != null ? c.FirstName + ' ' : '') +(c.LastName != null ? c.LastName : '');                 
                    //update acc; 
                     
                    // Log success 
                    LogRecords.logIntegration('Update Customer', 'Customer', c.Account.Id, c.Account.QB_Customer_Id__c, 'Success', response.getBody()); 
                } else { 
                    LogRecords.logIntegration('Update Customer', 'Customer', c.Account.Id, c.Account.QB_Customer_Id__c, 'Failed', response.getBody()); 
                    acc.IsSyncedWithQB__c  = false; 
                    //update acc; 
                } 
            } catch (Exception e) { 
                LogRecords.logIntegration('Update Customer', 'Customer', c.Account.Id, c.Account.QB_Customer_Id__c, 'Error', e.getMessage()); 
            } 
        }
        update acc;
    } 


    @future(callout=true) 
    public static void handleLineItemInsert(List<Id> lineItemIds) { 
        List<Invoice_Line_Item__c> lineItems = [ 
            SELECT Name, Unit_Price__c FROM Invoice_Line_Item__c WHERE Id IN :lineItemIds 
        ]; 
        Invoice_Line_Item__c updateItem = lineItems[0];
        System.debug(lineItems);
        for (Invoice_Line_Item__c item : lineItems) { 
            
            string requestBody = '{'+
            '"Name": "'+item.Name+'",'+
            '"Type": "NonInventory",'+
            '"IncomeAccountRef": {'+    // This is hardcoded for now because it will be easy for us to find the Items in quickbooks.
              '"value": "79",'+     
              '"name": "Sales of Product Income"'+
            '},'+
            '"UnitPrice": '+item.Unit_Price__c+','+
            '"Taxable": false'+
            '}';
            
            System.debug(requestBody);
             
            try { 
                //HttpResponse response = QuickBooksAPIService.createCustomer(acc, primaryContact); 
                HttpResponse response = QuickBooksAPIService.createQBOLineItem(requestBody); 
                 
                if (response.getStatusCode() == 200) { 
                    
                    //Get the XML response body
                    String xmlResponse = response.getBody();

                    Dom.Document doc = new Dom.Document();
                    doc.load(xmlResponse);

                    // The namespace from the root element:
                    String ns = 'http://schema.intuit.com/finance/v3';

                    // Get the root element <IntuitResponse>
                    Dom.XmlNode root = doc.getRootElement();

                    // Get <Item> element under the root, specifying the namespace!
                    Dom.XmlNode lineNode = root.getChildElement('Item', ns);

                    // Now get the <Id> element under <Item> with the same namespace
                    Dom.XmlNode idNode = lineNode.getChildElement('Id', ns);

                    // Extract the text value inside <Id>
                    String qbLineId = idNode.getText();

                    System.debug('ID: ' + qbLineId);
                     
                    // Update Account with QB Line ID 
                    updateItem.QB_Line_Id__c = qbLineId;
                    System.debug('Line Item : ' + item);
                    //update item; 
                     
                    // Log success 
                    LogRecords.logIntegration('Create Line Item', 'Invoice Line Item', 'SF line ItemId: '+item.Id, 'QB line ItemId: '+qbLineId, 'Success', response.getBody());
                    
                    
                } else { 
                    LogRecords.logIntegration('Create Line Item', 'Invoice Line Item', 'SF line ItemId: '+item.Id, null, 'Failed', response.getBody()); 
                    
                } 
            } catch (Exception e) { 
                LogRecords.logIntegration('Create Line Item', 'Invoice Line Item', 'SF line ItemId: '+item.Id, null, 'Error', e.getMessage()); 
                
            } 
        }

        update updateItem;
        
    } 


    @future(callout=true) 
    public static void handleInvoiceInsert(List<Id> Items) 
    { 
        List<Invoice_Line_Item__c> listOfItems = [ 
            SELECT Name, Unit_Price__c, Account_Id__r.QB_Customer_Id__c, QB_Line_Id__c  FROM Invoice_Line_Item__c WHERE Id IN :Items 
        ]; 
        System.debug('This is Invoice_Line_Item__c'+listOfItems);
        Invoice_Line_Item__c updateLineItem = listOfItems[0];
        for (Invoice_Line_Item__c lineItem : listOfItems) 
        { 
            string requestBody = '{'+
            '"CustomerRef": {'+
            '"value": "'+lineItem.Account_Id__r.QB_Customer_Id__c+'"'+      // ← From Account.QuickBooks_Customer_ID__c
            '},'+
            // '"DocNumber": "'+invoice.Opportunity__r.Name+'",'+  // ← Optional: Opportunity.Name or custom format
            // '"TxnDate": "'+invoice.Opportunity__r.CloseDate+'",'+                //Optional ← Opportunity.CloseDate
            // '"PrivateNote": "'+invoice.Opportunity__r.Description+'",'+  //Optional ← Opportunity.Description or static
            '"Line": ['+
            '{'+
            '"DetailType": "SalesItemLineDetail",'+     // This will be hardcoded as there are only three values for the feild from quickBooks and this is the one we will use as per requirement.
            '"Amount": '+(lineItem.Unit_Price__c != null ? String.valueOf(lineItem.Unit_Price__c) : null)+','+                 // ← Invoice_Line_Item__c.Unit_Price_c
            '"SalesItemLineDetail": {'+
                '"ItemRef": {'+
                    '"value": "'+lineItem.QB_Line_Id__c+'",'+   // ← Invoice_Line_Item__c.QB_Line_Id__c
                    '"name": "'+lineItem.Name+'"'+            // ← Invoice_Line_Item__c.Name
                    '}'+
                '}'+
            '}'+
            ']'+
            '}';

            System.debug(requestBody);

            if(String.isBlank(lineItem.Account_Id__r.QB_Customer_Id__c) || String.isBlank(lineItem.QB_Line_Id__c)){
                LogRecords.logIntegration('Create Invoice', 'Invoice', 'SF Line Item Id: '+lineItem.Id, null, 'Error', 'Account does not have QB Customer ID');
                break;
            }
            try{
                HttpResponse response = QuickBooksAPIService.createQBOInvoice(requestBody);
                if(response.getStatusCode() == 200){
                    //Get the XML response body
                    String xmlResponse = response.getBody();

                    Dom.Document doc = new Dom.Document();
                    doc.load(xmlResponse);

                    // The namespace from the root element:
                    String ns = 'http://schema.intuit.com/finance/v3';

                    // Get the root element <IntuitResponse>
                    Dom.XmlNode root = doc.getRootElement();

                    // Get <Invoice> element under the root, specifying the namespace!
                    Dom.XmlNode lineNode = root.getChildElement('Invoice', ns);

                    // Now get the <Id> and <DocNumber> element under <Invoice> with the same namespace
                    Dom.XmlNode idNode = lineNode.getChildElement('Id', ns);
                    Dom.XmlNode docNumberNode = lineNode.getChildElement('DocNumber', ns);

                    // Extract the text value inside <Id> and <DocNumber>
                    String qbInvoiceId = idNode.getText();
                    String docNumber = docNumberNode.getText();

                    System.debug('ID: ' + qbInvoiceId+ ' AND Doc Number: ' + docNumber);

                    // Update Invoice with QB details
                    updateLineItem.QB_Invoice_Id__c = qbInvoiceId;
                    updateLineItem.QB_Doc_Number__c = docNumber;
                    //update lineItem;

                    // Log success
                    LogRecords.logIntegration('Create Invoice', 'Invoice', 'SF Item Id: '+lineItem.ID , 'QB Invoice Id: '+qbInvoiceId+ ' AND QB Invoice Doc Number: ' + docNumber, 'Success', response.getBody());
                }
                else{
                    LogRecords.logIntegration('Create Invoice', 'Invoice', 'SF Item Id: '+lineItem.ID, null, 'Error', response.getBody());
                }
            }
            catch (Exception e) {
                LogRecords.logIntegration('Create Invoice', 'Invoice', 'SF Item Id: '+lineItem.ID, null, 'Error', e.getMessage());
            }
        }
        update updateLineItem;
    }
}


//Ignore Commented part as it is for creating customer Request Json and also for future refrence to other methods.

            // string requestBody = '{"FullyQualifiedName":"'+ (acc.Name != null?acc.Name+' ':'') + primaryContact.Name 
            // +'","PrimaryEmailAddr":{"Address":"'+(String)primaryContact.Email+'"},"DisplayName":"'+(primaryContact.FirstName != null ? primaryContact.FirstName+' ' : '')+(primaryContact.MiddleName!= null? primaryContact.MiddleName+' ':'')+primaryContact.LastName'","Suffix":"'+(String)primaryContact.Suffix
            // +'","Title":"'+(String)primaryContact.Salutation+'","MiddleName":"","Notes":"'+acc.Description+'","FamilyName":"'+primaryContact.LastName 
            // +'","PrimaryPhone":{"FreeFormNumber":"'+(String)primaryContact.Phone+'"},"CompanyName":"'+ acc.Name 
            // + '","BillAddr":{"CountrySubDivisionCode":"'+(String)acc.BillingState+'","City":"'+(String)acc.BillingCity +'","PostalCode":"'+(String)acc.BillingPostalCode
            // +'","Line1":"'+(String)acc.BillingStreet+'","Country":"'+(String)acc.BillingCountry+'"},"GivenName":"'+primaryContact.LastName+'"}'; 
            
            // string requestBody = '{' +
            // '"FullyQualifiedName":"' + 
            // (acc.Name != null ? acc.Name + ' ' : '') + 
            // (primaryContact.Name != null ? primaryContact.Name : '') + '",' +

            // '"PrimaryEmailAddr":{"Address":"' + 
            // (primaryContact.Email != null ? primaryContact.Email : '') + '"},' +

            // '"DisplayName":"' + 
            // (primaryContact.FirstName != null ? primaryContact.FirstName + ' ' : '') +
            // //(primaryContact.MiddleName__c != null ? primaryContact.MiddleName__c + ' ' : '') +
            // (primaryContact.LastName != null ? primaryContact.LastName : '') + '",' +

            // '"Suffix":"' + (primaryContact.Suffix__c != null ? (String)primaryContact.Suffix__c : '') + '",' +
            // '"Title":"' + (primaryContact.Salutation != null ? (String)primaryContact.Salutation : '') + '",' +
            // //'"MiddleName":"'+(primaryContact.MiddleName__c != null ? primaryContact.MiddleName__c + ' ' : '')+'",' +
            // '"MiddleName":"",'+
            // '"Notes":"' + (acc.Description != null ? acc.Description : '') + '",' +
            // '"FamilyName":"' + (primaryContact.LastName != null ? primaryContact.LastName : '') + '",' +

            // '"PrimaryPhone":{"FreeFormNumber":"' + 
            // (primaryContact.Phone != null ? (String)primaryContact.Phone : '') + '"},' +

            // '"CompanyName":"' + (acc.Name != null ? acc.Name : '') + '",' +

            // '"BillAddr":{' +
            // '"CountrySubDivisionCode":"' + (acc.BillingState != null ? (String)acc.BillingState : '') + '",' +
            // '"City":"' + (acc.BillingCity != null ? (String)acc.BillingCity : '') + '",' +
            // '"PostalCode":"' + (acc.BillingPostalCode != null ? (String)acc.BillingPostalCode : '') + '",' +
            // '"Line1":"' + (acc.BillingStreet != null ? (String)acc.BillingStreet : '') + '",' +
            // '"Country":"' + (acc.BillingCountry != null ? (String)acc.BillingCountry : '') + '"' +
            // '},' +

            // '"GivenName":"' + (primaryContact.FirstName != null ? primaryContact.FirstName : '') + '"' +
            // '}';
            //'"Suffix": "Jr",'+ 
            //'"Title": "Mr",'+ 
            //'"MiddleName": "User1",'+ 
            //'"FamilyName": "For_Testing_1",'+  
            //'"GivenName": "Test_1"'+
            
    
