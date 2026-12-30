public import Datadog_Calls_1
public import Datadog_Contracts_19
public import Datadog_Types_23

extension Datadog.Path.V2.SensitiveDataScanner {
    public struct Groups: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SensitiveDataScanner {
    public var groups: Datadog.Path.V2.SensitiveDataScanner.Groups { .init(contract: contract) }
}

extension Datadog.Path.V2.SensitiveDataScanner.Groups {
    public func list(
        filterTarget: DatadogContracts19.V2.SensitiveDataScanner.Groups.Request.ListQuery.FilterTarget
    ) async throws(Datadog.Failure) -> Datadog.SensitiveDataScannerTargetGroupListResponse {
        try await self.contract.v2.sensitiveDataScanner.groups.list(DatadogContracts19.V2.SensitiveDataScanner.Groups.Request.ListQuery(filterTarget: filterTarget))
    }
}
