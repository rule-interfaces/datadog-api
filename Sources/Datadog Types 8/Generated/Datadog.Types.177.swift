public import Coder
public import Datadog_Types_1
import Form_IETF_RFC_4122
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketCreationRuleActionResponse: Hashable, Sendable, JSON.Coded {
        public var maxTicketsPerDay: Int64
        public var projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var target: Datadog.TicketCreationRuleActionResponse.Target
        public var assigneeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var autoDisabledReason: String?
        public var fields: JSON?

        public init(
            maxTicketsPerDay: Int64,
            projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            target: Datadog.TicketCreationRuleActionResponse.Target,
            assigneeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            autoDisabledReason: String? = nil,
            fields: JSON? = nil
        ) {
            self.maxTicketsPerDay = maxTicketsPerDay
            self.projectId = projectId
            self.target = target
            self.assigneeId = assigneeId
            self.autoDisabledReason = autoDisabledReason
            self.fields = fields
        }
    }
}

extension Datadog.TicketCreationRuleActionResponse.Target {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "jira": .jira
            case "case_management": .caseManagement
            case "linear": .linear
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .jira: "jira"
        case .caseManagement: "case_management"
        case .linear: "linear"
        case .other(let value): value
        }
    }
}

extension Datadog.TicketCreationRuleActionResponse {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case jira
        case caseManagement
        case linear
        case other(String)
    }
}
