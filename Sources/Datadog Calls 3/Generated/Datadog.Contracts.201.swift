public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_10
public import Datadog_Types_16

extension Datadog.Path.V2.Org {
    public struct Disable: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Org {
    public var disable: Datadog.Path.V2.Org.Disable { .init(contract: contract) }
}

extension Datadog.Path.V2.Org.Disable {
    public func callAsFunction(data: Datadog.CustomerOrgDisableRequestData) async throws(Datadog.Failure) -> Datadog.CustomerOrgDisableResponse {
        try await self.contract.v2.org.disable(DatadogContracts16.V2.Org.Disable.RequestValues.CallAsFunction(data: data))
    }
}
