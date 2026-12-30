public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_16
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

extension DatadogContracts7.V2.DeploymentGates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Evaluations: Evaluations.Interface, Sendable {
        public protocol Interface {
            var rules: DatadogContracts7.V2.DeploymentGates.Evaluations.Rules { get }
            func list(_ query: DatadogContracts7.V2.DeploymentGates.Evaluations.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.DeploymentGateEvaluationsResponse
        }
    }
}

extension DatadogContracts7.V2.DeploymentGates.Evaluations: HTTP.Interface {}

extension DatadogContracts7.V2.DeploymentGates.Evaluations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/deployment_gates/evaluations"
        HTTP.Query.form(DatadogContracts7.V2.DeploymentGates.Evaluations.Request.ListQuery.self)
    }
}

extension DatadogContracts7.V2.DeploymentGates.Evaluations {
    public enum Request {}
}

extension DatadogContracts7.V2.DeploymentGates.Evaluations.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[from]")
        public var filterFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("filter[to]")
        public var filterTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("filter[service]")
        public var filterService: [String]?
        @Named("filter[env]")
        public var filterEnv: [String]?
        @Named("filter[identifier]")
        public var filterIdentifier: [String]?
        @Named("filter[status]")
        public var filterStatus: [DatadogContracts7.V2.DeploymentGates.Evaluations.Request.ListQuery.FilterStatus]?
        @Named("filter[dry_run]")
        public var filterDryRun: Bool?
        @Named("filter[evaluation_id]")
        public var filterEvaluationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("filter[gate_id]")
        public var filterGateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("filter[version]")
        public var filterVersion: [String]?
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[cursor]")
        public var pageCursor: String?

        public init(
            filterFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            filterTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            filterService: [String]? = nil,
            filterEnv: [String]? = nil,
            filterIdentifier: [String]? = nil,
            filterStatus: [DatadogContracts7.V2.DeploymentGates.Evaluations.Request.ListQuery.FilterStatus]? = nil,
            filterDryRun: Bool? = nil,
            filterEvaluationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            filterGateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            filterVersion: [String]? = nil,
            pageSize: Int64? = nil,
            pageCursor: String? = nil
        ) {
            self.filterFrom = filterFrom
            self.filterTo = filterTo
            self.filterService = filterService
            self.filterEnv = filterEnv
            self.filterIdentifier = filterIdentifier
            self.filterStatus = filterStatus
            self.filterDryRun = filterDryRun
            self.filterEvaluationId = filterEvaluationId
            self.filterGateId = filterGateId
            self.filterVersion = filterVersion
            self.pageSize = pageSize
            self.pageCursor = pageCursor
        }
    }
}

extension DatadogContracts7.V2.DeploymentGates.Evaluations.Request.ListQuery.FilterStatus {
    public var description: String { rawValue }
}

extension DatadogContracts7.V2.DeploymentGates.Evaluations.Request.ListQuery {
    public enum FilterStatus: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
        case pass
        case fail
    }
}
