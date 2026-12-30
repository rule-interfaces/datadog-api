public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureFlagApprovalRequiredAttributes: Hashable, Sendable, JSON.Coded {
        public var action: String
        public var property: String
        public var suggestion: String
        public var environmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var suggestionMetadata: Datadog.FeatureFlagSuggestionMetadata?

        public init(
            action: String,
            property: String,
            suggestion: String,
            environmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            suggestionMetadata: Datadog.FeatureFlagSuggestionMetadata? = nil
        ) {
            self.action = action
            self.property = property
            self.suggestion = suggestion
            self.environmentId = environmentId
            self.suggestionMetadata = suggestionMetadata
        }
    }
}
