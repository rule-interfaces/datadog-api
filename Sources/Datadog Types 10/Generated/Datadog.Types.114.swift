public import Coder
public import Datadog_Types_1
public import Datadog_Types_3
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFlagSuggestionAttributes: Hashable, Sendable, JSON.Coded {
        public var action: String
        public var notificationRuleTargets: [String]
        public var property: String
        public var comment: String?
        public var environmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var suggestion: String?
        public var suggestionMetadata: Datadog.FeatureFlagSuggestionMetadataRequest?

        public init(
            action: String,
            notificationRuleTargets: [String],
            property: String,
            comment: String? = nil,
            environmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            suggestion: String? = nil,
            suggestionMetadata: Datadog.FeatureFlagSuggestionMetadataRequest? = nil
        ) {
            self.action = action
            self.notificationRuleTargets = notificationRuleTargets
            self.property = property
            self.comment = comment
            self.environmentId = environmentId
            self.suggestion = suggestion
            self.suggestionMetadata = suggestionMetadata
        }
    }
}
