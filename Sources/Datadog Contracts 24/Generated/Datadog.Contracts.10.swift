public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts24.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct User: User.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.UserListResponse
            func create(_ request: DatadogContracts24.V1.User.Request.Create) async throws(Datadog.Failure) -> Datadog.V1UserResponse
            func get(userHandle: String) async throws(Datadog.Failure) -> Datadog.V1UserResponse
            func update(userHandle: String, _ request: DatadogContracts24.V1.User.Request.Update) async throws(Datadog.Failure) -> Datadog.V1UserResponse
            func delete(userHandle: String) async throws(Datadog.Failure) -> Datadog.UserDisableResponse
        }
    }
}

extension DatadogContracts24.V1.User: HTTP.Interface {}

extension DatadogContracts24.V1.User.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/user"
    }
}

extension DatadogContracts24.V1.User.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/user"
        HTTP.Body.json(DatadogContracts24.V1.User.Request.Create.self)
    }
}

extension DatadogContracts24.V1.User.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/user"
        \.userHandle
    }
}

extension DatadogContracts24.V1.User.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/user"
        \.userHandle
        HTTP.Body.json(DatadogContracts24.V1.User.Request.Update.self)
    }
}

extension DatadogContracts24.V1.User.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/user"
        \.userHandle
    }
}

extension DatadogContracts24.V1.User {
    public enum Request {}
}

extension DatadogContracts24.V1.User.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var accessRole: DatadogContracts24.V1.User.Request.Create.AccessRole?
        public var disabled: Bool?
        public var email: String?
        public var handle: String?
        public var icon: String?
        public var name: String?
        public var verified: Bool?

        public init(
            accessRole: DatadogContracts24.V1.User.Request.Create.AccessRole? = nil,
            disabled: Bool? = nil,
            email: String? = nil,
            handle: String? = nil,
            icon: String? = nil,
            name: String? = nil,
            verified: Bool? = nil
        ) {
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

extension DatadogContracts24.V1.User.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var accessRole: DatadogContracts24.V1.User.Request.Update.AccessRole?
        public var disabled: Bool?
        public var email: String?
        public var handle: String?
        public var icon: String?
        public var name: String?
        public var verified: Bool?

        public init(
            accessRole: DatadogContracts24.V1.User.Request.Update.AccessRole? = nil,
            disabled: Bool? = nil,
            email: String? = nil,
            handle: String? = nil,
            icon: String? = nil,
            name: String? = nil,
            verified: Bool? = nil
        ) {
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

extension DatadogContracts24.V1.User.Request.Create.AccessRole {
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

extension DatadogContracts24.V1.User.Request.Create {
    public enum AccessRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case st
        case adm
        case ro
        case error
        case other(String)
    }
}

extension DatadogContracts24.V1.User.Request.Update.AccessRole {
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

extension DatadogContracts24.V1.User.Request.Update {
    public enum AccessRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case st
        case adm
        case ro
        case error
        case other(String)
    }
}
