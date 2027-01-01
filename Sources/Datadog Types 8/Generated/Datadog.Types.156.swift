public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestOptimizationFlakyTestsManagementPoliciesDisabledFailureRateRule: Hashable, Sendable, JSON.Coded {
        public var branches: [String]?
        public var enabled: Bool?
        public var minRuns: Int64?
        public var status: Datadog.TestOptimizationFlakyTestsManagementPoliciesDisabledFailureRateRule.Status?
        public var threshold: Double?

        public init(
            branches: [String]? = nil,
            enabled: Bool? = nil,
            minRuns: Int64? = nil,
            status: Datadog.TestOptimizationFlakyTestsManagementPoliciesDisabledFailureRateRule.Status? = nil,
            threshold: Double? = nil
        ) {
            self.branches = branches
            self.enabled = enabled
            self.minRuns = minRuns
            self.status = status
            self.threshold = threshold
        }
    }
}

extension Datadog.TestOptimizationFlakyTestsManagementPoliciesDisabledFailureRateRule.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "quarantined": .quarantined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .quarantined: "quarantined"
        case .other(let value): value
        }
    }
}

extension Datadog.TestOptimizationFlakyTestsManagementPoliciesDisabledFailureRateRule {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case quarantined
        case other(String)
    }
}
