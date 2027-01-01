public import Datadog_Calls_1
public import Datadog_Types_11

extension Datadog.Path {
    public struct IpRanges: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path {
    public var ipRanges: Datadog.Path.IpRanges { .init(contract: contract) }
}

extension Datadog.Path.IpRanges {
    public func get() async throws(Datadog.Failure) -> Datadog.IPRanges { try await self.contract.ipRanges.get() }
}
