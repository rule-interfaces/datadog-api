public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_23
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts9.V2.Fleet {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Agents: Agents.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts9.V2.Fleet.Agents.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.FleetAgentsV2Response
            func get(agentKey: String, _ query: DatadogContracts9.V2.Fleet.Agents.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.FleetAgentDetailV2Response
        }
    }
}

extension DatadogContracts9.V2.Fleet.Agents: HTTP.Interface {}

extension DatadogContracts9.V2.Fleet.Agents.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/fleet/agents"
        HTTP.Query.form(DatadogContracts9.V2.Fleet.Agents.Request.ListQuery.self)
    }
}

extension DatadogContracts9.V2.Fleet.Agents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/fleet/agents"
        \.agentKey
        HTTP.Query.form(DatadogContracts9.V2.Fleet.Agents.Request.GetQuery.self)
    }
}

extension DatadogContracts9.V2.Fleet.Agents {
    public enum Request {}
}

extension DatadogContracts9.V2.Fleet.Agents.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var pageNumber: Int64?
        public var pageSize: Int64?
        public var filter: String?
        public var tags: String?
        public var sortAttribute: String?
        public var sortDescending: Bool?

        public init(pageNumber: Int64? = nil, pageSize: Int64? = nil, filter: String? = nil, tags: String? = nil, sortAttribute: String? = nil, sortDescending: Bool? = nil) {
            self.pageNumber = pageNumber
            self.pageSize = pageSize
            self.filter = filter
            self.tags = tags
            self.sortAttribute = sortAttribute
            self.sortDescending = sortDescending
        }
    }
}

extension DatadogContracts9.V2.Fleet.Agents.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}
