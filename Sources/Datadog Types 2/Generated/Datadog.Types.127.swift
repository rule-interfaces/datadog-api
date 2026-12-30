public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var isProduction: Bool?
        public var observeFullEvaluationData: Bool?
        public var queries: [String]?
        public var requireFeatureFlagApproval: Bool?
        public var subjectAuthorizationOidcProviderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var subjectAuthorizationState: Datadog.EnvironmentAttributes.SubjectAuthorizationState?
        public var terraformManaged: Bool?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            name: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            isProduction: Bool? = nil,
            observeFullEvaluationData: Bool? = nil,
            queries: [String]? = nil,
            requireFeatureFlagApproval: Bool? = nil,
            subjectAuthorizationOidcProviderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            subjectAuthorizationState: Datadog.EnvironmentAttributes.SubjectAuthorizationState? = nil,
            terraformManaged: Bool? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.name = name
            self.createdAt = createdAt
            self.isProduction = isProduction
            self.observeFullEvaluationData = observeFullEvaluationData
            self.queries = queries
            self.requireFeatureFlagApproval = requireFeatureFlagApproval
            self.subjectAuthorizationOidcProviderId = subjectAuthorizationOidcProviderId
            self.subjectAuthorizationState = subjectAuthorizationState
            self.terraformManaged = terraformManaged
            self.updatedAt = updatedAt
        }
    }
}

extension Datadog.EnvironmentAttributes.SubjectAuthorizationState {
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

extension Datadog.EnvironmentAttributes {
    public enum SubjectAuthorizationState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}
