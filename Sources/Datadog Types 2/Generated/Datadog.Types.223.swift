public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ControlNotificationTarget: Hashable, Sendable, JSON.Coded {
        public var handle: String
        public var type: Datadog.ControlNotificationTarget.TypeValue

        public init(handle: String, type: Datadog.ControlNotificationTarget.TypeValue) {
            self.handle = handle
            self.type = type
        }
    }
}

extension Datadog.ControlNotificationTarget.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "email": .email
            case "slack": .slack
            case "at_mention": .atMention
            case "case": .`case`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "email"
        case .slack: "slack"
        case .atMention: "at_mention"
        case .`case`: "case"
        case .other(let value): value
        }
    }
}

extension Datadog.ControlNotificationTarget {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case slack
        case atMention
        case `case`
        case other(String)
    }
}
