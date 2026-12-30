public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentOutreachModeAttributes: Hashable, Sendable, JSON.Coded {
        public var mode: Datadog.SecurityAgentOutreachModeAttributes.Mode

        public init(mode: Datadog.SecurityAgentOutreachModeAttributes.Mode) {
            self.mode = mode
        }
    }
}

extension Datadog.SecurityAgentOutreachModeAttributes.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "manual": .manual
            case "automated": .automated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .manual: "manual"
        case .automated: "automated"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityAgentOutreachModeAttributes {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case manual
        case automated
        case other(String)
    }
}
