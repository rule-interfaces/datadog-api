public import Datadog_Types
public import Datadog_Types_11
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts4.V2.Governance {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Control: Control.Interface, Sendable {
        public protocol Interface {
            var detections: DatadogContracts4.V2.Governance.Control.Detections { get }
            var notificationSettings: DatadogContracts4.V2.Governance.Control.NotificationSettings { get }
            func list() async throws(Datadog.Failure) -> Datadog.GovernanceControlsResponse
            func get(detectionType: String) async throws(Datadog.Failure) -> Datadog.GovernanceControlResponse
            func update(detectionType: String, _ request: DatadogContracts4.V2.Governance.Control.Request.Update) async throws(Datadog.Failure) -> Datadog.GovernanceControlResponse
        }
    }
}

extension DatadogContracts4.V2.Governance.Control: HTTP.Interface {}

extension DatadogContracts4.V2.Governance.Control.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/governance/control"
    }
}

extension DatadogContracts4.V2.Governance.Control.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/governance/control"
        \.detectionType
    }
}

extension DatadogContracts4.V2.Governance.Control.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/governance/control"
        \.detectionType
        HTTP.Body.json(DatadogContracts4.V2.Governance.Control.Request.Update.self)
    }
}

extension DatadogContracts4.V2.Governance.Control {
    public enum Request {}
}

extension DatadogContracts4.V2.Governance.Control.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GovernanceControlUpdateData

        public init(data: Datadog.GovernanceControlUpdateData) {
            self.data = data
        }
    }
}
