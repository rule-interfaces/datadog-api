public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_19

extension Datadog.Path.V2.ObsPipelines.Pipelines {
    public struct Validate: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ObsPipelines.Pipelines {
    public var validate: Datadog.Path.V2.ObsPipelines.Pipelines.Validate { .init(contract: contract) }
}

extension Datadog.Path.V2.ObsPipelines.Pipelines.Validate {
    public func callAsFunction(data: Datadog.ObservabilityPipelineSpecData) async throws(Datadog.Failure) -> Datadog.ValidationResponse {
        try await self.contract.v2.obsPipelines.pipelines.validate(DatadogContracts15.V2.ObsPipelines.Pipelines.Validate.RequestValues.CallAsFunction(data: data))
    }
}
