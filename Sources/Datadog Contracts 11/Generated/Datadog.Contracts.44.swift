public import Coder
public import Datadog_Types
public import Datadog_Types_14
public import Datadog_Types_19
public import Datadog_Types_22
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts11.V2.SecurityMonitoring.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Proposals: Proposals.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts11.V2.SecurityMonitoring.Rules.Proposals.Request.Create) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringRuleProposalStartResponse
            func get(proposalId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringRuleProposalResponse
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Proposals: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Proposals.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/rules/proposals"
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.Rules.Proposals.Request.Create.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Proposals.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/rules/proposals"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Proposals {
    public enum Request {}
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Proposals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringRuleProposalStartRequestData

        public init(data: Datadog.SecurityMonitoringRuleProposalStartRequestData) {
            self.data = data
        }
    }
}
