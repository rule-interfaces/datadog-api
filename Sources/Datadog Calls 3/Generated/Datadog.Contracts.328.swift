public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_24

extension Datadog.Path.V2.Statuspages {
    public struct Degradations: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Statuspages {
    public var degradations: Datadog.Path.V2.Statuspages.Degradations { .init(contract: contract) }
}

extension Datadog.Path.V2.Statuspages.Degradations {
    public func list(
        filterPageId: String? = nil,
        pageOffset: Int64? = nil,
        pageLimit: Int64? = nil,
        include: String? = nil,
        filterStatus: String? = nil,
        sort: String? = nil,
        filterSourceId: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.DegradationArray {
        try await self.contract.v2.statuspages.degradations.list(
            DatadogContracts12.V2.Statuspages.Degradations.Request.ListQuery(
                filterPageId: filterPageId,
                pageOffset: pageOffset,
                pageLimit: pageLimit,
                include: include,
                filterStatus: filterStatus,
                sort: sort,
                filterSourceId: filterSourceId
            )
        )
    }
}
