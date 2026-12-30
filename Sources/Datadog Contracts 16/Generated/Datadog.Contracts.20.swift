import Coder_Macros
public import Datadog_Types
public import Datadog_Types_21
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts16.V2.PostureManagement {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Findings: Findings.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts16.V2.PostureManagement.Findings.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ListFindingsResponse
            func get(findingId: String, _ query: DatadogContracts16.V2.PostureManagement.Findings.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.GetFindingResponse
        }
    }
}

extension DatadogContracts16.V2.PostureManagement.Findings: HTTP.Interface {}

extension DatadogContracts16.V2.PostureManagement.Findings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/posture_management/findings"
        HTTP.Query.form(DatadogContracts16.V2.PostureManagement.Findings.Request.ListQuery.self)
    }
}

extension DatadogContracts16.V2.PostureManagement.Findings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/posture_management/findings"
        \.findingId
        HTTP.Query.form(DatadogContracts16.V2.PostureManagement.Findings.Request.GetQuery.self)
    }
}

extension DatadogContracts16.V2.PostureManagement.Findings {
    public enum Request {}
}

extension DatadogContracts16.V2.PostureManagement.Findings.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[limit]")
        public var pageLimit: Int64?
        public var snapshotTimestamp: Int64?
        @Named("page[cursor]")
        public var pageCursor: String?
        @Named("filter[tags]")
        public var filterTags: String?
        @Named("filter[evaluation_changed_at]")
        public var filterEvaluationChangedAt: String?
        @Named("filter[muted]")
        public var filterMuted: Bool?
        @Named("filter[rule_id]")
        public var filterRuleId: String?
        @Named("filter[rule_name]")
        public var filterRuleName: String?
        @Named("filter[resource_type]")
        public var filterResourceType: String?
        @Named("filter[@resource_id]")
        public var filterResourceId: String?
        @Named("filter[discovery_timestamp]")
        public var filterDiscoveryTimestamp: String?
        @Named("filter[evaluation]")
        public var filterEvaluation: DatadogContracts16.V2.PostureManagement.Findings.Request.ListQuery.FilterEvaluation?
        @Named("filter[status]")
        public var filterStatus: DatadogContracts16.V2.PostureManagement.Findings.Request.ListQuery.FilterStatus?
        @Named("filter[vulnerability_type]")
        public var filterVulnerabilityType: [DatadogContracts16.V2.PostureManagement.Findings.Request.ListQuery.FilterVulnerabilityType]?
        public var detailedFindings: Bool?

        public init(
            pageLimit: Int64? = nil,
            snapshotTimestamp: Int64? = nil,
            pageCursor: String? = nil,
            filterTags: String? = nil,
            filterEvaluationChangedAt: String? = nil,
            filterMuted: Bool? = nil,
            filterRuleId: String? = nil,
            filterRuleName: String? = nil,
            filterResourceType: String? = nil,
            filterResourceId: String? = nil,
            filterDiscoveryTimestamp: String? = nil,
            filterEvaluation: DatadogContracts16.V2.PostureManagement.Findings.Request.ListQuery.FilterEvaluation? = nil,
            filterStatus: DatadogContracts16.V2.PostureManagement.Findings.Request.ListQuery.FilterStatus? = nil,
            filterVulnerabilityType: [DatadogContracts16.V2.PostureManagement.Findings.Request.ListQuery.FilterVulnerabilityType]? = nil,
            detailedFindings: Bool? = nil
        ) {
            self.pageLimit = pageLimit
            self.snapshotTimestamp = snapshotTimestamp
            self.pageCursor = pageCursor
            self.filterTags = filterTags
            self.filterEvaluationChangedAt = filterEvaluationChangedAt
            self.filterMuted = filterMuted
            self.filterRuleId = filterRuleId
            self.filterRuleName = filterRuleName
            self.filterResourceType = filterResourceType
            self.filterResourceId = filterResourceId
            self.filterDiscoveryTimestamp = filterDiscoveryTimestamp
            self.filterEvaluation = filterEvaluation
            self.filterStatus = filterStatus
            self.filterVulnerabilityType = filterVulnerabilityType
            self.detailedFindings = detailedFindings
        }
    }
}

extension DatadogContracts16.V2.PostureManagement.Findings.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var snapshotTimestamp: Int64?

        public init(snapshotTimestamp: Int64? = nil) {
            self.snapshotTimestamp = snapshotTimestamp
        }
    }
}

extension DatadogContracts16.V2.PostureManagement.Findings.Request.ListQuery.FilterEvaluation {
    public var description: String { rawValue }
}

extension DatadogContracts16.V2.PostureManagement.Findings.Request.ListQuery.FilterStatus {
    public var description: String { rawValue }
}

extension DatadogContracts16.V2.PostureManagement.Findings.Request.ListQuery.FilterVulnerabilityType {
    public var description: String { rawValue }
}

extension DatadogContracts16.V2.PostureManagement.Findings.Request.ListQuery {
    public enum FilterEvaluation: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case pass
        case fail
    }
}

extension DatadogContracts16.V2.PostureManagement.Findings.Request.ListQuery {
    public enum FilterStatus: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case info
    }
}

extension DatadogContracts16.V2.PostureManagement.Findings.Request.ListQuery {
    public enum FilterVulnerabilityType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case misconfiguration
        case attackPath = "attack_path"
        case identityRisk = "identity_risk"
        case apiSecurity = "api_security"
    }
}
