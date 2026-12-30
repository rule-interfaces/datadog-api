import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleHygieneActionAttributes: Hashable, Sendable, JSON.Coded {
        public var action: Datadog.SecurityMonitoringRuleHygieneActionAttributes.Action
        @Named("appliesToRuleCompatibleVersion")
        public var appliesToRuleCompatibleVersion: Int64
        public var note: String
        @Named("actionAuthorId")
        public var actionAuthorId: String?
        @Named("actionId")
        public var actionId: String?
        @Named("createdAt")
        public var createdAt: Int64?

        public init(
            action: Datadog.SecurityMonitoringRuleHygieneActionAttributes.Action,
            appliesToRuleCompatibleVersion: Int64,
            note: String,
            actionAuthorId: String? = nil,
            actionId: String? = nil,
            createdAt: Int64? = nil
        ) {
            self.action = action
            self.appliesToRuleCompatibleVersion = appliesToRuleCompatibleVersion
            self.note = note
            self.actionAuthorId = actionAuthorId
            self.actionId = actionId
            self.createdAt = createdAt
        }
    }
}

extension Datadog.SecurityMonitoringRuleHygieneActionAttributes.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MUTED": .muted
            case "ACK": .ack
            case "NO_ACTION": .noAction
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .muted: "MUTED"
        case .ack: "ACK"
        case .noAction: "NO_ACTION"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityMonitoringRuleHygieneActionAttributes {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case muted
        case ack
        case noAction
        case other(String)
    }
}
