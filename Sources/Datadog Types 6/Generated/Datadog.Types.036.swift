public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgGroupPolicyUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var content: JSON?
        public var enforcementTier: Datadog.OrgGroupPolicyUpdateAttributes.EnforcementTier?
        public var policyName: String?

        public init(content: JSON? = nil, enforcementTier: Datadog.OrgGroupPolicyUpdateAttributes.EnforcementTier? = nil, policyName: String? = nil) {
            self.content = content
            self.enforcementTier = enforcementTier
            self.policyName = policyName
        }
    }
}

extension Datadog.OrgGroupPolicyUpdateAttributes.EnforcementTier {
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

extension Datadog.OrgGroupPolicyUpdateAttributes {
    public enum EnforcementTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case overrideAllowed
        case groupManaged
        case delegate
        case other(String)
    }
}
