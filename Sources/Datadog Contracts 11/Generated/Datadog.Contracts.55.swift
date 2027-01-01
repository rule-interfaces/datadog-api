import Coder_Macros
public import Datadog_Types
public import Datadog_Types_14
public import Datadog_Types_22
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Investigations: Investigations.Interface, Sendable {
        public protocol Interface {
            var count: DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Count { get }
            func list(
                _ query: DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Request.ListQuery
            ) async throws(Datadog.Failure)
                -> HTTP.Reply.Message<DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Reply.ListHeaders, Datadog.SecurityAgentInvestigationsListResponse>
            func create(
                _ request: DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Request.Create
            ) async throws(Datadog.Failure) -> HTTP.Reply.Message<DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Reply.CreateHeaders, Datadog.SecurityAgentInvestigationResponse>
            func get(
                investigationId: String,
                _ query: DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Request.GetQuery
            ) async throws(Datadog.Failure) -> HTTP.Reply.Message<DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Reply.GetHeaders, Datadog.SecurityAgentInvestigationResponse>
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/security_agent/investigations"
        HTTP.Query.form(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Reply.ListHeaders>,
                HTTP.Reply.JSON<Datadog.SecurityAgentInvestigationsListResponse.Codec>
            >,
            Datadog.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Reply.ListHeaders.self),
                HTTP.Reply.JSON(Datadog.SecurityAgentInvestigationsListResponse.coder)
            ),
            or: Datadog.Failure.refusal
        )
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/security_agent/investigations"
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Datadog.SecurityAgentInvestigationResponse.Codec>
            >,
            Datadog.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Datadog.SecurityAgentInvestigationResponse.coder)
            ),
            or: Datadog.Failure.refusal
        )
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/security_monitoring/security_agent/investigations/count")
        "api/v2/security_monitoring/security_agent/investigations"
        \.investigationId
        HTTP.Query.form(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Reply.GetHeaders>,
                HTTP.Reply.JSON<Datadog.SecurityAgentInvestigationResponse.Codec>
            >,
            Datadog.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Datadog.SecurityAgentInvestigationResponse.coder)
            ),
            or: Datadog.Failure.refusal
        )
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations {
    public enum Request {}
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[signal_id]")
        public var filterSignalId: String?
        @Named("filter[title]")
        public var filterTitle: String?
        @Named("filter[from]")
        public var filterFrom: String?
        @Named("filter[to]")
        public var filterTo: String?
        @Named("filter[verdict]")
        public var filterVerdict: String?
        @Named("filter[state]")
        public var filterState: String?
        @Named("filter[rule_id]")
        public var filterRuleId: String?
        @Named("filter[rule_type]")
        public var filterRuleType: String?
        @Named("filter[signal_severity]")
        public var filterSignalSeverity: String?
        @Named("filter[signal_source]")
        public var filterSignalSource: String?
        @Named("filter[tags]")
        public var filterTags: String?
        @Named("filter[entity]")
        public var filterEntity: String?
        public var sort: String?
        @Named("page[number]")
        public var pageNumber: Int64?
        @Named("page[size]")
        public var pageSize: Int64?

        public init(
            filterSignalId: String? = nil,
            filterTitle: String? = nil,
            filterFrom: String? = nil,
            filterTo: String? = nil,
            filterVerdict: String? = nil,
            filterState: String? = nil,
            filterRuleId: String? = nil,
            filterRuleType: String? = nil,
            filterSignalSeverity: String? = nil,
            filterSignalSource: String? = nil,
            filterTags: String? = nil,
            filterEntity: String? = nil,
            sort: String? = nil,
            pageNumber: Int64? = nil,
            pageSize: Int64? = nil
        ) {
            self.filterSignalId = filterSignalId
            self.filterTitle = filterTitle
            self.filterFrom = filterFrom
            self.filterTo = filterTo
            self.filterVerdict = filterVerdict
            self.filterState = filterState
            self.filterRuleId = filterRuleId
            self.filterRuleType = filterRuleType
            self.filterSignalSeverity = filterSignalSeverity
            self.filterSignalSource = filterSignalSource
            self.filterTags = filterTags
            self.filterEntity = filterEntity
            self.sort = sort
            self.pageNumber = pageNumber
            self.pageSize = pageSize
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityAgentInvestigationCreateData

        public init(data: Datadog.SecurityAgentInvestigationCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("fields[investigations]")
        public var fieldsInvestigations: Datadog.Joined<DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Request.GetQuery.FieldsInvestigations>?

        public init(fieldsInvestigations: Datadog.Joined<DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Request.GetQuery.FieldsInvestigations>? = nil) {
            self.fieldsInvestigations = fieldsInvestigations
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations {
    public enum Reply {}
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var retryAfter: Int64?

        public init(retryAfter: Int64? = nil) {
            self.retryAfter = retryAfter
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var retryAfter: Int64?

        public init(retryAfter: Int64? = nil) {
            self.retryAfter = retryAfter
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Reply {
    public struct GetHeaders: Hashable, HTTP.Header.Record {
        public var retryAfter: Int64?

        public init(retryAfter: Int64? = nil) {
            self.retryAfter = retryAfter
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Reply.ListHeaders {
    public static var names: [String] { ["Retry-After"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(retryAfter: values.retryAfter)
    }

    public var values: Values { .init(retryAfter: retryAfter) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Reply.ListHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("Retry-After")
        public var retryAfter: Int64?

        public init(retryAfter: Int64? = nil) {
            self.retryAfter = retryAfter
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Reply.CreateHeaders {
    public static var names: [String] { ["Retry-After"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(retryAfter: values.retryAfter)
    }

    public var values: Values { .init(retryAfter: retryAfter) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Reply.CreateHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("Retry-After")
        public var retryAfter: Int64?

        public init(retryAfter: Int64? = nil) {
            self.retryAfter = retryAfter
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Request.GetQuery.FieldsInvestigations {
    public var description: String { rawValue }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Request.GetQuery {
    public enum FieldsInvestigations: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case signalId = "signal_id"
        case ruleId = "rule_id"
        case state
        case verdict
        case verdictCategory = "verdict_category"
        case conclusion
        case verdictReasoning = "verdict_reasoning"
        case signal
        case signalOccurrences = "signal_occurrences"
        case keyEntities = "key_entities"
        case keyEvidence = "key_evidence"
        case steps
        case stepDetails = "step_details"
        case processLineage = "process_lineage"
        case contextKnowledge = "context_knowledge"
        case responseSuggestions = "response_suggestions"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Reply.GetHeaders {
    public static var names: [String] { ["Retry-After"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(retryAfter: values.retryAfter)
    }

    public var values: Values { .init(retryAfter: retryAfter) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Reply.GetHeaders {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {
        @Named("Retry-After")
        public var retryAfter: Int64?

        public init(retryAfter: Int64? = nil) {
            self.retryAfter = retryAfter
        }
    }
}
