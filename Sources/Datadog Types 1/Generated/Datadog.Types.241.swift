public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayDeletionEffect: Hashable, Sendable, JSON.Coded {
        public var action: Datadog.AiGatewayDeletionEffect.Action
        public var detail: String
        public var id: String
        public var kind: Datadog.AiGatewayDeletionEffect.Kind
        public var name: String
        public var resourceId: String?

        public init(action: Datadog.AiGatewayDeletionEffect.Action, detail: String, id: String, kind: Datadog.AiGatewayDeletionEffect.Kind, name: String, resourceId: String? = nil) {
            self.action = action
            self.detail = detail
            self.id = id
            self.kind = kind
            self.name = name
            self.resourceId = resourceId
        }
    }
}

extension Datadog.AiGatewayDeletionEffect.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "delete": .delete
            case "pause": .pause
            case "update": .update
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .delete: "delete"
        case .pause: "pause"
        case .update: "update"
        case .other(let value): value
        }
    }
}

extension Datadog.AiGatewayDeletionEffect.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "route": .route
            case "policy": .policy
            case "binding": .binding
            case "catalog": .catalog
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .route: "route"
        case .policy: "policy"
        case .binding: "binding"
        case .catalog: "catalog"
        case .other(let value): value
        }
    }
}

extension Datadog.AiGatewayDeletionEffect {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case delete
        case pause
        case update
        case other(String)
    }
}

extension Datadog.AiGatewayDeletionEffect {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case route
        case policy
        case binding
        case catalog
        case other(String)
    }
}
