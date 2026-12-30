public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePageRequestDataAttributesTarget: Hashable, Sendable, JSON.Coded {
        public var identifier: String?
        public var type: Datadog.CreatePageRequestDataAttributesTarget.TypeValue?

        public init(identifier: String? = nil, type: Datadog.CreatePageRequestDataAttributesTarget.TypeValue? = nil) {
            self.identifier = identifier
            self.type = type
        }
    }
}

extension Datadog.CreatePageRequestDataAttributesTarget.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "team_id": .teamId
            case "team_handle": .teamHandle
            case "user_id": .userId
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .teamId: "team_id"
        case .teamHandle: "team_handle"
        case .userId: "user_id"
        case .other(let value): value
        }
    }
}

extension Datadog.CreatePageRequestDataAttributesTarget {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case teamId
        case teamHandle
        case userId
        case other(String)
    }
}
