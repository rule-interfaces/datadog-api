public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOStatus: Hashable, Sendable, JSON.Coded {
        public var calculationError: String?
        public var errorBudgetRemaining: Double?
        public var indexedAt: Int64?
        public var rawErrorBudgetRemaining: Datadog.SLORawErrorBudgetRemaining?
        public var sli: Double?
        public var spanPrecision: Int64?
        public var state: Datadog.SLOStatus.State?

        public init(
            calculationError: String? = nil,
            errorBudgetRemaining: Double? = nil,
            indexedAt: Int64? = nil,
            rawErrorBudgetRemaining: Datadog.SLORawErrorBudgetRemaining? = nil,
            sli: Double? = nil,
            spanPrecision: Int64? = nil,
            state: Datadog.SLOStatus.State? = nil
        ) {
            self.calculationError = calculationError
            self.errorBudgetRemaining = errorBudgetRemaining
            self.indexedAt = indexedAt
            self.rawErrorBudgetRemaining = rawErrorBudgetRemaining
            self.sli = sli
            self.spanPrecision = spanPrecision
            self.state = state
        }
    }
}

extension Datadog.SLOStatus.State {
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

extension Datadog.SLOStatus {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case breached
        case warning
        case ok
        case noData
        case other(String)
    }
}
