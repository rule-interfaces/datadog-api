public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApproveFlagSuggestionData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ApproveFlagSuggestionAttributes
        public let type: Datadog.ApproveFlagSuggestionData.TypeValue

        public init(attributes: Datadog.ApproveFlagSuggestionAttributes) {
            self.attributes = attributes
            self.type = .flagSuggestionEvents
        }

        private init(attributes: Datadog.ApproveFlagSuggestionAttributes, type: Datadog.ApproveFlagSuggestionData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ApproveFlagSuggestionData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ApproveFlagSuggestionData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flagSuggestionEvents = "flag-suggestion-events"
    }
}
