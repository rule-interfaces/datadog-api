public import Datadog_Types
public import Datadog_Types_3
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts22.V1.Graph {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Snapshot: Snapshot.Interface, Sendable {
        public protocol Interface {
            func get(_ query: DatadogContracts22.V1.Graph.Snapshot.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.GraphSnapshot
        }
    }
}

extension DatadogContracts22.V1.Graph.Snapshot: HTTP.Interface {}

extension DatadogContracts22.V1.Graph.Snapshot.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/graph/snapshot"
        HTTP.Query.form(DatadogContracts22.V1.Graph.Snapshot.Request.GetQuery.self)
    }
}

extension DatadogContracts22.V1.Graph.Snapshot {
    public enum Request {}
}

extension DatadogContracts22.V1.Graph.Snapshot.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var start: Int64
        public var end: Int64
        public var metricQuery: String?
        public var eventQuery: String?
        public var graphDef: String?
        public var title: String?
        public var height: Int64?
        public var width: Int64?

        public init(start: Int64, end: Int64, metricQuery: String? = nil, eventQuery: String? = nil, graphDef: String? = nil, title: String? = nil, height: Int64? = nil, width: Int64? = nil) {
            self.start = start
            self.end = end
            self.metricQuery = metricQuery
            self.eventQuery = eventQuery
            self.graphDef = graphDef
            self.title = title
            self.height = height
            self.width = width
        }
    }
}
