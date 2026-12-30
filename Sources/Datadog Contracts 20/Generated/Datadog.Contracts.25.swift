public import Datadog_Types
public import Datadog_Types_19
public import Datadog_Types_22
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts20.V2.Synthetics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Suites: Suites.Interface, Sendable {
        public protocol Interface {
            var bulkDelete: DatadogContracts20.V2.Synthetics.Suites.BulkDelete { get }
            var search: DatadogContracts20.V2.Synthetics.Suites.Search { get }
            var jsonpatch: DatadogContracts20.V2.Synthetics.Suites.Jsonpatch { get }
            func create(_ request: DatadogContracts20.V2.Synthetics.Suites.Request.Create) async throws(Datadog.Failure) -> Datadog.SyntheticsSuiteResponse
            func get(publicId: String) async throws(Datadog.Failure) -> Datadog.SyntheticsSuiteResponse
            func replace(publicId: String, _ request: DatadogContracts20.V2.Synthetics.Suites.Request.Replace) async throws(Datadog.Failure) -> Datadog.SyntheticsSuiteResponse
        }
    }
}

extension DatadogContracts20.V2.Synthetics.Suites: HTTP.Interface {}

extension DatadogContracts20.V2.Synthetics.Suites.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/synthetics/suites"
        HTTP.Body.json(DatadogContracts20.V2.Synthetics.Suites.Request.Create.self)
    }
}

extension DatadogContracts20.V2.Synthetics.Suites.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/synthetics/suites/search")
        "api/v2/synthetics/suites"
        \.publicId
    }
}

extension DatadogContracts20.V2.Synthetics.Suites.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/synthetics/suites"
        \.publicId
        HTTP.Body.json(DatadogContracts20.V2.Synthetics.Suites.Request.Replace.self)
    }
}

extension DatadogContracts20.V2.Synthetics.Suites {
    public enum Request {}
}

extension DatadogContracts20.V2.Synthetics.Suites.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SuiteCreateEdit

        public init(data: Datadog.SuiteCreateEdit) {
            self.data = data
        }
    }
}

extension DatadogContracts20.V2.Synthetics.Suites.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SuiteCreateEdit

        public init(data: Datadog.SuiteCreateEdit) {
            self.data = data
        }
    }
}
