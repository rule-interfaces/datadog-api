public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOOverallStatuses: Hashable, Sendable, JSON.Coded {
        public var error: String?
        public var errorBudgetRemaining: Double?
        public var indexedAt: Int64?
        public var rawErrorBudgetRemaining: Datadog.SLORawErrorBudgetRemaining?
        public var spanPrecision: Int64?
        public var state: Datadog.SLOOverallStatuses.State?
        public var status: Double?
        public var target: Double?
        public var timeframe: Datadog.SLOOverallStatuses.Timeframe?

        public init(
            error: String? = nil,
            errorBudgetRemaining: Double? = nil,
            indexedAt: Int64? = nil,
            rawErrorBudgetRemaining: Datadog.SLORawErrorBudgetRemaining? = nil,
            spanPrecision: Int64? = nil,
            state: Datadog.SLOOverallStatuses.State? = nil,
            status: Double? = nil,
            target: Double? = nil,
            timeframe: Datadog.SLOOverallStatuses.Timeframe? = nil
        ) {
            self.error = error
            self.errorBudgetRemaining = errorBudgetRemaining
            self.indexedAt = indexedAt
            self.rawErrorBudgetRemaining = rawErrorBudgetRemaining
            self.spanPrecision = spanPrecision
            self.state = state
            self.status = status
            self.target = target
            self.timeframe = timeframe
        }
    }
}

extension Datadog.SLOOverallStatuses.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "breached": .breached
            case "warning": .warning
            case "ok": .ok
            case "no_data": .noData
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .breached: "breached"
        case .warning: "warning"
        case .ok: "ok"
        case .noData: "no_data"
        case .other(let value): value
        }
    }
}

extension Datadog.SLOOverallStatuses.Timeframe {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "7d": ._7D
            case "30d": ._30D
            case "90d": ._90D
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._7D: "7d"
        case ._30D: "30d"
        case ._90D: "90d"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension Datadog.SLOOverallStatuses {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case breached
        case warning
        case ok
        case noData
        case other(String)
    }
}

extension Datadog.SLOOverallStatuses {
    public enum Timeframe: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _7D
        case _30D
        case _90D
        case custom
        case other(String)
    }
}
