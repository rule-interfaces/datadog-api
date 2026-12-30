public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReorderRulesetResourceData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ReorderRulesetResourceData.TypeValue
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
            self.type = .ruleset
        }

        private init(type: Datadog.ReorderRulesetResourceData.TypeValue, id: String?) {
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.ReorderRulesetResourceData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ReorderRulesetResourceData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ruleset
    }
}
