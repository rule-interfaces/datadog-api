public import Coder
public import Datadog_Types_1
public import Datadog_Types_17
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureFlagSuggestion: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.FeatureFlagSuggestionAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.FeatureFlagSuggestion.TypeValue

        public init(attributes: Datadog.FeatureFlagSuggestionAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .flagSuggestions
        }

        private init(attributes: Datadog.FeatureFlagSuggestionAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.FeatureFlagSuggestion.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.FeatureFlagSuggestion.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FeatureFlagSuggestion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flagSuggestions = "flag-suggestions"
    }
}
