public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostTag: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CostTagAttributes
        public var id: String
        public let type: Datadog.CostTag.TypeValue

        public init(attributes: Datadog.CostTagAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .costTag
        }

        private init(attributes: Datadog.CostTagAttributes, id: String, type: Datadog.CostTag.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CostTag.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CostTag {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case costTag = "cost_tag"
    }
}
