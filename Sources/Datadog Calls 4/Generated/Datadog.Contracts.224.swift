public import Datadog_Calls_1
import Datadog_Contracts_25
import Datadog_Contracts_3
public import Datadog_Types_19
public import Datadog_Types_7

extension Datadog.Path.V2.SecurityMonitoring.Signals {
    public struct Search: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Signals {
    public var search: Datadog.Path.V2.SecurityMonitoring.Signals.Search { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.Signals.Search {
    public func callAsFunction(
        filter: Datadog.SecurityMonitoringSignalListRequestFilter? = nil,
        page: Datadog.SecurityMonitoringSignalListRequestPage? = nil,
        sort: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringSignalsListResponse {
        try await self.contract.v2.securityMonitoring.signals.search(DatadogContracts3.V2.SecurityMonitoring.Signals.Search.RequestValues.CallAsFunction(filter: filter, page: page, sort: sort))
    }
}
