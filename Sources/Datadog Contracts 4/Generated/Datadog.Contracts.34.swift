public import Datadog_Types
public import Datadog_Types_11
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts4.V2.Governance.Detections {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mitigate: Mitigate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts4.V2.Governance.Detections.Mitigate.RequestValues.CallAsFunction) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts4.V2.Governance.Detections.Mitigate: HTTP.Interface {}

extension DatadogContracts4.V2.Governance.Detections.Mitigate.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/governance/detections/mitigate"
        HTTP.Body.json(DatadogContracts4.V2.Governance.Detections.Mitigate.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts4.V2.Governance.Detections.Mitigate {
    public enum RequestValues {}
}

extension DatadogContracts4.V2.Governance.Detections.Mitigate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GovernanceMitigationRequestData

        public init(data: Datadog.GovernanceMitigationRequestData) {
            self.data = data
        }
    }
}
