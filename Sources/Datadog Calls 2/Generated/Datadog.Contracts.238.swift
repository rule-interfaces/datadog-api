public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_19
public import IETF_RFC_9562

extension Datadog.Path.V2.Integration.Servicenow {
    public struct BusinessService: Sendable {
        package let contract: DatadogContracts.API
        package let instanceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Integration.Servicenow {
    public func businessService(_ instanceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Integration.Servicenow.BusinessService { .init(contract: contract, instanceId: instanceId) }
}

extension Datadog.Path.V2.Integration.Servicenow.BusinessService {
    public func get() async throws(Datadog.Failure) -> Datadog.ServiceNowBusinessServicesResponse {
        try await self.contract.v2.integration.servicenow.businessServices.get(instanceId: self.instanceId)
    }
}
