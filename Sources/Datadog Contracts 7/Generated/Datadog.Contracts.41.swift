public import Coder
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_24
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

extension DatadogContracts7.V2.Deployments.Gates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Evaluation: Evaluation.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts7.V2.Deployments.Gates.Evaluation.Request.Create) async throws(Datadog.Failure) -> Datadog.DeploymentGatesEvaluationResponse
            func get(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.DeploymentGatesEvaluationResultResponse
        }
    }
}

extension DatadogContracts7.V2.Deployments.Gates.Evaluation: HTTP.Interface {}

extension DatadogContracts7.V2.Deployments.Gates.Evaluation.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/deployments/gates/evaluation"
        HTTP.Body.json(DatadogContracts7.V2.Deployments.Gates.Evaluation.Request.Create.self)
    }
}

extension DatadogContracts7.V2.Deployments.Gates.Evaluation.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/deployments/gates/evaluation"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts7.V2.Deployments.Gates.Evaluation {
    public enum Request {}
}

extension DatadogContracts7.V2.Deployments.Gates.Evaluation.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DeploymentGatesEvaluationRequestData

        public init(data: Datadog.DeploymentGatesEvaluationRequestData) {
            self.data = data
        }
    }
}
