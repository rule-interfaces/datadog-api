import Datadog_Contracts_2
public import Datadog_Types
public import Datadog_Types_22

extension Datadog.Path.V2.DataCapture {
    public struct Configuration: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.DataCapture {
    public var configuration: Datadog.Path.V2.DataCapture.Configuration { .init(contract: contract) }
}

extension Datadog.Path.V2.DataCapture.Configuration {
    public func get() async throws(Datadog.Failure) -> Datadog.AiGatewayCaptureConfigurationResponse { try await self.contract.v2.dataCapture.configuration.get() }
}
