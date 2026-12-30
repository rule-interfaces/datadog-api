public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1User: Hashable, Sendable, JSON.Coded {
        public var accessRole: Datadog.V1User.AccessRole?
        public var disabled: Bool?
        public var email: String?
        public var handle: String?
        public var icon: String?
        public var name: String?
        public var verified: Bool?

        public init(accessRole: Datadog.V1User.AccessRole? = nil, disabled: Bool? = nil, email: String? = nil, handle: String? = nil, icon: String? = nil, name: String? = nil, verified: Bool? = nil) {
            self.accessRole = accessRole
            self.disabled = disabled
            self.email = email
            self.handle = handle
            self.icon = icon
            self.name = name
            self.verified = verified
        }
    }
}

extension Datadog.V1User.AccessRole {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "st": .st
            case "adm": .adm
            case "ro": .ro
            case "ERROR": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .st: "st"
        case .adm: "adm"
        case .ro: "ro"
        case .error: "ERROR"
        case .other(let value): value
        }
    }
}

extension Datadog.V1User {
    public enum AccessRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case st
        case adm
        case ro
        case error
        case other(String)
    }
}
