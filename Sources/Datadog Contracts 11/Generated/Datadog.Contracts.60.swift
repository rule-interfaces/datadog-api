import Coder_Macros
public import Datadog_Types
public import Datadog_Types_14
public import Datadog_Types_19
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

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Skills: Skills.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Skills.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.SecurityAgentSkillListResponse
            func create(_ request: DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Skills.Request.Create) async throws(Datadog.Failure) -> Datadog.SecurityAgentSkillResponse
            func get(knowledgeId: String) async throws(Datadog.Failure) -> Datadog.SecurityAgentSkillResponse
            func replace(
                knowledgeId: String,
                _ request: DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Skills.Request.Replace
            ) async throws(Datadog.Failure) -> Datadog.SecurityAgentSkillResponse
            func delete(knowledgeId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Skills: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Skills.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/security_agent/skills"
        HTTP.Query.form(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Skills.Request.ListQuery.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Skills.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/security_agent/skills"
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Skills.Request.Create.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Skills.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/security_agent/skills"
        \.knowledgeId
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Skills.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/security_monitoring/security_agent/skills"
        \.knowledgeId
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Skills.Request.Replace.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Skills.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/security_monitoring/security_agent/skills"
        \.knowledgeId
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Skills {
    public enum Request {}
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Skills.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[status]")
        public var filterStatus: DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Skills.Request.ListQuery.FilterStatus?
        @Named("page[number]")
        public var pageNumber: Int64?
        @Named("page[size]")
        public var pageSize: Int64?

        public init(filterStatus: DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Skills.Request.ListQuery.FilterStatus? = nil, pageNumber: Int64? = nil, pageSize: Int64? = nil) {
            self.filterStatus = filterStatus
            self.pageNumber = pageNumber
            self.pageSize = pageSize
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Skills.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityAgentSkillCreateData

        public init(data: Datadog.SecurityAgentSkillCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Skills.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityAgentSkillUpdateData

        public init(data: Datadog.SecurityAgentSkillUpdateData) {
            self.data = data
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Skills.Request.ListQuery.FilterStatus {
    public var description: String { rawValue }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Skills.Request.ListQuery {
    public enum FilterStatus: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case enabled
        case disabled
    }
}
