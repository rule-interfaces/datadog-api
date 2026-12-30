public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_9
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_9562

extension Datadog.Path.V2.FeatureFlag {
    public struct Environment: Sendable {
        package let contract: DatadogContracts.API
        package let featureFlagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let environmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.FeatureFlag {
    public func environment(_ environmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.FeatureFlag.Environment {
        .init(contract: contract, featureFlagId: featureFlagId, environmentId: environmentId)
    }
}

extension Datadog.Path.V2.FeatureFlag.Environment {
    public func disable() async throws(Datadog.Failure) { _ = try await self.contract.v2.featureFlags.environments.disable(featureFlagId: self.featureFlagId, environmentId: self.environmentId) }

    public func enable() async throws(Datadog.Failure) { _ = try await self.contract.v2.featureFlags.environments.enable(featureFlagId: self.featureFlagId, environmentId: self.environmentId) }

    public func disableReply() async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.v2.featureFlags.environments.disable(featureFlagId: self.featureFlagId, environmentId: self.environmentId)
    }

    public func enableReply() async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.v2.featureFlags.environments.enable(featureFlagId: self.featureFlagId, environmentId: self.environmentId)
    }
}
