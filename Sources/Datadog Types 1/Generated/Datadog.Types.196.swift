public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayBudgetReportingSummary: Hashable, Sendable, JSON.Coded {
        public var exceededCapacityCount: Int64
        public var instanceCount: Int64
        public var limitMode: Datadog.AiGatewayBudgetReportingSummary.LimitMode
        public var overWarningThresholdCount: Int64
        public var totalCapacityMicrocents: Int64

        public init(
            exceededCapacityCount: Int64,
            instanceCount: Int64,
            limitMode: Datadog.AiGatewayBudgetReportingSummary.LimitMode,
            overWarningThresholdCount: Int64,
            totalCapacityMicrocents: Int64
        ) {
            self.exceededCapacityCount = exceededCapacityCount
            self.instanceCount = instanceCount
            self.limitMode = limitMode
            self.overWarningThresholdCount = overWarningThresholdCount
            self.totalCapacityMicrocents = totalCapacityMicrocents
        }
    }
}

extension Datadog.AiGatewayBudgetReportingSummary.LimitMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "shared": .shared
            case "per_instance": .perInstance
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .shared: "shared"
        case .perInstance: "per_instance"
        case .other(let value): value
        }
    }
}

extension Datadog.AiGatewayBudgetReportingSummary {
    public enum LimitMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case shared
        case perInstance
        case other(String)
    }
}
