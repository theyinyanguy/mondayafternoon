import ballerina/http;
import ballerina/log;
import ballerina/time;

// HTTP service to expose sales orders endpoint
service /api/v1 on new http:Listener(8080) {

    // GET resource to fetch all sales orders
    resource function get salesorders() returns SalesOrder[]|http:InternalServerError {
        do {
            // S4HANA OData endpoint for sales orders
            string salesOrderPath = "/sap/opu/odata/sap/API_SALES_ORDER_SRV/A_SalesOrder";

            // Fetch sales orders from S4HANA
            SalesOrderResponse response = check sapClient->get(salesOrderPath, targetType = SalesOrderResponse);

            // Extract results from OData response
            SalesOrderResults? dResults = response.d;
            log:printInfo("Hello from logs");
            log:printInfo("Hello from logs again");
            if dResults is SalesOrderResults {
                SalesOrder[]? salesOrders = dResults.results;
                if salesOrders is SalesOrder[] {
                    int recordCount = salesOrders.length();
                    log:printInfo(string `Successfully fetched ${recordCount} sales orders from S4HANA`);
                    return salesOrders;
                }
            }

            // Return empty array if no results
            log:printInfo("No sales orders found - 0 records fetched");
            return [];

        } on fail error err {
            string errorMsg = err.message();
            log:printError("Error fetching sales orders from S4HANA system", 'error = err);

            ErrorResponse errorResponse = {
                message: "Failed to fetch sales orders from S4HANA system",
                'error: errorMsg
            };

            return <http:InternalServerError>{
                body: errorResponse
            };
        }
    }

    // GET resource to fetch all accounts from Xero
    resource function get accounts() returns XeroAccount[]|http:InternalServerError {
        do {
            // Xero API headers
            map<string|string[]> xeroHeaders = {
                "Xero-tenant-id": xeroTenantId,
                "Accept": "application/json"
            };

            // Fetch accounts from Xero Accounting API
            XeroAccountsResponse response = check xeroClient->get("/Accounts", headers = xeroHeaders, targetType = XeroAccountsResponse);

            // Extract accounts from response
            XeroAccount[]? accounts = response.Accounts;
            if accounts is XeroAccount[] {
                int recordCount = accounts.length();
                log:printInfo(string `Successfully fetched ${recordCount} accounts from Xero`);
                return accounts;
            }

            // Return empty array if no results
            log:printInfo("No accounts found - 0 records fetched from Xero");
            return [];

        } on fail error err {
            string errorMsg = err.message();
            log:printError("Error fetching accounts from Xero Accounting API", 'error = err);

            ErrorResponse errorResponse = {
                message: "Failed to fetch accounts from Xero Accounting API",
                'error: errorMsg
            };

            return <http:InternalServerError>{
                body: errorResponse
            };
        }
    }

    // Health check endpoint
    resource function get health() returns json {
        return {
            "status": "UP",
            "service": "S4HANA Sales Orders API & Xero Accounting API",
            "timestamp": time:utcNow()
        };
    }
}
