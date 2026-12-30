import Coder_Macros
public import Datadog_Types
public import Datadog_Types_19
public import Datadog_Types_23
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts2.V2.SecurityMonitoring.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Health: Health.Interface, Sendable {
        public protocol Interface {
            var batch: DatadogContracts2.V2.SecurityMonitoring.Rules.Health.Batch { get }
            func list(_ query: DatadogContracts2.V2.SecurityMonitoring.Rules.Health.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringRuleHealthListResponse
            func get(ruleId: String, _ query: DatadogContracts2.V2.SecurityMonitoring.Rules.Health.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringRuleHealthResponse
        }
    }
}

extension DatadogContracts2.V2.SecurityMonitoring.Rules.Health: HTTP.Interface {}

extension DatadogContracts2.V2.SecurityMonitoring.Rules.Health.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/rules/health"
        HTTP.Query.form(DatadogContracts2.V2.SecurityMonitoring.Rules.Health.Request.ListQuery.self)
    }
}

extension DatadogContracts2.V2.SecurityMonitoring.Rules.Health.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/security_monitoring/rules/proposals/{}")
        "api/v2/security_monitoring/rules"
        \.ruleId
        "health"
        HTTP.Query.form(DatadogContracts2.V2.SecurityMonitoring.Rules.Health.Request.GetQuery.self)
    }
}

extension DatadogContracts2.V2.SecurityMonitoring.Rules.Health {
    public enum Request {}
}

extension DatadogContracts2.V2.SecurityMonitoring.Rules.Health.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var status: DatadogContracts2.V2.SecurityMonitoring.Rules.Health.Request.ListQuery.Status?

        public init(status: DatadogContracts2.V2.SecurityMonitoring.Rules.Health.Request.ListQuery.Status? = nil) {
            self.status = status
        }
    }
}

extension DatadogContracts2.V2.SecurityMonitoring.Rules.Health.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("includeLogCounts")
        public var includeLogCounts: Bool?
        @Named("includeFieldGates")
        public var includeFieldGates: Bool?

        public init(includeLogCounts: Bool? = nil, includeFieldGates: Bool? = nil) {
            self.includeLogCounts = includeLogCounts
            self.includeFieldGates = includeFieldGates
        }
    }
}

extension DatadogContracts2.V2.SecurityMonitoring.Rules.Health.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension DatadogContracts2.V2.SecurityMonitoring.Rules.Health.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case unsupported = "UNSUPPORTED"
        case monitoring = "MONITORING"
        case needsAttention = "NEEDS_ATTENTION"
        case muted = "MUTED"
        case ack = "ACK"
    }
}
