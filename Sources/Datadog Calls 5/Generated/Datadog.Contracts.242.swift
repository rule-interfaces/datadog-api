public import Coder
public import Datadog_Calls_1
public import Datadog_Contracts_9
public import Datadog_Types_15
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_9562

extension Datadog.Path.V2.FeatureFlag {
    public struct Variant: Sendable {
        package let contract: DatadogContracts.API
        package let featureFlagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let variantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.FeatureFlag {
    public func variant(_ variantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.FeatureFlag.Variant { .init(contract: contract, featureFlagId: featureFlagId, variantId: variantId) }
}

extension Datadog.Path.V2.FeatureFlag.Variant {
    public func update(data: Datadog.UpdateVariantData, creationSource: DatadogContracts9.V2.FeatureFlags.Variants.Request.UpdateQuery.CreationSource? = nil) async throws(Datadog.Failure) {
        _ = try await self.contract.v2.featureFlags.variants.update(
            featureFlagId: self.featureFlagId,
            variantId: self.variantId,
            DatadogContracts9.V2.FeatureFlags.Variants.Request.UpdateQuery(creationSource: creationSource),
            DatadogContracts9.V2.FeatureFlags.Variants.Request.Update(data: data)
        )
    }

    public func delete(creationSource: DatadogContracts9.V2.FeatureFlags.Variants.Request.DeleteQuery.CreationSource? = nil) async throws(Datadog.Failure) {
        _ = try await self.contract.v2.featureFlags.variants.delete(
            featureFlagId: self.featureFlagId,
            variantId: self.variantId,
            DatadogContracts9.V2.FeatureFlags.Variants.Request.DeleteQuery(creationSource: creationSource)
        )
    }

    public func updateReply(
        data: Datadog.UpdateVariantData,
        creationSource: DatadogContracts9.V2.FeatureFlags.Variants.Request.UpdateQuery.CreationSource? = nil
    ) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.v2.featureFlags.variants.update(
            featureFlagId: self.featureFlagId,
            variantId: self.variantId,
            DatadogContracts9.V2.FeatureFlags.Variants.Request.UpdateQuery(creationSource: creationSource),
            DatadogContracts9.V2.FeatureFlags.Variants.Request.Update(data: data)
        )
    }

    public func deleteReply(
        creationSource: DatadogContracts9.V2.FeatureFlags.Variants.Request.DeleteQuery.CreationSource? = nil
    ) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.v2.featureFlags.variants.delete(
            featureFlagId: self.featureFlagId,
            variantId: self.variantId,
            DatadogContracts9.V2.FeatureFlags.Variants.Request.DeleteQuery(creationSource: creationSource)
        )
    }
}
