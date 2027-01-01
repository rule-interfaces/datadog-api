public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VersionHistoryUpdate: Hashable, Sendable, JSON.Coded {
        public var change: String?
        public var field: String?
        public var type: Datadog.VersionHistoryUpdate.TypeValue?

        public init(change: String? = nil, field: String? = nil, type: Datadog.VersionHistoryUpdate.TypeValue? = nil) {
            self.change = change
            self.field = field
            self.type = type
        }
    }
}

extension Datadog.VersionHistoryUpdate.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create": .create
            case "update": .update
            case "delete": .delete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .create: "create"
        case .update: "update"
        case .delete: "delete"
        case .other(let value): value
        }
    }
}

extension Datadog.VersionHistoryUpdate {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case create
        case update
        case delete
        case other(String)
    }
}
