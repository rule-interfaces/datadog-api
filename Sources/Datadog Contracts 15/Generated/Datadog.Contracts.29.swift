public import Datadog_Types
public import Datadog_Types_19
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts15.V2.Network.Connections {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aggregate: Aggregate.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts15.V2.Network.Connections.Aggregate.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.SingleAggregatedConnectionResponseArray
        }
    }
}

extension DatadogContracts15.V2.Network.Connections.Aggregate: HTTP.Interface {}

extension DatadogContracts15.V2.Network.Connections.Aggregate.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/network/connections/aggregate"
        HTTP.Query.form(DatadogContracts15.V2.Network.Connections.Aggregate.Request.ListQuery.self)
    }
}

extension DatadogContracts15.V2.Network.Connections.Aggregate {
    public enum Request {}
}

extension DatadogContracts15.V2.Network.Connections.Aggregate.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var from: Int64?
        public var to: Int64?
        public var groupBy: String?
        public var tags: String?
        public var query: String?
        public var limit: Int32?

        public init(from: Int64? = nil, to: Int64? = nil, groupBy: String? = nil, tags: String? = nil, query: String? = nil, limit: Int32? = nil) {
            self.from = from
            self.to = to
            self.groupBy = groupBy
            self.tags = tags
            self.query = query
            self.limit = limit
        }
    }
}
