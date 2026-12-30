public import Coder
public import Datadog_Calls_1
public import Datadog_Calls_3
import Datadog_Contracts_18
public import IETF_RFC_9562

extension Datadog.Path.V2.Rum.Operations {
    public struct Search: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Rum.Operations {
    public var search: Datadog.Path.V2.Rum.Operations.Search { .init(contract: contract) }
}

extension Datadog.Path.V2.Rum.Operations.Search {
    public func callAsFunction(
        query: String? = nil,
        pageOffset: Int64? = nil,
        pageLimit: Int64? = nil,
        creator: String? = nil,
        team: String? = nil,
        featureId: String? = nil,
        applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Datadog.Failure) -> Datadog.RUMOperationsListResponse {
        try await self.contract.v2.rum.operations.search(
            DatadogContracts18.V2.Rum.Operations.Search.RequestValues.CallAsFunctionQuery(
                query: query,
                pageOffset: pageOffset,
                pageLimit: pageLimit,
                creator: creator,
                team: team,
                featureId: featureId,
                applicationId: applicationId
            )
        )
    }
}
