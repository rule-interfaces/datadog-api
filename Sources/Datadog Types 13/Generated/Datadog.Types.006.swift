public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RejectFlagSuggestionData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RejectFlagSuggestionAttributes
        public let type: Datadog.RejectFlagSuggestionData.TypeValue

        public init(attributes: Datadog.RejectFlagSuggestionAttributes) {
            self.attributes = attributes
            self.type = .flagSuggestionEvents
        }

        private init(attributes: Datadog.RejectFlagSuggestionAttributes, type: Datadog.RejectFlagSuggestionData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.RejectFlagSuggestionData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RejectFlagSuggestionData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flagSuggestionEvents = "flag-suggestion-events"
    }
}
