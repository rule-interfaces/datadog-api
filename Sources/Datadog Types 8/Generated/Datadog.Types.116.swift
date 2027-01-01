public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeseriesAnomalyInvestigationQueryStatus: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var status: Datadog.TimeseriesAnomalyInvestigationQueryStatus.Status

        public init(name: String, status: Datadog.TimeseriesAnomalyInvestigationQueryStatus.Status) {
            self.name = name
            self.status = status
        }
    }
}

extension Datadog.TimeseriesAnomalyInvestigationQueryStatus.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "running": .running
            case "done": .done
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .running: "running"
        case .done: "done"
        case .other(let value): value
        }
    }
}

extension Datadog.TimeseriesAnomalyInvestigationQueryStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case done
        case other(String)
    }
}
