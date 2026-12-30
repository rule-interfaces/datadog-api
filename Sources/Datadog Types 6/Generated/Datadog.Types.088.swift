public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOBulkDeleteError: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var message: String
        public var timeframe: Datadog.SLOBulkDeleteError.Timeframe

        public init(id: String, message: String, timeframe: Datadog.SLOBulkDeleteError.Timeframe) {
            self.id = id
            self.message = message
            self.timeframe = timeframe
        }
    }
}

extension Datadog.SLOBulkDeleteError.Timeframe {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "7d": ._7D
            case "30d": ._30D
            case "90d": ._90D
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._7D: "7d"
        case ._30D: "30d"
        case ._90D: "90d"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension Datadog.SLOBulkDeleteError {
    public enum Timeframe: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _7D
        case _30D
        case _90D
        case all
        case other(String)
    }
}
