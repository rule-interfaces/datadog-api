public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_19
public import IETF_RFC_9562

extension Datadog.Path.V2.Integration.Servicenow {
    public struct User: Sendable {
        package let contract: DatadogContracts.API
        package let instanceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Integration.Servicenow {
    public func user(_ instanceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Integration.Servicenow.User { .init(contract: contract, instanceId: instanceId) }
}

extension Datadog.Path.V2.Integration.Servicenow.User {
    public func get() async throws(Datadog.Failure) -> Datadog.ServiceNowUsersResponse { try await self.contract.v2.integration.servicenow.users.get(instanceId: self.instanceId) }
}
