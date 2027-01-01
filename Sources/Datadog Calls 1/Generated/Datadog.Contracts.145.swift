import Datadog_Contracts_2
public import Datadog_Types
public import Datadog_Types_24

extension Datadog.Path.V2 {
    public struct ContainerImages: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var containerImages: Datadog.Path.V2.ContainerImages { .init(contract: contract) }
}

extension Datadog.Path.V2.ContainerImages {
    public func list(
        filterTags: String? = nil,
        groupBy: String? = nil,
        sort: String? = nil,
        pageSize: Int32? = nil,
        pageCursor: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.ContainerImagesResponse {
        try await self.contract.v2.containerImages.list(
            DatadogContracts2.V2.ContainerImages.Request.ListQuery(filterTags: filterTags, groupBy: groupBy, sort: sort, pageSize: pageSize, pageCursor: pageCursor)
        )
    }
}
