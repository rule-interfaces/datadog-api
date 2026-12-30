public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_19
public import Datadog_Types_6
public import Datadog_Types_7
public import Datadog_Types_8
public import JSON

extension Datadog {
    public enum RoutingRuleAction: Hashable, Sendable, JSON.Coded {
        indirect case sendSlackMessageAction(Datadog.SendSlackMessageAction)
        indirect case sendTeamsMessageAction(Datadog.SendTeamsMessageAction)
        indirect case triggerWorkflowAutomationAction(Datadog.TriggerWorkflowAutomationAction)
        indirect case routingRuleEscalationPolicyAction(Datadog.RoutingRuleEscalationPolicyAction)
        indirect case routingRuleRerouteToTeamAction(Datadog.RoutingRuleRerouteToTeamAction)
        case other(JSON)
    }
}

extension Datadog.RoutingRuleAction {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("send_teams_message") { return .sendTeamsMessageAction(try Datadog.SendTeamsMessageAction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("send_slack_message") { return .sendSlackMessageAction(try Datadog.SendSlackMessageAction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("workflow") { return .triggerWorkflowAutomationAction(try Datadog.TriggerWorkflowAutomationAction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("escalation_policy") { return .routingRuleEscalationPolicyAction(try Datadog.RoutingRuleEscalationPolicyAction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("reroute_to_team") { return .routingRuleRerouteToTeamAction(try Datadog.RoutingRuleRerouteToTeamAction.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .sendSlackMessageAction(let value): try Datadog.SendSlackMessageAction.coder.json(value)
                case .sendTeamsMessageAction(let value): try Datadog.SendTeamsMessageAction.coder.json(value)
                case .triggerWorkflowAutomationAction(let value): try Datadog.TriggerWorkflowAutomationAction.coder.json(value)
                case .routingRuleEscalationPolicyAction(let value): try Datadog.RoutingRuleEscalationPolicyAction.coder.json(value)
                case .routingRuleRerouteToTeamAction(let value): try Datadog.RoutingRuleRerouteToTeamAction.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
