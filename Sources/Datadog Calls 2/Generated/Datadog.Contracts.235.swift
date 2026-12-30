public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_19

extension Datadog.Path.V2.Integration.Servicenow {
    public struct Instances: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration.Servicenow {
    public var instances: Datadog.Path.V2.Integration.Servicenow.Instances { .init(contract: contract) }
}

extension Datadog.Path.V2.Integration.Servicenow.Instances {
    public func list() async throws(Datadog.Failure) -> Datadog.ServiceNowInstancesResponse { try await self.contract.v2.integration.servicenow.instances.list() }
}
