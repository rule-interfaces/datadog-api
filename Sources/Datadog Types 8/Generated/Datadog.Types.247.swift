public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeseriesAnomalyInvestigationFormulaLimit: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var order: Datadog.TimeseriesAnomalyInvestigationFormulaLimit.Order?

        public init(count: Int64? = nil, order: Datadog.TimeseriesAnomalyInvestigationFormulaLimit.Order? = nil) {
            self.count = count
            self.order = order
        }
    }
}

extension Datadog.TimeseriesAnomalyInvestigationFormulaLimit.Order {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "desc": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .desc: "desc"
        case .other(let value): value
        }
    }
}

extension Datadog.TimeseriesAnomalyInvestigationFormulaLimit {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}
