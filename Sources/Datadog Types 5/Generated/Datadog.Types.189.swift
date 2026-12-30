public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorFormulaAndFunctionAggregateQueryJoinCondition: Hashable, Sendable, JSON.Coded {
        public var augmentAttribute: String
        public var baseAttribute: String
        public var joinType: Datadog.MonitorFormulaAndFunctionAggregateQueryJoinCondition.JoinType

        public init(augmentAttribute: String, baseAttribute: String, joinType: Datadog.MonitorFormulaAndFunctionAggregateQueryJoinCondition.JoinType) {
            self.augmentAttribute = augmentAttribute
            self.baseAttribute = baseAttribute
            self.joinType = joinType
        }
    }
}

extension Datadog.MonitorFormulaAndFunctionAggregateQueryJoinCondition.JoinType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inner": .inner
            case "left": .left
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inner: "inner"
        case .left: "left"
        case .other(let value): value
        }
    }
}

extension Datadog.MonitorFormulaAndFunctionAggregateQueryJoinCondition {
    public enum JoinType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inner
        case left
        case other(String)
    }
}
