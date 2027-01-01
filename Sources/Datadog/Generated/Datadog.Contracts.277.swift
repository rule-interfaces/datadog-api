public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_24
public import Datadog_Types_4

extension Datadog.Path.V1.Logs.Config {
    public struct Pipeline: Sendable {
        package let contract: DatadogContracts.API
        package let pipelineId: String
    }
}

extension Datadog.Path.V1.Logs.Config {
    public func pipeline(_ pipelineId: String) -> Datadog.Path.V1.Logs.Config.Pipeline { .init(contract: contract, pipelineId: pipelineId) }
}

extension Datadog.Path.V1.Logs.Config.Pipeline {
    public func get() async throws(Datadog.Failure) -> Datadog.LogsPipeline { try await self.contract.v1.logs.config.pipelines.get(pipelineId: self.pipelineId) }

    public func replace(
        name: String,
        description: String? = nil,
        filter: Datadog.LogsFilter? = nil,
        id: String? = nil,
        isEnabled: Bool? = nil,
        isReadOnly: Bool? = nil,
        processors: [Datadog.LogsProcessor]? = nil,
        tags: [String]? = nil,
        type: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.LogsPipeline {
        try await self.contract.v1.logs.config.pipelines.replace(
            pipelineId: self.pipelineId,
            DatadogContracts14.V1.Logs.Config.Pipelines.Request.Replace(
                name: name,
                description: description,
                filter: filter,
                id: id,
                isEnabled: isEnabled,
                isReadOnly: isReadOnly,
                processors: processors,
                tags: tags,
                type: type
            )
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v1.logs.config.pipelines.delete(pipelineId: self.pipelineId) }
}
