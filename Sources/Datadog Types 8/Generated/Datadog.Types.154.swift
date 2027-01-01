public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestOptimizationFlakyTestsManagementPoliciesAutoDisableRule: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var status: Datadog.TestOptimizationFlakyTestsManagementPoliciesAutoDisableRule.Status?
        public var windowSeconds: Int64?

        public init(enabled: Bool? = nil, status: Datadog.TestOptimizationFlakyTestsManagementPoliciesAutoDisableRule.Status? = nil, windowSeconds: Int64? = nil) {
            self.enabled = enabled
            self.status = status
            self.windowSeconds = windowSeconds
        }
    }
}

extension Datadog.TestOptimizationFlakyTestsManagementPoliciesAutoDisableRule.Status {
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

extension Datadog.TestOptimizationFlakyTestsManagementPoliciesAutoDisableRule {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case quarantined
        case other(String)
    }
}
