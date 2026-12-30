public import Datadog_Calls_1
import Datadog_Contracts_22
public import Datadog_Types_1

extension Datadog.Path.V1.Integration.Aws {
    public struct GenerateNewExternalId: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Integration.Aws {
    public var generateNewExternalId: Datadog.Path.V1.Integration.Aws.GenerateNewExternalId { .init(contract: contract) }
}

extension Datadog.Path.V1.Integration.Aws.GenerateNewExternalId {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(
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
        try await self.contract.v1.integration.aws.generateNewExternalId.update(
            DatadogContracts22.V1.Integration.Aws.GenerateNewExternalId.Request.Update(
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
}
