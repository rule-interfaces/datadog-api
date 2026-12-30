public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureFlagEnvironmentListItem: Hashable, Sendable, JSON.Coded {
        public var environmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var status: Datadog.FeatureFlagEnvironmentListItem.Status
        public var defaultAllocationKey: String?
        public var defaultVariantId: String?
        public var environmentName: String?
        public var environmentQueries: [String]?
        public var isProduction: Bool?
        public var observeFullEvaluationData: Bool?
        public var overrideAllocationKey: String?
        public var overrideVariantId: String?
        public var pendingSuggestionId: String?
        public var requireFeatureFlagApproval: Bool?
        public var subjectAuthorizationOidcProviderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var subjectAuthorizationState: Datadog.FeatureFlagEnvironmentListItem.SubjectAuthorizationState?

        public init(
            environmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            status: Datadog.FeatureFlagEnvironmentListItem.Status,
            defaultAllocationKey: String? = nil,
            defaultVariantId: String? = nil,
            environmentName: String? = nil,
            environmentQueries: [String]? = nil,
            isProduction: Bool? = nil,
            observeFullEvaluationData: Bool? = nil,
            overrideAllocationKey: String? = nil,
            overrideVariantId: String? = nil,
            pendingSuggestionId: String? = nil,
            requireFeatureFlagApproval: Bool? = nil,
            subjectAuthorizationOidcProviderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            subjectAuthorizationState: Datadog.FeatureFlagEnvironmentListItem.SubjectAuthorizationState? = nil
        ) {
            self.environmentId = environmentId
            self.status = status
            self.defaultAllocationKey = defaultAllocationKey
            self.defaultVariantId = defaultVariantId
            self.environmentName = environmentName
            self.environmentQueries = environmentQueries
            self.isProduction = isProduction
            self.observeFullEvaluationData = observeFullEvaluationData
            self.overrideAllocationKey = overrideAllocationKey
            self.overrideVariantId = overrideVariantId
            self.pendingSuggestionId = pendingSuggestionId
            self.requireFeatureFlagApproval = requireFeatureFlagApproval
            self.subjectAuthorizationOidcProviderId = subjectAuthorizationOidcProviderId
            self.subjectAuthorizationState = subjectAuthorizationState
        }
    }
}

extension Datadog.FeatureFlagEnvironmentListItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "DISABLED": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .disabled: "DISABLED"
        case .other(let value): value
        }
    }
}

extension Datadog.FeatureFlagEnvironmentListItem.SubjectAuthorizationState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "enabled": .enabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .enabled: "enabled"
        case .other(let value): value
        }
    }
}

extension Datadog.FeatureFlagEnvironmentListItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension Datadog.FeatureFlagEnvironmentListItem {
    public enum SubjectAuthorizationState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}
