// SAP S4HANA connection configuration
configurable string sapBaseUrl = ?;
configurable string sapUsername = ?;
configurable string sapPassword = ?;
configurable int sapTimeoutSeconds = 30;

// Xero Accounting API configuration
configurable string xeroApiUrl = "https://api.xero.com/api.xro/2.0";
configurable string xeroClientId = ?;
configurable string xeroClientSecret = ?;
configurable string xeroTenantId = ?;
configurable int xeroTimeoutSeconds = 30;
