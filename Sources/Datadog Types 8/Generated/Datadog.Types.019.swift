public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateEnvironmentAttributes: Hashable, Sendable, JSON.Coded {
        public var isProduction: Bool?
        public var name: String?
        public var observeFullEvaluationData: Bool?
        public var queries: [String]?
        public var requireFeatureFlagApproval: Bool?
        public var subjectAuthorizationOidcProviderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var subjectAuthorizationState: Datadog.UpdateEnvironmentAttributes.SubjectAuthorizationState?

        public init(
            isProduction: Bool? = nil,
            name: String? = nil,
            observeFullEvaluationData: Bool? = nil,
            queries: [String]? = nil,
            requireFeatureFlagApproval: Bool? = nil,
            subjectAuthorizationOidcProviderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            subjectAuthorizationState: Datadog.UpdateEnvironmentAttributes.SubjectAuthorizationState? = nil
        ) {
            self.isProduction = isProduction
            self.name = name
            self.observeFullEvaluationData = observeFullEvaluationData
            self.queries = queries
            self.requireFeatureFlagApproval = requireFeatureFlagApproval
            self.subjectAuthorizationOidcProviderId = subjectAuthorizationOidcProviderId
            self.subjectAuthorizationState = subjectAuthorizationState
        }
    }
}

extension Datadog.UpdateEnvironmentAttributes.SubjectAuthorizationState {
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

extension Datadog.UpdateEnvironmentAttributes {
    public enum SubjectAuthorizationState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}
