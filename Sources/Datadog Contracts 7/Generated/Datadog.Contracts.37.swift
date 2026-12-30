public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_23
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562

extension DatadogContracts7.V2.DeploymentGates.Evaluations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts7.V2.DeploymentGates.Evaluations.Rules.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.DeploymentGateRuleEvaluationsResponse
        }
    }
}

extension DatadogContracts7.V2.DeploymentGates.Evaluations.Rules: HTTP.Interface {}

extension DatadogContracts7.V2.DeploymentGates.Evaluations.Rules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/deployment_gates/evaluations/rules"
        HTTP.Query.form(DatadogContracts7.V2.DeploymentGates.Evaluations.Rules.Request.ListQuery.self)
    }
}

extension DatadogContracts7.V2.DeploymentGates.Evaluations.Rules {
    public enum Request {}
}

extension DatadogContracts7.V2.DeploymentGates.Evaluations.Rules.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[from]")
        public var filterFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("filter[to]")
        public var filterTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("filter[gate_evaluation_id]")
        public var filterGateEvaluationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("filter[evaluation_id]")
        public var filterEvaluationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("filter[gate_id]")
        public var filterGateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("filter[rule_id]")
        public var filterRuleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("filter[service]")
        public var filterService: [String]?
        @Named("filter[env]")
        public var filterEnv: [String]?
        @Named("filter[identifier]")
        public var filterIdentifier: [String]?
        @Named("filter[version]")
        public var filterVersion: [String]?
        @Named("filter[status]")
        public var filterStatus: [DatadogContracts7.V2.DeploymentGates.Evaluations.Rules.Request.ListQuery.FilterStatus]?
        @Named("filter[type]")
        public var filterType: [DatadogContracts7.V2.DeploymentGates.Evaluations.Rules.Request.ListQuery.FilterType]?
        @Named("filter[dry_run]")
        public var filterDryRun: Bool?
        @Named("filter[gate_dry_run]")
        public var filterGateDryRun: Bool?
        @Named("filter[name]")
        public var filterName: [String]?
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[cursor]")
        public var pageCursor: String?

        public init(
            filterFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            filterTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            filterGateEvaluationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            filterEvaluationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            filterGateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            filterRuleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            filterService: [String]? = nil,
            filterEnv: [String]? = nil,
            filterIdentifier: [String]? = nil,
            filterVersion: [String]? = nil,
            filterStatus: [DatadogContracts7.V2.DeploymentGates.Evaluations.Rules.Request.ListQuery.FilterStatus]? = nil,
            filterType: [DatadogContracts7.V2.DeploymentGates.Evaluations.Rules.Request.ListQuery.FilterType]? = nil,
            filterDryRun: Bool? = nil,
            filterGateDryRun: Bool? = nil,
            filterName: [String]? = nil,
            pageSize: Int64? = nil,
            pageCursor: String? = nil
        ) {
            self.filterFrom = filterFrom
            self.filterTo = filterTo
            self.filterGateEvaluationId = filterGateEvaluationId
            self.filterEvaluationId = filterEvaluationId
            self.filterGateId = filterGateId
            self.filterRuleId = filterRuleId
            self.filterService = filterService
            self.filterEnv = filterEnv
            self.filterIdentifier = filterIdentifier
            self.filterVersion = filterVersion
            self.filterStatus = filterStatus
            self.filterType = filterType
            self.filterDryRun = filterDryRun
            self.filterGateDryRun = filterGateDryRun
            self.filterName = filterName
            self.pageSize = pageSize
            self.pageCursor = pageCursor
        }
    }
}

extension DatadogContracts7.V2.DeploymentGates.Evaluations.Rules.Request.ListQuery.FilterStatus {
    public var description: String { rawValue }
}

extension DatadogContracts7.V2.DeploymentGates.Evaluations.Rules.Request.ListQuery.FilterType {
    public var description: String { rawValue }
}

extension DatadogContracts7.V2.DeploymentGates.Evaluations.Rules.Request.ListQuery {
    public enum FilterStatus: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
        case pass
        case fail
    }
}

extension DatadogContracts7.V2.DeploymentGates.Evaluations.Rules.Request.ListQuery {
    public enum FilterType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case monitor
        case faultyDeploymentDetection = "faulty_deployment_detection"
        case bitsDeploymentAnalysis = "bits_deployment_analysis"
    }
}
