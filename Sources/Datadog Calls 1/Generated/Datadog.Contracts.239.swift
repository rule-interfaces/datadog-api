import Datadog_Contracts_2
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_20

extension Datadog.Path.V2.DataCapture {
    public struct Overrides: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.DataCapture {
    public var overrides: Datadog.Path.V2.DataCapture.Overrides { .init(contract: contract) }
}

extension Datadog.Path.V2.DataCapture.Overrides {
    public func create(data: Datadog.AiGatewayCaptureCreateRequestData) async throws(Datadog.Failure) -> Datadog.AiGatewayCaptureOverrideResponse {
        try await self.contract.v2.dataCapture.overrides.create(DatadogContracts2.V2.DataCapture.Overrides.Request.Create(data: data))
    }
}
