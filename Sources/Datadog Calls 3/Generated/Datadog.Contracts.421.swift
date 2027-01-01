public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_15
public import Datadog_Types_9

extension Datadog.Path.V2.Wif.Aws {
    public struct IntakeMapping: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Wif.Aws {
    public var intakeMapping: Datadog.Path.V2.Wif.Aws.IntakeMapping { .init(contract: contract) }
}

extension Datadog.Path.V2.Wif.Aws.IntakeMapping {
    public func list() async throws(Datadog.Failure) -> Datadog.AWSCloudAuthIntakeMappingsResponse { try await self.contract.v2.wif.aws.intakeMapping.list() }

    public func create(data: Datadog.AWSCloudAuthIntakeMappingCreateData) async throws(Datadog.Failure) -> Datadog.AWSCloudAuthIntakeMappingResponse {
        try await self.contract.v2.wif.aws.intakeMapping.create(DatadogContracts13.V2.Wif.Aws.IntakeMapping.Request.Create(data: data))
    }
}
