public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts4.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Governance: Governance.Interface, Sendable {
        public protocol Interface {
            var config: DatadogContracts4.V2.Governance.Config { get }
            var control: DatadogContracts4.V2.Governance.Control { get }
            var detections: DatadogContracts4.V2.Governance.Detections { get }
            var insights: DatadogContracts4.V2.Governance.Insights { get }
            var notificationSettings: DatadogContracts4.V2.Governance.NotificationSettings { get }
            var tagRules: DatadogContracts4.V2.Governance.TagRules { get }
            var telemetryQuotas: DatadogContracts4.V2.Governance.TelemetryQuotas { get }
            func get() async throws(Datadog.Failure) -> Datadog.AiGatewayGovernanceResponse
            func replace(_ request: DatadogContracts4.V2.Governance.Request.Replace) async throws(Datadog.Failure) -> Datadog.AiGatewayGovernanceResponse
        }
    }
}

extension DatadogContracts4.V2.Governance: HTTP.Interface {}

extension DatadogContracts4.V2.Governance.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/governance"
    }
}

extension DatadogContracts4.V2.Governance.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/governance"
        HTTP.Body.json(DatadogContracts4.V2.Governance.Request.Replace.self)
    }
}

extension DatadogContracts4.V2.Governance {
    public enum Request {}
}

extension DatadogContracts4.V2.Governance.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiGatewayGovernanceReplaceData

        public init(data: Datadog.AiGatewayGovernanceReplaceData) {
            self.data = data
        }
    }
}
