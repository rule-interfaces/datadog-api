public import Datadog_Types
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts1.V2.AiGuard {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Evaluate: Evaluate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts1.V2.AiGuard.Evaluate.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.AIGuardEvaluateResponse
        }
    }
}

extension DatadogContracts1.V2.AiGuard.Evaluate: HTTP.Interface {}

extension DatadogContracts1.V2.AiGuard.Evaluate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/ai-guard/evaluate"
        HTTP.Body.json(DatadogContracts1.V2.AiGuard.Evaluate.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts1.V2.AiGuard.Evaluate {
    public enum RequestValues {}
}

extension DatadogContracts1.V2.AiGuard.Evaluate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AIGuardEvaluateRequestData

        public init(data: Datadog.AIGuardEvaluateRequestData) {
            self.data = data
        }
    }
}
