public import Coder
public import Datadog_Types_1
public import Datadog_Types_3
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureFlagSuggestionMetadata: Hashable, Sendable, JSON.Coded {
        public var allowDraftReorder: Bool?
        public var experimentAction: Datadog.FeatureFlagSuggestionExperimentAction?
        public var experimentActionRequestFingerprint: String?
        public var variantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            allowDraftReorder: Bool? = nil,
            experimentAction: Datadog.FeatureFlagSuggestionExperimentAction? = nil,
            experimentActionRequestFingerprint: String? = nil,
            variantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.allowDraftReorder = allowDraftReorder
            self.experimentAction = experimentAction
            self.experimentActionRequestFingerprint = experimentActionRequestFingerprint
            self.variantId = variantId
        }
    }
}
