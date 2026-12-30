public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25

extension Datadog.Path.V2.SecurityMonitoring.ContentPack {
    public struct Activate: Sendable {
        package let contract: DatadogContracts.API
        package let contentPackId: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring.ContentPack {
    public var activate: Datadog.Path.V2.SecurityMonitoring.ContentPack.Activate { .init(contract: contract, contentPackId: contentPackId) }
}

extension Datadog.Path.V2.SecurityMonitoring.ContentPack.Activate {
    public func replace() async throws(Datadog.Failure) { try await self.contract.v2.securityMonitoring.contentPacks.activate.replace(contentPackId: self.contentPackId) }
}
