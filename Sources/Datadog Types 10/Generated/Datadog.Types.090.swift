public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostTagKeySource: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CostTagKeySourceAttributes
        public var id: String
        public let type: Datadog.CostTagKeySource.TypeValue

        public init(attributes: Datadog.CostTagKeySourceAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .costTagKeySource
        }

        private init(attributes: Datadog.CostTagKeySourceAttributes, id: String, type: Datadog.CostTagKeySource.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CostTagKeySource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CostTagKeySource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case costTagKeySource = "cost_tag_key_source"
    }
}
