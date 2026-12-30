public import Byte
public import Datadog_Calls_1
import Datadog_Contracts_17

extension Datadog.Path.V2.RemoteConfig.Products.Cws.Policy {
    public struct Download: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.RemoteConfig.Products.Cws.Policy {
    public var download: Datadog.Path.V2.RemoteConfig.Products.Cws.Policy.Download { .init(contract: contract) }
}

extension Datadog.Path.V2.RemoteConfig.Products.Cws.Policy.Download {
    public func callAsFunction() async throws(Datadog.Failure) -> [Byte] { try await self.contract.v2.remoteConfig.products.cws.policy.download() }
}
