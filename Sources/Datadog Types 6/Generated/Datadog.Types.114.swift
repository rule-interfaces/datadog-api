public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgGroupPolicySuggestionAttributes: Hashable, Sendable, JSON.Coded {
        public var consensusRatio: Double
        public var policyName: String
        public var recommendedValue: JSON
        public var status: Datadog.OrgGroupPolicySuggestionAttributes.Status

        public init(consensusRatio: Double, policyName: String, recommendedValue: JSON, status: Datadog.OrgGroupPolicySuggestionAttributes.Status) {
            self.consensusRatio = consensusRatio
            self.policyName = policyName
            self.recommendedValue = recommendedValue
            self.status = status
        }
    }
}

extension Datadog.OrgGroupPolicySuggestionAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "accepted": .accepted
            case "dismissed": .dismissed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .accepted: "accepted"
        case .dismissed: "dismissed"
        case .other(let value): value
        }
    }
}

extension Datadog.OrgGroupPolicySuggestionAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case accepted
        case dismissed
        case other(String)
    }
}
