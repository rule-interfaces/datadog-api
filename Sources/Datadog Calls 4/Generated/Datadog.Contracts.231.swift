public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25

extension Datadog.Path.V2.SecurityMonitoring.ContentPack {
    public struct Deactivate: Sendable {
        package let contract: DatadogContracts.API
        package let contentPackId: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring.ContentPack {
    public var deactivate: Datadog.Path.V2.SecurityMonitoring.ContentPack.Deactivate { .init(contract: contract, contentPackId: contentPackId) }
}

extension Datadog.Path.V2.SecurityMonitoring.ContentPack.Deactivate {
    public func replace() async throws(Datadog.Failure) { try await self.contract.v2.securityMonitoring.contentPacks.deactivate.replace(contentPackId: self.contentPackId) }
}
