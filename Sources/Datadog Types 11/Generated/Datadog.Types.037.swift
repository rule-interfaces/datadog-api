public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMultipleRulesetsRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.GetMultipleRulesetsRequestData.TypeValue
        public var attributes: Datadog.GetMultipleRulesetsRequestDataAttributes?
        public var id: String?

        public init(attributes: Datadog.GetMultipleRulesetsRequestDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .getMultipleRulesetsRequest
        }

        private init(type: Datadog.GetMultipleRulesetsRequestData.TypeValue, attributes: Datadog.GetMultipleRulesetsRequestDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.GetMultipleRulesetsRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GetMultipleRulesetsRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case getMultipleRulesetsRequest = "get_multiple_rulesets_request"
    }
}
