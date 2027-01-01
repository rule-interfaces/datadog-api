public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_14
public import Datadog_Types_19
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SituationalKnowledge: SituationalKnowledge.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.Request.ListQuery
            ) async throws(Datadog.Failure) -> Datadog.SecurityAgentSituationalKnowledgeListResponse
            func create(
                _ request: DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.SecurityAgentSituationalKnowledgeResponse
            func get(knowledgeId: String) async throws(Datadog.Failure) -> Datadog.SecurityAgentSituationalKnowledgeResponse
            func replace(
                knowledgeId: String,
                _ request: DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.Request.Replace
            ) async throws(Datadog.Failure) -> Datadog.SecurityAgentSituationalKnowledgeResponse
            func delete(knowledgeId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/security_agent/situational_knowledge"
        HTTP.Query.form(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.Request.ListQuery.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/security_agent/situational_knowledge"
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.Request.Create.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/security_agent/situational_knowledge"
        \.knowledgeId
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/security_monitoring/security_agent/situational_knowledge"
        \.knowledgeId
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.Request.Replace.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/security_monitoring/security_agent/situational_knowledge"
        \.knowledgeId
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge {
    public enum Request {}
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[query]")
        public var filterQuery: String?
        @Named("filter[status]")
        public var filterStatus: DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.Request.ListQuery.FilterStatus?
        @Named("filter[id]")
        public var filterId: [String]?
        @Named("filter[author_uuid]")
        public var filterAuthorUuid: [String]?
        @Named("filter[expires_before]")
        public var filterExpiresBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("filter[expires_after]")
        public var filterExpiresAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sort: String?
        @Named("page[number]")
        public var pageNumber: Int64?
        @Named("page[size]")
        public var pageSize: Int64?

        public init(
            filterQuery: String? = nil,
            filterStatus: DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.Request.ListQuery.FilterStatus? = nil,
            filterId: [String]? = nil,
            filterAuthorUuid: [String]? = nil,
            filterExpiresBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            filterExpiresAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sort: String? = nil,
            pageNumber: Int64? = nil,
            pageSize: Int64? = nil
        ) {
            self.filterQuery = filterQuery
            self.filterStatus = filterStatus
            self.filterId = filterId
            self.filterAuthorUuid = filterAuthorUuid
            self.filterExpiresBefore = filterExpiresBefore
            self.filterExpiresAfter = filterExpiresAfter
            self.sort = sort
            self.pageNumber = pageNumber
            self.pageSize = pageSize
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityAgentSituationalKnowledgeCreateData

        public init(data: Datadog.SecurityAgentSituationalKnowledgeCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityAgentSituationalKnowledgeUpdateData

        public init(data: Datadog.SecurityAgentSituationalKnowledgeUpdateData) {
            self.data = data
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.Request.ListQuery.FilterStatus {
    public var description: String { rawValue }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge.Request.ListQuery {
    public enum FilterStatus: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case enabled
        case disabled
    }
}
