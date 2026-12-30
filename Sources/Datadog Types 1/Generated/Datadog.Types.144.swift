public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelGroupBinding: Hashable, Sendable, JSON.Coded {
        public var principals: [String]
        public var relation: Datadog.AiGatewayModelGroupBinding.Relation

        public init(principals: [String], relation: Datadog.AiGatewayModelGroupBinding.Relation) {
            self.principals = principals
            self.relation = relation
        }
    }
}

extension Datadog.AiGatewayModelGroupBinding.Relation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "viewer": .viewer
            case "runner": .runner
            case "editor": .editor
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .viewer: "viewer"
        case .runner: "runner"
        case .editor: "editor"
        case .other(let value): value
        }
    }
}

extension Datadog.AiGatewayModelGroupBinding {
    public enum Relation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case viewer
        case runner
        case editor
        case other(String)
    }
}
