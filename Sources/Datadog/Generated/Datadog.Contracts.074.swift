public import Coder
public import Datadog_Calls_1
public import Datadog_Contracts_4
public import Datadog_Types_20
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_9562

extension Datadog.Path.V2.FeatureFlag.Environment {
    public struct Allocations: Sendable {
        package let contract: DatadogContracts.API
        package let featureFlagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let environmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.FeatureFlag.Environment {
    public var allocations: Datadog.Path.V2.FeatureFlag.Environment.Allocations { .init(contract: contract, featureFlagId: featureFlagId, environmentId: environmentId) }
}

extension Datadog.Path.V2.FeatureFlag.Environment.Allocations {
    public func create(data: Datadog.AllocationDataRequest) async throws(Datadog.Failure) -> DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Reply.CreateReply {
        try await self.contract.v2.featureFlags.environments.allocations.create(
            featureFlagId: self.featureFlagId,
            environmentId: self.environmentId,
            DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Request.Create(data: data)
        ).body
    }

    public func replace(
        data: [Datadog.AllocationDataRequest],
        defaultVariantKey: String? = nil
    ) async throws(Datadog.Failure) -> DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Reply.ReplaceReply {
        try await self.contract.v2.featureFlags.environments.allocations.replace(
            featureFlagId: self.featureFlagId,
            environmentId: self.environmentId,
            DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Request.ReplaceQuery(defaultVariantKey: defaultVariantKey),
            DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Request.Replace(data: data)
        ).body
    }

    public func createReply(
        data: Datadog.AllocationDataRequest
    ) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Reply.CreateReply> {
        try await self.contract.v2.featureFlags.environments.allocations.create(
            featureFlagId: self.featureFlagId,
            environmentId: self.environmentId,
            DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Request.Create(data: data)
        )
    }

    public func replaceReply(
        data: [Datadog.AllocationDataRequest],
        defaultVariantKey: String? = nil
    ) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Reply.ReplaceReply> {
        try await self.contract.v2.featureFlags.environments.allocations.replace(
            featureFlagId: self.featureFlagId,
            environmentId: self.environmentId,
            DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Request.ReplaceQuery(defaultVariantKey: defaultVariantKey),
            DatadogContracts4.V2.FeatureFlags.Environments.Allocations.Request.Replace(data: data)
        )
    }
}
