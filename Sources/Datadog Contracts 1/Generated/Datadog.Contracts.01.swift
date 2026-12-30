public import Datadog_Types
public import Datadog_Types_22
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts1.V2.Security.ApplicationSecurity {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DataScanners: DataScanners.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.ApplicationSecurityDataScannersResponse
            func create(_ request: DatadogContracts1.V2.Security.ApplicationSecurity.DataScanners.Request.Create) async throws(Datadog.Failure) -> Datadog.ApplicationSecurityDataScannerResponse
            func get(scannerId: String) async throws(Datadog.Failure) -> Datadog.ApplicationSecurityDataScannerResponse
            func replace(
                scannerId: String,
                _ request: DatadogContracts1.V2.Security.ApplicationSecurity.DataScanners.Request.Replace
            ) async throws(Datadog.Failure) -> Datadog.ApplicationSecurityDataScannerResponse
            func delete(scannerId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts1.V2.Security.ApplicationSecurity.DataScanners: HTTP.Interface {}

extension DatadogContracts1.V2.Security.ApplicationSecurity.DataScanners.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security/application_security/data_scanners"
    }
}

extension DatadogContracts1.V2.Security.ApplicationSecurity.DataScanners.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security/application_security/data_scanners"
        HTTP.Body.json(DatadogContracts1.V2.Security.ApplicationSecurity.DataScanners.Request.Create.self)
    }
}

extension DatadogContracts1.V2.Security.ApplicationSecurity.DataScanners.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security/application_security/data_scanners"
        \.scannerId
    }
}

extension DatadogContracts1.V2.Security.ApplicationSecurity.DataScanners.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/security/application_security/data_scanners"
        \.scannerId
        HTTP.Body.json(DatadogContracts1.V2.Security.ApplicationSecurity.DataScanners.Request.Replace.self)
    }
}

extension DatadogContracts1.V2.Security.ApplicationSecurity.DataScanners.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/security/application_security/data_scanners"
        \.scannerId
    }
}

extension DatadogContracts1.V2.Security.ApplicationSecurity.DataScanners {
    public enum Request {}
}

extension DatadogContracts1.V2.Security.ApplicationSecurity.DataScanners.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ApplicationSecurityDataScannerCreateData

        public init(data: Datadog.ApplicationSecurityDataScannerCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts1.V2.Security.ApplicationSecurity.DataScanners.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ApplicationSecurityDataScannerUpdateData

        public init(data: Datadog.ApplicationSecurityDataScannerUpdateData) {
            self.data = data
        }
    }
}
