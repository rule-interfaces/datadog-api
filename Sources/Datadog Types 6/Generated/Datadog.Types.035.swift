public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgGroupPolicyCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var content: JSON
        public var policyName: String
        public var enforcementTier: Datadog.OrgGroupPolicyCreateAttributes.EnforcementTier?
        public var policyType: Datadog.OrgGroupPolicyCreateAttributes.PolicyType?

        public init(
            content: JSON,
            policyName: String,
            enforcementTier: Datadog.OrgGroupPolicyCreateAttributes.EnforcementTier? = nil,
            policyType: Datadog.OrgGroupPolicyCreateAttributes.PolicyType? = nil
        ) {
            self.content = content
            self.policyName = policyName
            self.enforcementTier = enforcementTier
            self.policyType = policyType
        }
    }
}

extension Datadog.OrgGroupPolicyCreateAttributes.EnforcementTier {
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

extension Datadog.OrgGroupPolicyCreateAttributes.PolicyType {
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

extension Datadog.OrgGroupPolicyCreateAttributes {
    public enum EnforcementTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case overrideAllowed
        case groupManaged
        case delegate
        case other(String)
    }
}

extension Datadog.OrgGroupPolicyCreateAttributes {
    public enum PolicyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case orgConfig
        case role
        case other(String)
    }
}
