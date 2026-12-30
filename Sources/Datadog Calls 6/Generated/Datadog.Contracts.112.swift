public import Datadog_Calls_1
import Datadog_Contracts_22
public import Datadog_Types_1

extension Datadog.Path.V1.Downtime.Cancel {
    public struct ByScope: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Downtime.Cancel {
    public var byScope: Datadog.Path.V1.Downtime.Cancel.ByScope { .init(contract: contract) }
}

extension Datadog.Path.V1.Downtime.Cancel.ByScope {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func callAsFunction(scope: String) async throws(Datadog.Failure) -> Datadog.CanceledDowntimesIds {
        try await self.contract.v1.downtime.cancel.byScope(DatadogContracts22.V1.Downtime.Cancel.ByScope.RequestValues.CallAsFunction(scope: scope))
    }
}
