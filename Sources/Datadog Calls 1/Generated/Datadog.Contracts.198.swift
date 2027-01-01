import Datadog_Contracts_2
public import Datadog_Types
public import Datadog_Types_17

extension Datadog.Path.V2.Cost.TagDescription {
    public struct Generate: Sendable {
        package let contract: DatadogContracts.API
        package let tagKey: String
    }
}

extension Datadog.Path.V2.Cost.TagDescription {
    public var generate: Datadog.Path.V2.Cost.TagDescription.Generate { .init(contract: contract, tagKey: tagKey) }
}

extension Datadog.Path.V2.Cost.TagDescription.Generate {
    public func get() async throws(Datadog.Failure) -> Datadog.GenerateCostTagDescriptionResponse { try await self.contract.v2.cost.tagDescriptions.generate.get(tagKey: self.tagKey) }
}
