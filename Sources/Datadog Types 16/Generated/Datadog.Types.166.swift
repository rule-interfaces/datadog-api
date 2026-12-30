public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultInboxRuleDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DefaultInboxRuleAttributesResponse
        public var id: String
        public let type: Datadog.DefaultInboxRuleDataResponse.TypeValue

        public init(attributes: Datadog.DefaultInboxRuleAttributesResponse, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .defaultInboxRules
        }

        private init(attributes: Datadog.DefaultInboxRuleAttributesResponse, id: String, type: Datadog.DefaultInboxRuleDataResponse.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.DefaultInboxRuleDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DefaultInboxRuleDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case defaultInboxRules = "default_inbox_rules"
    }
}
