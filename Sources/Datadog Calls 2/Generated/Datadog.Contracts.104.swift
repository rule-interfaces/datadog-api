public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_21
public import Datadog_Types_23
public import IETF_RFC_9562

extension Datadog.Path.V2.Incidents.Config {
    public struct TransitionForms: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Incidents.Config {
    public var transitionForms: Datadog.Path.V2.Incidents.Config.TransitionForms { .init(contract: contract) }
}

extension Datadog.Path.V2.Incidents.Config.TransitionForms {
    public func list(filterIncidentType: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(Datadog.Failure) -> Datadog.IncidentTransitionFormsResponse {
        try await self.contract.v2.incidents.config.transitionForms.list(DatadogContracts10.V2.Incidents.Config.TransitionForms.Request.ListQuery(filterIncidentType: filterIncidentType))
    }

    public func create(data: Datadog.IncidentTransitionFormDataRequest) async throws(Datadog.Failure) -> Datadog.IncidentTransitionFormResponse {
        try await self.contract.v2.incidents.config.transitionForms.create(DatadogContracts10.V2.Incidents.Config.TransitionForms.Request.Create(data: data))
    }
}
