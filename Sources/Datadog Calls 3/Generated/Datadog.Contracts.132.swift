public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_18

extension Datadog.Path.V2.ModelLabApi {
    public struct ProjectFacetKeys: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ModelLabApi {
    public var projectFacetKeys: Datadog.Path.V2.ModelLabApi.ProjectFacetKeys { .init(contract: contract) }
}

extension Datadog.Path.V2.ModelLabApi.ProjectFacetKeys {
    public func list() async throws(Datadog.Failure) -> Datadog.ModelLabFacetKeysResponse { try await self.contract.v2.modelLabApi.projectFacetKeys.list() }
}
