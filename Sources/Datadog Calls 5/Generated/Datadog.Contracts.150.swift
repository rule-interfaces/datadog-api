public import Datadog_Calls_1
import Datadog_Contracts_21
public import Datadog_Types_19

extension Datadog.Path.V2.Usage {
    public struct UsageAttributionTypes: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Usage {
    public var usageAttributionTypes: Datadog.Path.V2.Usage.UsageAttributionTypes { .init(contract: contract) }
}

extension Datadog.Path.V2.Usage.UsageAttributionTypes {
    public func get() async throws(Datadog.Failure) -> Datadog.UsageAttributionTypesResponse { try await self.contract.v2.usage.usageAttributionTypes.get() }
}
