// Sales Order record type
public type SalesOrder record {
    string SalesOrder?;
    string SalesOrderType?;
    string SoldToParty?;
    string CreationDate?;
    string NetAmount?;
    string TransactionCurrency?;
    string SalesOrderDate?;
    string SalesOrganization?;
    string DistributionChannel?;
    string Division?;
};

// Response wrapper for OData
public type SalesOrderResponse record {
    SalesOrderResults d?;
};

public type SalesOrderResults record {
    SalesOrder[] results?;
};

// Error response type
public type ErrorResponse record {
    string message;
    string 'error?;
};

// Xero Account record type
public type XeroAccount record {
    string AccountID?;
    string Code?;
    string Name?;
    string Type?;
    string BankAccountNumber?;
    string Status?;
    string Description?;
    string BankAccountType?;
    string CurrencyCode?;
    string TaxType?;  // Changed from decimal to string
    boolean EnablePaymentsToAccount?;
    boolean ShowInExpenseClaims?;
    string Class?;
    string SystemAccount?;
    string ReportingCode?;
    string ReportingCodeName?;
    boolean HasAttachments?;
    string UpdatedDateUTC?;
    boolean AddToWatchlist?;
};

// Xero API response wrapper
public type XeroAccountsResponse record {
    string Id?;
    string Status?;
    string ProviderName?;
    string DateTimeUTC?;
    XeroAccount[] Accounts?;
};
