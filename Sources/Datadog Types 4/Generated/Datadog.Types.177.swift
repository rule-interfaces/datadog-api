public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InterfaceAttributes: Hashable, Sendable, JSON.Coded {
        public var alias: String?
        public var description: String?
        public var index: Int64?
        public var ipAddresses: [String]?
        public var macAddress: String?
        public var name: String?
        public var status: Datadog.InterfaceAttributes.Status?

        public init(
            alias: String? = nil,
            description: String? = nil,
            index: Int64? = nil,
            ipAddresses: [String]? = nil,
            macAddress: String? = nil,
            name: String? = nil,
            status: Datadog.InterfaceAttributes.Status? = nil
        ) {
            self.alias = alias
            self.description = description
            self.index = index
            self.ipAddresses = ipAddresses
            self.macAddress = macAddress
            self.name = name
            self.status = status
        }
    }
}

extension Datadog.InterfaceAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "up": .up
            case "down": .down
            case "warning": .warning
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .up: "up"
        case .down: "down"
        case .warning: "warning"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension Datadog.InterfaceAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case up
        case down
        case warning
        case off
        case other(String)
    }
}
