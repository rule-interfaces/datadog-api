public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_9
public import Datadog_Types_13
public import Datadog_Types_23
public import Datadog_Types_9
public import IETF_RFC_9562

extension Datadog.Path.V2.FeatureFlags {
    public struct Suggestion: Sendable {
        package let contract: DatadogContracts.API
        package let suggestionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.FeatureFlags {
    public func suggestion(_ suggestionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.FeatureFlags.Suggestion { .init(contract: contract, suggestionId: suggestionId) }
}

extension Datadog.Path.V2.FeatureFlags.Suggestion {
    public func get() async throws(Datadog.Failure) -> Datadog.FeatureFlagSuggestionResponse { try await self.contract.v2.featureFlags.suggestions.get(suggestionId: self.suggestionId) }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.featureFlags.suggestions.delete(suggestionId: self.suggestionId) }

    public func apply() async throws(Datadog.Failure) -> Datadog.FeatureFlagSuggestionResponse { try await self.contract.v2.featureFlags.suggestions.apply(suggestionId: self.suggestionId) }

    public func approve(data: Datadog.ApproveFlagSuggestionData) async throws(Datadog.Failure) -> Datadog.FeatureFlagSuggestionResponse {
        try await self.contract.v2.featureFlags.suggestions.approve(suggestionId: self.suggestionId, DatadogContracts9.V2.FeatureFlags.Suggestions.Request.Approve(data: data))
    }

    public func reject(data: Datadog.RejectFlagSuggestionData) async throws(Datadog.Failure) -> Datadog.FeatureFlagSuggestionResponse {
        try await self.contract.v2.featureFlags.suggestions.reject(suggestionId: self.suggestionId, DatadogContracts9.V2.FeatureFlags.Suggestions.Request.Reject(data: data))
    }
}
