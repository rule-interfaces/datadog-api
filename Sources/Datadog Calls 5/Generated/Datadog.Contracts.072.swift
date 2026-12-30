public import Datadog_Calls_1
import Datadog_Contracts_20
public import Datadog_Types_20
public import Datadog_Types_23

extension Datadog.Path.V2 {
    public struct Statuspages: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var statuspages: Datadog.Path.V2.Statuspages { .init(contract: contract) }
}

extension Datadog.Path.V2.Statuspages {
    public func list(
        pageOffset: Int64? = nil,
        pageLimit: Int64? = nil,
        filterDomainPrefix: String? = nil,
        filterName: String? = nil,
        include: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.StatusPageArray {
        try await self.contract.v2.statuspages.list(
            DatadogContracts20.V2.Statuspages.Request.ListQuery(pageOffset: pageOffset, pageLimit: pageLimit, filterDomainPrefix: filterDomainPrefix, filterName: filterName, include: include)
        )
    }

    public func create(include: String? = nil, data: Datadog.CreateStatusPageRequestData? = nil) async throws(Datadog.Failure) -> Datadog.StatusPage {
        try await self.contract.v2.statuspages.create(DatadogContracts20.V2.Statuspages.Request.CreateQuery(include: include), DatadogContracts20.V2.Statuspages.Request.Create(data: data))
    }
}
