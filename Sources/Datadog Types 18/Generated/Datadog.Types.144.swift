import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectedCost: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.ProjectedCost.TypeValue.projectedCost)
        public let type: Datadog.ProjectedCost.TypeValue
        public var attributes: Datadog.ProjectedCostAttributes?
        public var id: String?

        public init(attributes: Datadog.ProjectedCostAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .projectedCost
        }

        private init(type: Datadog.ProjectedCost.TypeValue, attributes: Datadog.ProjectedCostAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.ProjectedCost.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ProjectedCost {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case projectedCost = "projected_cost"
    }
}
