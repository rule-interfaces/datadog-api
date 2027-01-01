public import Datadog_Calls_1
public import Datadog_Contracts_14
public import Datadog_Types_9
public import JSON

extension Datadog.Path.V1.Integration.Aws {
    public struct Filtering: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Integration.Aws {
    public var filtering: Datadog.Path.V1.Integration.Aws.Filtering { .init(contract: contract) }
}

extension Datadog.Path.V1.Integration.Aws.Filtering {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(accountId: String) async throws(Datadog.Failure) -> Datadog.AWSTagFilterListResponse {
        try await self.contract.v1.integration.aws.filtering.list(DatadogContracts14.V1.Integration.Aws.Filtering.Request.ListQuery(accountId: accountId))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        accountId: String? = nil,
        namespace: DatadogContracts14.V1.Integration.Aws.Filtering.Request.Create.Namespace? = nil,
        tagFilterStr: String? = nil
    ) async throws(Datadog.Failure) -> JSON {
        try await self.contract.v1.integration.aws.filtering.create(
            DatadogContracts14.V1.Integration.Aws.Filtering.Request.Create(accountId: accountId, namespace: namespace, tagFilterStr: tagFilterStr)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete(accountId: String? = nil, namespace: DatadogContracts14.V1.Integration.Aws.Filtering.Request.Delete.Namespace? = nil) async throws(Datadog.Failure) -> JSON {
        try await self.contract.v1.integration.aws.filtering.delete(DatadogContracts14.V1.Integration.Aws.Filtering.Request.Delete(accountId: accountId, namespace: namespace))
    }
}
