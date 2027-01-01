public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_24
public import Datadog_Types_4

extension Datadog.Path.V1.Logs.Config {
    public struct Pipelines: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Logs.Config {
    public var pipelines: Datadog.Path.V1.Logs.Config.Pipelines { .init(contract: contract) }
}

extension Datadog.Path.V1.Logs.Config.Pipelines {
    public func list() async throws(Datadog.Failure) -> [Datadog.LogsPipeline] { try await self.contract.v1.logs.config.pipelines.list() }

    public func create(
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
        try await self.contract.v1.logs.config.pipelines.create(
            DatadogContracts14.V1.Logs.Config.Pipelines.Request.Create(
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
}
