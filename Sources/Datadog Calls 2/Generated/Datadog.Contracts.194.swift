public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_17
public import JSON

extension Datadog.Path.V2.Integration.Gcp {
    public struct StsDelegate: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration.Gcp {
    public var stsDelegate: Datadog.Path.V2.Integration.Gcp.StsDelegate { .init(contract: contract) }
}

extension Datadog.Path.V2.Integration.Gcp.StsDelegate {
    public func get() async throws(Datadog.Failure) -> Datadog.GCPSTSDelegateAccountResponse { try await self.contract.v2.integration.gcp.stsDelegate.get() }

    public func create(_ request: JSON) async throws(Datadog.Failure) -> Datadog.GCPSTSDelegateAccountResponse { try await self.contract.v2.integration.gcp.stsDelegate.create(request) }
}
