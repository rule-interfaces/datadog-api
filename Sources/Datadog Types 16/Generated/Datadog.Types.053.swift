public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFlagSuggestionData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CreateFlagSuggestionAttributes
        public let type: Datadog.CreateFlagSuggestionData.TypeValue

        public init(attributes: Datadog.CreateFlagSuggestionAttributes) {
            self.attributes = attributes
            self.type = .flagSuggestions
        }

        private init(attributes: Datadog.CreateFlagSuggestionAttributes, type: Datadog.CreateFlagSuggestionData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CreateFlagSuggestionData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateFlagSuggestionData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flagSuggestions = "flag-suggestions"
    }
}
