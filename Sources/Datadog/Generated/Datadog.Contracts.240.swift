public import Datadog_Calls_1
public import Datadog_Contracts_14
public import Datadog_Types_1
public import Datadog_Types_9
public import JSON

extension Datadog.Path.V1.Integration {
    public struct Aws: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Integration {
    public var aws: Datadog.Path.V1.Integration.Aws { .init(contract: contract) }
}

extension Datadog.Path.V1.Integration.Aws {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(accountId: String? = nil, roleName: String? = nil, accessKeyId: String? = nil) async throws(Datadog.Failure) -> Datadog.AWSAccountListResponse {
        try await self.contract.v1.integration.aws.list(DatadogContracts14.V1.Integration.Aws.Request.ListQuery(accountId: accountId, roleName: roleName, accessKeyId: accessKeyId))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        accessKeyId: String? = nil,
        accountId: String? = nil,
        accountSpecificNamespaceRules: [String: Bool]? = nil,
        cspmResourceCollectionEnabled: Bool? = nil,
        excludedRegions: [String]? = nil,
        extendedResourceCollectionEnabled: Bool? = nil,
        filterTags: [String]? = nil,
        hostTags: [String]? = nil,
        metricsCollectionEnabled: Bool? = nil,
        resourceCollectionEnabled: Bool? = nil,
        roleName: String? = nil,
        secretAccessKey: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.AWSAccountCreateResponse {
        try await self.contract.v1.integration.aws.create(
            DatadogContracts14.V1.Integration.Aws.Request.Create(
                accessKeyId: accessKeyId,
                accountId: accountId,
                accountSpecificNamespaceRules: accountSpecificNamespaceRules,
                cspmResourceCollectionEnabled: cspmResourceCollectionEnabled,
                excludedRegions: excludedRegions,
                extendedResourceCollectionEnabled: extendedResourceCollectionEnabled,
                filterTags: filterTags,
                hostTags: hostTags,
                metricsCollectionEnabled: metricsCollectionEnabled,
                resourceCollectionEnabled: resourceCollectionEnabled,
                roleName: roleName,
                secretAccessKey: secretAccessKey
            )
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(_ query: DatadogContracts14.V1.Integration.Aws.Request.UpdateQuery, _ request: DatadogContracts14.V1.Integration.Aws.Request.Update) async throws(Datadog.Failure) -> JSON {
        try await self.contract.v1.integration.aws.update(query, request)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete(accessKeyId: String? = nil, accountId: String? = nil, roleName: String? = nil) async throws(Datadog.Failure) -> JSON {
        try await self.contract.v1.integration.aws.delete(DatadogContracts14.V1.Integration.Aws.Request.Delete(accessKeyId: accessKeyId, accountId: accountId, roleName: roleName))
    }
}
