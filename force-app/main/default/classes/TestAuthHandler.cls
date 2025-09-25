public class TestAuthHandler {
    public static string makeCallout() {
        string str_Response = '';
        try
        {
            System.debug('Making QuickBook connection!!!');
            Http http = new Http();
            HttpRequest request = new HttpRequest();
            request.setHeader('Accept', '*/*');
            request.setHeader('Accept-Encoding', 'gzip, deflate, br');
            request.setHeader('Content-Type', 'application/xml');
            request.setHeader('Authorization', 'Bearer ' + UserInfo.getSessionId());
            String queryReq = EncodingUtil.urlEncode('select * from Customer', 'UTF-8').replace('+', '%20');            
            String myParamValue = 'callout:QuickBooks_CL/v3/company/9341455323173591/query?query=' + queryReq + '&minorversion=75';
            request.setEndpoint(myParamValue);
            request.setMethod('GET');
            System.debug(request);
            HttpResponse response = http.send(request);
            String xmlBody = response.getBody();

            Dom.Document doc = new Dom.Document();
            doc.load(xmlBody);

            System.debug(xmlBody);

            if(response.getStatusCode() == 200)
            {
                System.debug('Made QuickBook connection successfully!!!');
                System.debug('Response!!!');
                System.debug(str_Response);
                return str_Response;
            }
            else {
                System.debug('Failed to make QuickBook connection!!!');
            }
            return str_Response;
        }
        catch(Exception e){
            System.debug('Exception!!!');
            System.debug(e.getMessage());
        

        }
        return str_Response;
    }
    //         HttpRequest req = new HttpRequest();
// req.setEndpoint('callout:QuickBooks/v3/company/{companyId}/query?query=select * from Customer');
// req.setMethod('GET');

// Http http = new Http();
// HttpResponse res = http.send(req);
// System.debug(res.getBody());
}


        


