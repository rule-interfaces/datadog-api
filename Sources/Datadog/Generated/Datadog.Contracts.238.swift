public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_3

extension Datadog.Path.V1.Hosts {
    public struct Totals: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Hosts {
    public var totals: Datadog.Path.V1.Hosts.Totals { .init(contract: contract) }
}

extension Datadog.Path.V1.Hosts.Totals {
    public func get(from: Int64? = nil) async throws(Datadog.Failure) -> Datadog.HostTotals {
        try await self.contract.v1.hosts.totals.get(DatadogContracts14.V1.Hosts.Totals.Request.GetQuery(from: from))
    }
}
