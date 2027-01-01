import Coder_Macros
public import Datadog_Types
public import Datadog_Types_14
public import Datadog_Types_22
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts11.V2.SecurityMonitoring.Configuration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Suppressions: Suppressions.Interface, Sendable {
        public protocol Interface {
            var rules: DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Rules { get }
            var validation: DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Validation { get }
            var versionHistory: DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.VersionHistory { get }
            func list(
                _ query: DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Request.ListQuery
            ) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringPaginatedSuppressionsResponse
            func create(_ request: DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Request.Create) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringSuppressionResponse
            func get(suppressionId: String) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringSuppressionResponse
            func update(
                suppressionId: String,
                _ request: DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringSuppressionResponse
            func delete(suppressionId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/configuration/suppressions"
        HTTP.Query.form(DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Request.ListQuery.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/configuration/suppressions"
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Request.Create.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/configuration/suppressions"
        \.suppressionId
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/security_monitoring/configuration/suppressions"
        \.suppressionId
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Request.Update.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/security_monitoring/configuration/suppressions"
        \.suppressionId
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions {
    public enum Request {}
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var query: String?
        public var sort: String?
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?

        public init(query: String? = nil, sort: String? = nil, pageSize: Int64? = nil, pageNumber: Int64? = nil) {
            self.query = query
            self.sort = sort
            self.pageSize = pageSize
            self.pageNumber = pageNumber
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringSuppressionCreateData

        public init(data: Datadog.SecurityMonitoringSuppressionCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringSuppressionUpdateData

        public init(data: Datadog.SecurityMonitoringSuppressionUpdateData) {
            self.data = data
        }
    }
}
