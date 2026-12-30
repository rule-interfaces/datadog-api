public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_23

extension Datadog.Path.V2.Reporting {
    public struct Resource: Sendable {
        package let contract: DatadogContracts.API
        package let resourceType: String
        package let resourceId: String
    }
}

extension Datadog.Path.V2.Reporting {
    public func resource(_ resourceType: String, _ resourceId: String) -> Datadog.Path.V2.Reporting.Resource { .init(contract: contract, resourceType: resourceType, resourceId: resourceId) }
}

extension Datadog.Path.V2.Reporting.Resource {
    public func get() async throws(Datadog.Failure) -> Datadog.ReportScheduleListResponse {
        try await self.contract.v2.reporting.schedule.get(resourceType: self.resourceType, resourceId: self.resourceId)
    }
}
