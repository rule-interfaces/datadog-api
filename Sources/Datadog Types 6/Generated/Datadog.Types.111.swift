public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgGroupPolicyAttributes: Hashable, Sendable, JSON.Coded {
        public var enforcementTier: Datadog.OrgGroupPolicyAttributes.EnforcementTier
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var policyName: String
        public var policyType: Datadog.OrgGroupPolicyAttributes.PolicyType
        public var content: JSON?

        public init(
            enforcementTier: Datadog.OrgGroupPolicyAttributes.EnforcementTier,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            policyName: String,
            policyType: Datadog.OrgGroupPolicyAttributes.PolicyType,
            content: JSON? = nil
        ) {
            self.enforcementTier = enforcementTier
            self.modifiedAt = modifiedAt
            self.policyName = policyName
            self.policyType = policyType
            self.content = content
        }
    }
}

extension Datadog.OrgGroupPolicyAttributes.EnforcementTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OVERRIDE_ALLOWED": .overrideAllowed
            case "GROUP_MANAGED": .groupManaged
            case "DELEGATE": .delegate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .overrideAllowed: "OVERRIDE_ALLOWED"
        case .groupManaged: "GROUP_MANAGED"
        case .delegate: "DELEGATE"
        case .other(let value): value
        }
    }
}

extension Datadog.OrgGroupPolicyAttributes.PolicyType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "org_config": .orgConfig
            case "role": .role
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .orgConfig: "org_config"
        case .role: "role"
        case .other(let value): value
        }
    }
}

extension Datadog.OrgGroupPolicyAttributes {
    public enum EnforcementTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case overrideAllowed
        case groupManaged
        case delegate
        case other(String)
    }
}

extension Datadog.OrgGroupPolicyAttributes {
    public enum PolicyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case orgConfig
        case role
        case other(String)
    }
}
