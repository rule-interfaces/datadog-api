public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnitCostCreateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.UnitCostRequestAttributes
        public let type: Datadog.UnitCostCreateRequestData.TypeValue

        public init(attributes: Datadog.UnitCostRequestAttributes) {
            self.attributes = attributes
            self.type = .unitCost
        }

        private init(attributes: Datadog.UnitCostRequestAttributes, type: Datadog.UnitCostCreateRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.UnitCostCreateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UnitCostCreateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unitCost = "unit_cost"
    }
}
