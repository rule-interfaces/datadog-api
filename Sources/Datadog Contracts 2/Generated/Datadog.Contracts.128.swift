public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_20
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts2.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Datasets: Datasets.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.DatasetResponseMulti
            func create(_ request: DatadogContracts2.V2.Datasets.Request.Create) async throws(Datadog.Failure) -> Datadog.DatasetResponseSingle
            func get(datasetId: String) async throws(Datadog.Failure) -> Datadog.DatasetResponseSingle
            func replace(datasetId: String, _ request: DatadogContracts2.V2.Datasets.Request.Replace) async throws(Datadog.Failure) -> Datadog.DatasetResponseSingle
            func delete(datasetId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts2.V2.Datasets: HTTP.Interface {}

extension DatadogContracts2.V2.Datasets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/datasets"
    }
}

extension DatadogContracts2.V2.Datasets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/datasets"
        HTTP.Body.json(DatadogContracts2.V2.Datasets.Request.Create.self)
    }
}

extension DatadogContracts2.V2.Datasets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/datasets"
        \.datasetId
    }
}

extension DatadogContracts2.V2.Datasets.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/datasets"
        \.datasetId
        HTTP.Body.json(DatadogContracts2.V2.Datasets.Request.Replace.self)
    }
}

extension DatadogContracts2.V2.Datasets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/datasets"
        \.datasetId
    }
}

extension DatadogContracts2.V2.Datasets {
    public enum Request {}
}

extension DatadogContracts2.V2.Datasets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DatasetRequest

        public init(data: Datadog.DatasetRequest) {
            self.data = data
        }
    }
}

extension DatadogContracts2.V2.Datasets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DatasetRequest

        public init(data: Datadog.DatasetRequest) {
            self.data = data
        }
    }
}
