public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_19
public import Datadog_Types_20
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts2.V2.CloudSecurityManagement {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomFrameworks: CustomFrameworks.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts2.V2.CloudSecurityManagement.CustomFrameworks.Request.Create) async throws(Datadog.Failure) -> Datadog.CreateCustomFrameworkResponse
            func get(handle: String, version: String) async throws(Datadog.Failure) -> Datadog.GetCustomFrameworkResponse
            func replace(
                handle: String,
                version: String,
                _ request: DatadogContracts2.V2.CloudSecurityManagement.CustomFrameworks.Request.Replace
            ) async throws(Datadog.Failure) -> Datadog.UpdateCustomFrameworkResponse
            func delete(handle: String, version: String) async throws(Datadog.Failure) -> Datadog.DeleteCustomFrameworkResponse
        }
    }
}

extension DatadogContracts2.V2.CloudSecurityManagement.CustomFrameworks: HTTP.Interface {}

extension DatadogContracts2.V2.CloudSecurityManagement.CustomFrameworks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cloud_security_management/custom_frameworks"
        HTTP.Body.json(DatadogContracts2.V2.CloudSecurityManagement.CustomFrameworks.Request.Create.self)
    }
}

extension DatadogContracts2.V2.CloudSecurityManagement.CustomFrameworks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cloud_security_management/custom_frameworks"
        \.handle
        \.version
    }
}

extension DatadogContracts2.V2.CloudSecurityManagement.CustomFrameworks.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/cloud_security_management/custom_frameworks"
        \.handle
        \.version
        HTTP.Body.json(DatadogContracts2.V2.CloudSecurityManagement.CustomFrameworks.Request.Replace.self)
    }
}

extension DatadogContracts2.V2.CloudSecurityManagement.CustomFrameworks.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/cloud_security_management/custom_frameworks"
        \.handle
        \.version
    }
}

extension DatadogContracts2.V2.CloudSecurityManagement.CustomFrameworks {
    public enum Request {}
}

extension DatadogContracts2.V2.CloudSecurityManagement.CustomFrameworks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CustomFrameworkData

        public init(data: Datadog.CustomFrameworkData) {
            self.data = data
        }
    }
}

extension DatadogContracts2.V2.CloudSecurityManagement.CustomFrameworks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CustomFrameworkData

        public init(data: Datadog.CustomFrameworkData) {
            self.data = data
        }
    }
}
