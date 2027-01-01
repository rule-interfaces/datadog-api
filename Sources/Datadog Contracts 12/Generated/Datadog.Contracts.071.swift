import Coder_Macros
public import Datadog_Types
public import Datadog_Types_23
public import Datadog_Types_24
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

extension DatadogContracts12.V2.Synthetics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Downtimes: Downtimes.Interface, Sendable {
        public protocol Interface {
            var tests: DatadogContracts12.V2.Synthetics.Downtimes.Tests { get }
            func list(_ query: DatadogContracts12.V2.Synthetics.Downtimes.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.SyntheticsDowntimesResponse
            func create(_ request: DatadogContracts12.V2.Synthetics.Downtimes.Request.Create) async throws(Datadog.Failure) -> Datadog.SyntheticsDowntimeResponse
            func get(downtimeId: String) async throws(Datadog.Failure) -> Datadog.SyntheticsDowntimeResponse
            func replace(downtimeId: String, _ request: DatadogContracts12.V2.Synthetics.Downtimes.Request.Replace) async throws(Datadog.Failure) -> Datadog.SyntheticsDowntimeResponse
            func delete(downtimeId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts12.V2.Synthetics.Downtimes: HTTP.Interface {}

extension DatadogContracts12.V2.Synthetics.Downtimes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/synthetics/downtimes"
        HTTP.Query.form(DatadogContracts12.V2.Synthetics.Downtimes.Request.ListQuery.self)
    }
}

extension DatadogContracts12.V2.Synthetics.Downtimes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/synthetics/downtimes"
        HTTP.Body.json(DatadogContracts12.V2.Synthetics.Downtimes.Request.Create.self)
    }
}

extension DatadogContracts12.V2.Synthetics.Downtimes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/synthetics/downtimes"
        \.downtimeId
    }
}

extension DatadogContracts12.V2.Synthetics.Downtimes.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/synthetics/downtimes"
        \.downtimeId
        HTTP.Body.json(DatadogContracts12.V2.Synthetics.Downtimes.Request.Replace.self)
    }
}

extension DatadogContracts12.V2.Synthetics.Downtimes.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/synthetics/downtimes"
        \.downtimeId
    }
}

extension DatadogContracts12.V2.Synthetics.Downtimes {
    public enum Request {}
}

extension DatadogContracts12.V2.Synthetics.Downtimes.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[test_ids]")
        public var filterTestIds: String?
        @Named("filter[active]")
        public var filterActive: String?

        public init(filterTestIds: String? = nil, filterActive: String? = nil) {
            self.filterTestIds = filterTestIds
            self.filterActive = filterActive
        }
    }
}

extension DatadogContracts12.V2.Synthetics.Downtimes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SyntheticsDowntimeDataRequest

        public init(data: Datadog.SyntheticsDowntimeDataRequest) {
            self.data = data
        }
    }
}

extension DatadogContracts12.V2.Synthetics.Downtimes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SyntheticsDowntimeDataRequest

        public init(data: Datadog.SyntheticsDowntimeDataRequest) {
            self.data = data
        }
    }
}
