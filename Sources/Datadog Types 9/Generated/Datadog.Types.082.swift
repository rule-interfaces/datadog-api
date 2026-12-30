public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArbitraryRuleStatusResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ArbitraryRuleStatusResponseDataAttributes
        public var id: String
        public let type: Datadog.ArbitraryRuleStatusResponseData.TypeValue

        public init(attributes: Datadog.ArbitraryRuleStatusResponseDataAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .arbitraryRuleStatus
        }

        private init(attributes: Datadog.ArbitraryRuleStatusResponseDataAttributes, id: String, type: Datadog.ArbitraryRuleStatusResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ArbitraryRuleStatusResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ArbitraryRuleStatusResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case arbitraryRuleStatus = "arbitrary_rule_status"
    }
}
