public import Datadog_Calls_1
import Datadog_Contracts_11
public import Datadog_Types_24
public import Datadog_Types_9

extension Datadog.Path.V2.ServiceAccount {
    public struct ApplicationKeys: Sendable {
        package let contract: DatadogContracts.API
        package let serviceAccountId: String
    }
}

extension Datadog.Path.V2.ServiceAccount {
    public var applicationKeys: Datadog.Path.V2.ServiceAccount.ApplicationKeys { .init(contract: contract, serviceAccountId: serviceAccountId) }
}

extension Datadog.Path.V2.ServiceAccount.ApplicationKeys {
    public func list(
        pageSize: Int64? = nil,
        pageNumber: Int64? = nil,
        sort: String? = nil,
        filter: String? = nil,
        filterCreatedAtStart: String? = nil,
        filterCreatedAtEnd: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.ListApplicationKeysResponse {
        try await self.contract.v2.serviceAccounts.applicationKeys.list(
            serviceAccountId: self.serviceAccountId,
            DatadogContracts11.V2.ServiceAccounts.ApplicationKeys.Request.ListQuery(
                pageSize: pageSize,
                pageNumber: pageNumber,
                sort: sort,
                filter: filter,
                filterCreatedAtStart: filterCreatedAtStart,
                filterCreatedAtEnd: filterCreatedAtEnd
            )
        )
    }

    public func create(data: Datadog.ApplicationKeyCreateData) async throws(Datadog.Failure) -> Datadog.ApplicationKeyResponse {
        try await self.contract.v2.serviceAccounts.applicationKeys.create(serviceAccountId: self.serviceAccountId, DatadogContracts11.V2.ServiceAccounts.ApplicationKeys.Request.Create(data: data))
    }
}
