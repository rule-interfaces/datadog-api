import Datadog_Contracts_3
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_20

extension Datadog.Path.V2.Experiments {
    public struct ExposureSqlModels: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Experiments {
    public var exposureSqlModels: Datadog.Path.V2.Experiments.ExposureSqlModels { .init(contract: contract) }
}

extension Datadog.Path.V2.Experiments.ExposureSqlModels {
    public func list(
        include: [String]? = nil,
        includeArchived: Bool? = nil,
        pageLimit: Int64? = nil,
        pageOffset: Int64? = nil,
        search: String? = nil,
        sort: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.ExperimentsExposureSQLModelV2DTOArray {
        try await self.contract.v2.experiments.exposureSqlModels.list(
            DatadogContracts3.V2.Experiments.ExposureSqlModels.Request.ListQuery(
                include: include,
                includeArchived: includeArchived,
                pageLimit: pageLimit,
                pageOffset: pageOffset,
                search: search,
                sort: sort
            )
        )
    }

    public func create(data: Datadog.ExperimentsCreateExposureSQLModelV2RequestData) async throws(Datadog.Failure) -> Datadog.ExperimentsExposureSQLModelV2DTO {
        try await self.contract.v2.experiments.exposureSqlModels.create(DatadogContracts3.V2.Experiments.ExposureSqlModels.Request.Create(data: data))
    }
}
