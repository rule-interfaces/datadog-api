public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_17
public import Datadog_Types_23
public import IETF_RFC_9562

extension Datadog.Path.V2.Incidents.Config {
    public struct TransitionForm: Sendable {
        package let contract: DatadogContracts.API
        package let transitionFormId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Incidents.Config {
    public func transitionForm(_ transitionFormId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Incidents.Config.TransitionForm {
        .init(contract: contract, transitionFormId: transitionFormId)
    }
}

extension Datadog.Path.V2.Incidents.Config.TransitionForm {
    public func update(data: Datadog.IncidentTransitionFormPatchDataRequest) async throws(Datadog.Failure) -> Datadog.IncidentTransitionFormResponse {
        try await self.contract.v2.incidents.config.transitionForms.update(transitionFormId: self.transitionFormId, DatadogContracts10.V2.Incidents.Config.TransitionForms.Request.Update(data: data))
    }
}
