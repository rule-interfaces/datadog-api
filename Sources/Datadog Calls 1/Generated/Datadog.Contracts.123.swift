import Datadog_Contracts_5
public import Datadog_Types
public import JSON

extension Datadog.Path.V2.Ci {
    public struct Pipeline: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Ci {
    public var pipeline: Datadog.Path.V2.Ci.Pipeline { .init(contract: contract) }
}

extension Datadog.Path.V2.Ci.Pipeline {
    public func create(data: Datadog.CIAppCreatePipelineEventRequestDataSingleOrArray? = nil) async throws(Datadog.Failure) -> JSON {
        try await self.contract.v2.ci.pipeline.create(DatadogContracts5.V2.Ci.Pipeline.Request.Create(data: data))
    }
}
