public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorTrackingSkipReasonAttributes: Hashable, Sendable, JSON.Coded {
        public var category: String
        public var explanations: [String: Datadog.ErrorTrackingSkipReasonExplanation]
        public var severity: Datadog.ErrorTrackingSkipReasonAttributes.Severity
        public var title: String
        public var managedIn: Datadog.ErrorTrackingSkipReasonAttributes.ManagedIn?

        public init(
            category: String,
            explanations: [String: Datadog.ErrorTrackingSkipReasonExplanation],
            severity: Datadog.ErrorTrackingSkipReasonAttributes.Severity,
            title: String,
            managedIn: Datadog.ErrorTrackingSkipReasonAttributes.ManagedIn? = nil
        ) {
            self.category = category
            self.explanations = explanations
            self.severity = severity
            self.title = title
            self.managedIn = managedIn
        }
    }
}

extension Datadog.ErrorTrackingSkipReasonAttributes.ManagedIn {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rules": .rules
            case "rate_limits": .rateLimits
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rules: "rules"
        case .rateLimits: "rate_limits"
        case .other(let value): value
        }
    }
}

extension Datadog.ErrorTrackingSkipReasonAttributes.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "needs_attention": .needsAttention
            case "by_design": .byDesign
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .needsAttention: "needs_attention"
        case .byDesign: "by_design"
        case .other(let value): value
        }
    }
}

extension Datadog.ErrorTrackingSkipReasonAttributes {
    public enum ManagedIn: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rules
        case rateLimits
        case other(String)
    }
}

extension Datadog.ErrorTrackingSkipReasonAttributes {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case needsAttention
        case byDesign
        case other(String)
    }
}
