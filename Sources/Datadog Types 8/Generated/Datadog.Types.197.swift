public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsBrowserError: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var name: String
        public var type: Datadog.SyntheticsBrowserError.TypeValue
        public var status: Int64?

        public init(description: String, name: String, type: Datadog.SyntheticsBrowserError.TypeValue, status: Int64? = nil) {
            self.description = description
            self.name = name
            self.type = type
            self.status = status
        }
    }
}

extension Datadog.SyntheticsBrowserError.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "network": .network
            case "js": .js
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .network: "network"
        case .js: "js"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsBrowserError {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case network
        case js
        case other(String)
    }
}
