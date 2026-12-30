public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReorderRuleResourceData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ReorderRuleResourceData.TypeValue
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
            self.type = .arbitraryRule
        }

        private init(type: Datadog.ReorderRuleResourceData.TypeValue, id: String?) {
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.ReorderRuleResourceData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ReorderRuleResourceData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case arbitraryRule = "arbitrary_rule"
    }
}
