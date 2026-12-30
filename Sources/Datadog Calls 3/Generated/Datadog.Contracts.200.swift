public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_23

extension Datadog.Path.V2 {
    public struct Org: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var org: Datadog.Path.V2.Org { .init(contract: contract) }
}

extension Datadog.Path.V2.Org {
    public func list(filterName: String? = nil) async throws(Datadog.Failure) -> Datadog.ManagedOrgsResponse {
        try await self.contract.v2.org.list(DatadogContracts16.V2.Org.Request.ListQuery(filterName: filterName))
    }
}
