public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestRestrictionPolicyBinding: Hashable, Sendable, JSON.Coded {
        public var principals: [String]?
        public var relation: Datadog.SyntheticsTestRestrictionPolicyBinding.Relation?

        public init(principals: [String]? = nil, relation: Datadog.SyntheticsTestRestrictionPolicyBinding.Relation? = nil) {
            self.principals = principals
            self.relation = relation
        }
    }
}

extension Datadog.SyntheticsTestRestrictionPolicyBinding.Relation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "editor": .editor
            case "viewer": .viewer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .editor: "editor"
        case .viewer: "viewer"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsTestRestrictionPolicyBinding {
    public enum Relation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case editor
        case viewer
        case other(String)
    }
}
