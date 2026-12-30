public import Datadog_Types
public import Datadog_Types_11
public import Datadog_Types_17
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts9.V2.Governance {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Detections: Detections.Interface, Sendable {
        public protocol Interface {
            var mitigate: DatadogContracts9.V2.Governance.Detections.Mitigate { get }
            func get(detectionId: String) async throws(Datadog.Failure) -> Datadog.GovernanceControlDetectionResponse
            func update(detectionId: String, _ request: DatadogContracts9.V2.Governance.Detections.Request.Update) async throws(Datadog.Failure) -> Datadog.GovernanceControlDetectionResponse
        }
    }
}

extension DatadogContracts9.V2.Governance.Detections: HTTP.Interface {}

extension DatadogContracts9.V2.Governance.Detections.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/governance/detections"
        \.detectionId
    }
}

extension DatadogContracts9.V2.Governance.Detections.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/governance/detections"
        \.detectionId
        HTTP.Body.json(DatadogContracts9.V2.Governance.Detections.Request.Update.self)
    }
}

extension DatadogContracts9.V2.Governance.Detections {
    public enum Request {}
}

extension DatadogContracts9.V2.Governance.Detections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GovernanceControlDetectionUpdateData

        public init(data: Datadog.GovernanceControlDetectionUpdateData) {
            self.data = data
        }
    }
}
