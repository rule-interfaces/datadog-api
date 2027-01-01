import Coder_Macros
public import Datadog_Types
public import Datadog_Types_14
public import Datadog_Types_22
public import Datadog_Types_23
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

extension DatadogContracts11.V2.SecurityMonitoring {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Datasets: Datasets.Interface, Sendable {
        public protocol Interface {
            var dependencies: DatadogContracts11.V2.SecurityMonitoring.Datasets.Dependencies { get }
            var version: DatadogContracts11.V2.SecurityMonitoring.Datasets.Version { get }
            var versionHistory: DatadogContracts11.V2.SecurityMonitoring.Datasets.VersionHistory { get }
            func list(_ query: DatadogContracts11.V2.SecurityMonitoring.Datasets.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringDatasetsListResponse
            func create(_ request: DatadogContracts11.V2.SecurityMonitoring.Datasets.Request.Create) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringDatasetCreateResponse
            func get(datasetId: String) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringDatasetResponse
            func update(datasetId: String, _ request: DatadogContracts11.V2.SecurityMonitoring.Datasets.Request.Update) async throws(Datadog.Failure)
            func delete(datasetId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Datasets: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.Datasets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/datasets"
        HTTP.Query.form(DatadogContracts11.V2.SecurityMonitoring.Datasets.Request.ListQuery.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Datasets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/datasets"
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.Datasets.Request.Create.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Datasets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/datasets"
        \.datasetId
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Datasets.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/security_monitoring/datasets"
        \.datasetId
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.Datasets.Request.Update.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Datasets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/security_monitoring/datasets"
        \.datasetId
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Datasets {
    public enum Request {}
}

extension DatadogContracts11.V2.SecurityMonitoring.Datasets.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?
        public var sort: String?
        @Named("filter[query]")
        public var filterQuery: String?

        public init(pageSize: Int64? = nil, pageNumber: Int64? = nil, sort: String? = nil, filterQuery: String? = nil) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
            self.sort = sort
            self.filterQuery = filterQuery
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Datasets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringDatasetCreateData

        public init(data: Datadog.SecurityMonitoringDatasetCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Datasets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringDatasetUpdateData

        public init(data: Datadog.SecurityMonitoringDatasetUpdateData) {
            self.data = data
        }
    }
}
