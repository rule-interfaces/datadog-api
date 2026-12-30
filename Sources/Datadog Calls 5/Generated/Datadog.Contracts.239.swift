public import Coder
public import Datadog_Calls_1
public import Datadog_Contracts_9
public import Datadog_Types_10
public import Datadog_Types_19
public import IETF_RFC_9562

extension Datadog.Path.V2.FeatureFlag {
    public struct Variants: Sendable {
        package let contract: DatadogContracts.API
        package let featureFlagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.FeatureFlag {
    public var variants: Datadog.Path.V2.FeatureFlag.Variants { .init(contract: contract, featureFlagId: featureFlagId) }
}

extension Datadog.Path.V2.FeatureFlag.Variants {
    public func create(
        data: Datadog.CreateVariantData,
        creationSource: DatadogContracts9.V2.FeatureFlags.Variants.Request.CreateQuery.CreationSource? = nil
    ) async throws(Datadog.Failure) -> Datadog.VariantResponse {
        try await self.contract.v2.featureFlags.variants.create(
            featureFlagId: self.featureFlagId,
            DatadogContracts9.V2.FeatureFlags.Variants.Request.CreateQuery(creationSource: creationSource),
            DatadogContracts9.V2.FeatureFlags.Variants.Request.Create(data: data)
        )
    }
}
