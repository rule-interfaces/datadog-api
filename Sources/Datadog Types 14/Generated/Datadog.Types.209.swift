public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOHistorySLIData: Hashable, Sendable, JSON.Coded {
        public var errorBudgetRemaining: [String: Double]?
        public var errors: [Datadog.SLOHistoryResponseErrorWithType]?
        public var group: String?
        public var history: [[Double]]?
        public var monitorModified: Int64?
        public var monitorType: String?
        public var name: String?
        public var precision: [String: Double]?
        public var preview: Bool?
        public var sliValue: Double?
        public var spanPrecision: Double?
        public var uptime: Double?

        public init(
            errorBudgetRemaining: [String: Double]? = nil,
            errors: [Datadog.SLOHistoryResponseErrorWithType]? = nil,
            group: String? = nil,
            history: [[Double]]? = nil,
            monitorModified: Int64? = nil,
            monitorType: String? = nil,
            name: String? = nil,
            precision: [String: Double]? = nil,
            preview: Bool? = nil,
            sliValue: Double? = nil,
            spanPrecision: Double? = nil,
            uptime: Double? = nil
        ) {
            self.errorBudgetRemaining = errorBudgetRemaining
            self.errors = errors
            self.group = group
            self.history = history
            self.monitorModified = monitorModified
            self.monitorType = monitorType
            self.name = name
            self.precision = precision
            self.preview = preview
            self.sliValue = sliValue
            self.spanPrecision = spanPrecision
            self.uptime = uptime
        }
    }
}
