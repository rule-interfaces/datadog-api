public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationRuleActionData: Hashable, Sendable, JSON.Coded {
        public var agentType: String?
        public var assignedAgentId: String?
        public var handle: String?
        public var integrationType: Datadog.AutomationRuleActionData.IntegrationType?
        public var templateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            agentType: String? = nil,
            assignedAgentId: String? = nil,
            handle: String? = nil,
            integrationType: Datadog.AutomationRuleActionData.IntegrationType? = nil,
            templateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.agentType = agentType
            self.assignedAgentId = assignedAgentId
            self.handle = handle
            self.integrationType = integrationType
            self.templateId = templateId
        }
    }
}

extension Datadog.AutomationRuleActionData.IntegrationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "JIRA": .jira
            case "SERVICENOW": .servicenow
            case "LINEAR": .linear
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .jira: "JIRA"
        case .servicenow: "SERVICENOW"
        case .linear: "LINEAR"
        case .other(let value): value
        }
    }
}

extension Datadog.AutomationRuleActionData {
    public enum IntegrationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case jira
        case servicenow
        case linear
        case other(String)
    }
}
