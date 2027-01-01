public import Datadog_Calls_1
public import Datadog_Calls_3
import Datadog_Contracts_13
public import Datadog_Types_18
public import Datadog_Types_21

extension Datadog.Path.V2.Wif.Oidc {
    public struct IntakeMapping: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Wif.Oidc {
    public var intakeMapping: Datadog.Path.V2.Wif.Oidc.IntakeMapping { .init(contract: contract) }
}

extension Datadog.Path.V2.Wif.Oidc.IntakeMapping {
    public func list() async throws(Datadog.Failure) -> Datadog.OIDCCloudAuthIntakeMappingsResponse { try await self.contract.v2.wif.oidc.intakeMapping.list() }

    public func create(data: Datadog.OIDCCloudAuthIntakeMappingCreateData) async throws(Datadog.Failure) -> Datadog.OIDCCloudAuthIntakeMappingResponse {
        try await self.contract.v2.wif.oidc.intakeMapping.create(DatadogContracts13.V2.Wif.Oidc.IntakeMapping.Request.Create(data: data))
    }
}
