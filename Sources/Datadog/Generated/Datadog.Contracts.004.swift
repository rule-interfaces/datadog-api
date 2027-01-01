public import Datadog_Calls_1
public import Datadog_Calls_3
import Datadog_Contracts_13
public import Datadog_Types_17
public import Datadog_Types_21

extension Datadog.Path.V2.Wif.Github {
    public struct IntakeMapping: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Wif.Github {
    public var intakeMapping: Datadog.Path.V2.Wif.Github.IntakeMapping { .init(contract: contract) }
}

extension Datadog.Path.V2.Wif.Github.IntakeMapping {
    public func list() async throws(Datadog.Failure) -> Datadog.GitHubCloudAuthIntakeMappingsResponse { try await self.contract.v2.wif.github.intakeMapping.list() }

    public func create(data: Datadog.GitHubCloudAuthIntakeMappingCreateData) async throws(Datadog.Failure) -> Datadog.GitHubCloudAuthIntakeMappingResponse {
        try await self.contract.v2.wif.github.intakeMapping.create(DatadogContracts13.V2.Wif.Github.IntakeMapping.Request.Create(data: data))
    }
}
