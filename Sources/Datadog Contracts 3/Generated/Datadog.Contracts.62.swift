public import Coder
public import Datadog_Types
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface

extension DatadogContracts3.V2.Experiments.Holdouts.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cancel: Cancel.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(holdoutId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts3.V2.Experiments.Holdouts.Runs.Cancel: HTTP.Interface {}

extension DatadogContracts3.V2.Experiments.Holdouts.Runs.Cancel.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/experiments/holdouts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "runs/cancel"
    }
}
