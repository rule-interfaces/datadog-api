public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostTagKey: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CostTagKeyAttributes
        public var id: String
        public let type: Datadog.CostTagKey.TypeValue

        public init(attributes: Datadog.CostTagKeyAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .costTagKey
        }

        private init(attributes: Datadog.CostTagKeyAttributes, id: String, type: Datadog.CostTagKey.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CostTagKey.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CostTagKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case costTagKey = "cost_tag_key"
    }
}
