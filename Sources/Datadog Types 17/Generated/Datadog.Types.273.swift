public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlakyTestHistory: Hashable, Sendable, JSON.Coded {
        public var commitSha: String
        public var status: String
        public var timestamp: Int64
        public var policyId: Datadog.FlakyTestHistory.PolicyId?
        public var policyMeta: Datadog.FlakyTestHistoryPolicyMeta?

        public init(commitSha: String, status: String, timestamp: Int64, policyId: Datadog.FlakyTestHistory.PolicyId? = nil, policyMeta: Datadog.FlakyTestHistoryPolicyMeta? = nil) {
            self.commitSha = commitSha
            self.status = status
            self.timestamp = timestamp
            self.policyId = policyId
            self.policyMeta = policyMeta
        }
    }
}

extension Datadog.FlakyTestHistory.PolicyId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ftm_policy.manual": .ftmPolicyManual
            case "ftm_policy.fixed": .ftmPolicyFixed
            case "ftm_policy.disable.failure_rate": .ftmPolicyDisableFailureRate
            case "ftm_policy.disable.branch_flake": .ftmPolicyDisableBranchFlake
            case "ftm_policy.disable.days_active": .ftmPolicyDisableDaysActive
            case "ftm_policy.quarantine.failure_rate": .ftmPolicyQuarantineFailureRate
            case "ftm_policy.quarantine.branch_flake": .ftmPolicyQuarantineBranchFlake
            case "ftm_policy.quarantine.days_active": .ftmPolicyQuarantineDaysActive
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ftmPolicyManual: "ftm_policy.manual"
        case .ftmPolicyFixed: "ftm_policy.fixed"
        case .ftmPolicyDisableFailureRate: "ftm_policy.disable.failure_rate"
        case .ftmPolicyDisableBranchFlake: "ftm_policy.disable.branch_flake"
        case .ftmPolicyDisableDaysActive: "ftm_policy.disable.days_active"
        case .ftmPolicyQuarantineFailureRate: "ftm_policy.quarantine.failure_rate"
        case .ftmPolicyQuarantineBranchFlake: "ftm_policy.quarantine.branch_flake"
        case .ftmPolicyQuarantineDaysActive: "ftm_policy.quarantine.days_active"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Datadog.FlakyTestHistory {
    public enum PolicyId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ftmPolicyManual
        case ftmPolicyFixed
        case ftmPolicyDisableFailureRate
        case ftmPolicyDisableBranchFlake
        case ftmPolicyDisableDaysActive
        case ftmPolicyQuarantineFailureRate
        case ftmPolicyQuarantineBranchFlake
        case ftmPolicyQuarantineDaysActive
        case unknown
        case other(String)
    }
}
