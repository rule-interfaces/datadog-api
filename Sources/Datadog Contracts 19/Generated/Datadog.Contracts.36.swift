public import Datadog_Types
public import Datadog_Types_19
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts19.V2.Spans.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts19.V2.Spans.Events.Search.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.SpansListResponse
        }
    }
}

extension DatadogContracts19.V2.Spans.Events.Search: HTTP.Interface {}

extension DatadogContracts19.V2.Spans.Events.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/spans/events/search"
        HTTP.Body.json(DatadogContracts19.V2.Spans.Events.Search.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts19.V2.Spans.Events.Search {
    public enum RequestValues {}
}

extension DatadogContracts19.V2.Spans.Events.Search.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SpansListRequestData?

        public init(data: Datadog.SpansListRequestData? = nil) {
            self.data = data
        }
    }
}
