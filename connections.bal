import ballerinax/sap;
import ballerina/http;

// SAP client configuration
http:ClientConfiguration sapClientConfig = {
    auth: {
        username: sapUsername,
        password: sapPassword
    },
    timeout: <decimal>sapTimeoutSeconds
};

// Initialize SAP client
final sap:Client sapClient = check new (sapBaseUrl, sapClientConfig);

// Xero HTTP client configuration with OAuth2 Client Credentials
http:ClientConfiguration xeroClientConfig = {
    auth: {
        clientId: xeroClientId,
        clientSecret: xeroClientSecret,
        tokenUrl: "https://identity.xero.com/connect/token",
        scopes: ["accounting.settings", "accounting.transactions", "accounting.contacts", "accounting.journals.read", "accounting.reports.read", "accounting.attachments"]
    },
    timeout: <decimal>xeroTimeoutSeconds
};

// Initialize Xero HTTP client
final http:Client xeroClient = check new (xeroApiUrl, xeroClientConfig);
