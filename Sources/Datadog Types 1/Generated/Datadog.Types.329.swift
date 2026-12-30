public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CIAppCIError: Hashable, Sendable, JSON.Coded {
        public var domain: Datadog.CIAppCIError.Domain?
        public var message: String?
        public var stack: String?
        public var type: String?

        public init(domain: Datadog.CIAppCIError.Domain? = nil, message: String? = nil, stack: String? = nil, type: String? = nil) {
            self.domain = domain
            self.message = message
            self.stack = stack
            self.type = type
        }
    }
}

extension Datadog.CIAppCIError.Domain {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "provider": .provider
            case "user": .user
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .provider: "provider"
        case .user: "user"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Datadog.CIAppCIError {
    public enum Domain: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case provider
        case user
        case unknown
        case other(String)
    }
}
