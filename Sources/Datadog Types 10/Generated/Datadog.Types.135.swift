public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultRulesetsPerLanguageData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DefaultRulesetsPerLanguageDataAttributes
        public var id: String
        public let type: Datadog.DefaultRulesetsPerLanguageData.TypeValue

        public init(attributes: Datadog.DefaultRulesetsPerLanguageDataAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .defaultRulesetsPerLanguage
        }

        private init(attributes: Datadog.DefaultRulesetsPerLanguageDataAttributes, id: String, type: Datadog.DefaultRulesetsPerLanguageData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.DefaultRulesetsPerLanguageData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DefaultRulesetsPerLanguageData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case defaultRulesetsPerLanguage
    }
}
