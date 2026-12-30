public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationRuleAction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AutomationRuleActionData
        public var type: Datadog.AutomationRuleAction.TypeValue

        public init(data: Datadog.AutomationRuleActionData, type: Datadog.AutomationRuleAction.TypeValue) {
            self.data = data
            self.type = type
        }
    }
}

extension Datadog.AutomationRuleAction.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EXECUTE_WORKFLOW": .executeWorkflow
            case "ASSIGN_AGENT": .assignAgent
            case "ROUTE_TO_INTEGRATION": .routeToIntegration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .executeWorkflow: "EXECUTE_WORKFLOW"
        case .assignAgent: "ASSIGN_AGENT"
        case .routeToIntegration: "ROUTE_TO_INTEGRATION"
        case .other(let value): value
        }
    }
}

extension Datadog.AutomationRuleAction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case executeWorkflow
        case assignAgent
        case routeToIntegration
        case other(String)
    }
}
