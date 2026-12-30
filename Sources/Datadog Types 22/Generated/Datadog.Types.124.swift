public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArbitraryRuleResponseData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ArbitraryRuleResponseData.TypeValue
        public var attributes: Datadog.ArbitraryRuleResponseDataAttributes?
        public var id: String?

        public init(attributes: Datadog.ArbitraryRuleResponseDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .arbitraryRule
        }

        private init(type: Datadog.ArbitraryRuleResponseData.TypeValue, attributes: Datadog.ArbitraryRuleResponseDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.ArbitraryRuleResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ArbitraryRuleResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case arbitraryRule = "arbitrary_rule"
    }
}
