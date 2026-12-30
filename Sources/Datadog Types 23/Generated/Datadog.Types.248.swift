public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMultipleRulesetsResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GetMultipleRulesetsResponseDataAttributes
        public var id: String
        public let type: Datadog.GetMultipleRulesetsResponseData.TypeValue

        public init(attributes: Datadog.GetMultipleRulesetsResponseDataAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .getMultipleRulesetsResponse
        }

        private init(attributes: Datadog.GetMultipleRulesetsResponseDataAttributes, id: String, type: Datadog.GetMultipleRulesetsResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.GetMultipleRulesetsResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GetMultipleRulesetsResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case getMultipleRulesetsResponse = "get_multiple_rulesets_response"
    }
}
