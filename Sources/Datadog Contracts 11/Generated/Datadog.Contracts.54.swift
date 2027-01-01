import Coder_Macros
public import Datadog_Types
public import Datadog_Types_22
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Count: Count.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Count.Request.GetQuery
            ) async throws(Datadog.Failure) -> Datadog.SecurityAgentInvestigationCountsResponse
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Count: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Count.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/security_agent/investigations/count"
        HTTP.Query.form(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Count.Request.GetQuery.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Count {
    public enum Request {}
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Count.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var field: DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Count.Request.GetQuery.Field
        @Named("filter[title]")
        public var filterTitle: String?
        @Named("filter[from]")
        public var filterFrom: String?
        @Named("filter[to]")
        public var filterTo: String?
        @Named("filter[verdict]")
        public var filterVerdict: String?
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

        public init(
            field: DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Count.Request.GetQuery.Field,
            filterTitle: String? = nil,
            filterFrom: String? = nil,
            filterTo: String? = nil,
            filterVerdict: String? = nil,
            filterRuleId: String? = nil,
            filterRuleType: String? = nil,
            filterSignalSeverity: String? = nil,
            filterSignalSource: String? = nil,
            filterTags: String? = nil,
            filterEntity: String? = nil
        ) {
            self.field = field
            self.filterTitle = filterTitle
            self.filterFrom = filterFrom
            self.filterTo = filterTo
            self.filterVerdict = filterVerdict
            self.filterRuleId = filterRuleId
            self.filterRuleType = filterRuleType
            self.filterSignalSeverity = filterSignalSeverity
            self.filterSignalSource = filterSignalSource
            self.filterTags = filterTags
            self.filterEntity = filterEntity
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Count.Request.GetQuery.Field {
    public var description: String { rawValue }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations.Count.Request.GetQuery {
    public enum Field: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case verdict
        case ruleType = "rule_type"
        case signalSource = "signal_source"
        case entity
    }
}
