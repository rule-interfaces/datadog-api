import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutcomesResponseIncludedItem: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.OutcomesResponseIncludedItem.TypeValue.rule)
        public let type: Datadog.OutcomesResponseIncludedItem.TypeValue
        public var attributes: Datadog.OutcomesResponseIncludedRuleAttributes?
        public var id: String?

        public init(attributes: Datadog.OutcomesResponseIncludedRuleAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .rule
        }

        private init(type: Datadog.OutcomesResponseIncludedItem.TypeValue, attributes: Datadog.OutcomesResponseIncludedRuleAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.OutcomesResponseIncludedItem.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OutcomesResponseIncludedItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rule
    }
}
