public import Datadog_Calls_1
import Datadog_Contracts_21
public import Datadog_Types_19

extension Datadog.Path.V2.Usage.Summary {
    public struct AvailableFields: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Usage.Summary {
    public var availableFields: Datadog.Path.V2.Usage.Summary.AvailableFields { .init(contract: contract) }
}

extension Datadog.Path.V2.Usage.Summary.AvailableFields {
    public func get() async throws(Datadog.Failure) -> Datadog.UsageSummaryAvailableFieldsResponse { try await self.contract.v2.usage.summary.availableFields.get() }
}
