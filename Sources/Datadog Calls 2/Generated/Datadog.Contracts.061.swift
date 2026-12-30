public import Datadog_Calls_1
import Datadog_Contracts_9
public import Datadog_Types_17

extension Datadog.Path.V2.Governance.DetectionType {
    public struct Detections: Sendable {
        package let contract: DatadogContracts.API
        package let detectionType: String
    }
}

extension Datadog.Path.V2.Governance.DetectionType {
    public var detections: Datadog.Path.V2.Governance.DetectionType.Detections { .init(contract: contract, detectionType: detectionType) }
}

extension Datadog.Path.V2.Governance.DetectionType.Detections {
    public func list(
        filterState: String? = nil,
        filterQuery: String? = nil,
        sort: String? = nil,
        pageNumber: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(Datadog.Failure) -> Datadog.GovernanceControlDetectionsResponse {
        try await self.contract.v2.governance.control.detections.list(
            detectionType: self.detectionType,
            DatadogContracts9.V2.Governance.Control.Detections.Request.ListQuery(filterState: filterState, filterQuery: filterQuery, sort: sort, pageNumber: pageNumber, pageSize: pageSize)
        )
    }
}
