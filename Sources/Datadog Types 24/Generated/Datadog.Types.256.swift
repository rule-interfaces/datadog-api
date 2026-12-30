public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_14
public import Datadog_Types_15
public import Datadog_Types_16
public import Datadog_Types_17
public import Datadog_Types_18
public import Datadog_Types_19
public import Datadog_Types_2
public import Datadog_Types_21
public import Datadog_Types_5
public import Datadog_Types_7
public import Datadog_Types_9
public import JSON

extension Datadog {
    public enum Trigger: Hashable, Sendable, JSON.Coded {
        indirect case agentTriggerWrapper(Datadog.AgentTriggerWrapper)
        indirect case apiTriggerWrapper(Datadog.APITriggerWrapper)
        indirect case appTriggerWrapper(Datadog.AppTriggerWrapper)
        indirect case caseTriggerWrapper(Datadog.CaseTriggerWrapper)
        indirect case changeEventTriggerWrapper(Datadog.ChangeEventTriggerWrapper)
        indirect case databaseMonitoringTriggerWrapper(Datadog.DatabaseMonitoringTriggerWrapper)
        indirect case datastoreTriggerWrapper(Datadog.DatastoreTriggerWrapper)
        indirect case dashboardTriggerWrapper(Datadog.DashboardTriggerWrapper)
        indirect case formTriggerWrapper(Datadog.FormTriggerWrapper)
        indirect case githubWebhookTriggerWrapper(Datadog.GithubWebhookTriggerWrapper)
        indirect case incidentCreatedTriggerWrapper(Datadog.IncidentCreatedTriggerWrapper)
        indirect case incidentImpactCreatedTriggerWrapper(Datadog.IncidentImpactCreatedTriggerWrapper)
        indirect case incidentImpactUpdatedTriggerWrapper(Datadog.IncidentImpactUpdatedTriggerWrapper)
        indirect case incidentPostmortemUpdatedTriggerWrapper(Datadog.IncidentPostmortemUpdatedTriggerWrapper)
        indirect case incidentResponderCreatedTriggerWrapper(Datadog.IncidentResponderCreatedTriggerWrapper)
        indirect case incidentSavedTriggerWrapper(Datadog.IncidentSavedTriggerWrapper)
        indirect case incidentScheduleTriggerWrapper(Datadog.IncidentScheduleTriggerWrapper)
        indirect case incidentTriggerWrapper(Datadog.IncidentTriggerWrapper)
        indirect case monitorTriggerWrapper(Datadog.MonitorTriggerWrapper)
        indirect case notebookTriggerWrapper(Datadog.NotebookTriggerWrapper)
        indirect case onCallShiftChangeTriggerWrapper(Datadog.OnCallShiftChangeTriggerWrapper)
        indirect case onCallTriggerWrapper(Datadog.OnCallTriggerWrapper)
        indirect case scheduleTriggerWrapper(Datadog.ScheduleTriggerWrapper)
        indirect case securityTriggerWrapper(Datadog.SecurityTriggerWrapper)
        indirect case selfServiceTriggerWrapper(Datadog.SelfServiceTriggerWrapper)
        indirect case slackTriggerWrapper(Datadog.SlackTriggerWrapper)
        indirect case softwareCatalogTriggerWrapper(Datadog.SoftwareCatalogTriggerWrapper)
        indirect case workflowTriggerWrapper(Datadog.WorkflowTriggerWrapper)
        case other(JSON)
    }
}

extension Datadog.Trigger {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["agentTrigger"]) { return .agentTriggerWrapper(try Datadog.AgentTriggerWrapper.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["apiTrigger"]) { return .apiTriggerWrapper(try Datadog.APITriggerWrapper.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["appTrigger"]) { return .appTriggerWrapper(try Datadog.AppTriggerWrapper.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["caseTrigger"]) { return .caseTriggerWrapper(try Datadog.CaseTriggerWrapper.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["changeEventTrigger"]) { return .changeEventTriggerWrapper(try Datadog.ChangeEventTriggerWrapper.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["databaseMonitoringTrigger"]) { return .databaseMonitoringTriggerWrapper(try Datadog.DatabaseMonitoringTriggerWrapper.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["datastoreTrigger"]) { return .datastoreTriggerWrapper(try Datadog.DatastoreTriggerWrapper.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["dashboardTrigger"]) { return .dashboardTriggerWrapper(try Datadog.DashboardTriggerWrapper.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["formTrigger"]) { return .formTriggerWrapper(try Datadog.FormTriggerWrapper.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["githubWebhookTrigger"]) { return .githubWebhookTriggerWrapper(try Datadog.GithubWebhookTriggerWrapper.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["incidentCreatedTrigger"]) { return .incidentCreatedTriggerWrapper(try Datadog.IncidentCreatedTriggerWrapper.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["incidentImpactCreatedTrigger"]) {
                    return .incidentImpactCreatedTriggerWrapper(try Datadog.IncidentImpactCreatedTriggerWrapper.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["incidentImpactUpdatedTrigger"]) {
                    return .incidentImpactUpdatedTriggerWrapper(try Datadog.IncidentImpactUpdatedTriggerWrapper.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["incidentPostmortemUpdatedTrigger"]) {
                    return .incidentPostmortemUpdatedTriggerWrapper(try Datadog.IncidentPostmortemUpdatedTriggerWrapper.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["incidentResponderCreatedTrigger"]) {
                    return .incidentResponderCreatedTriggerWrapper(try Datadog.IncidentResponderCreatedTriggerWrapper.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["incidentSavedTrigger"]) { return .incidentSavedTriggerWrapper(try Datadog.IncidentSavedTriggerWrapper.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["incidentScheduleTrigger"]) { return .incidentScheduleTriggerWrapper(try Datadog.IncidentScheduleTriggerWrapper.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["incidentTrigger"]) { return .incidentTriggerWrapper(try Datadog.IncidentTriggerWrapper.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["monitorTrigger"]) { return .monitorTriggerWrapper(try Datadog.MonitorTriggerWrapper.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["notebookTrigger"]) { return .notebookTriggerWrapper(try Datadog.NotebookTriggerWrapper.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["onCallShiftChangeTrigger"]) { return .onCallShiftChangeTriggerWrapper(try Datadog.OnCallShiftChangeTriggerWrapper.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["onCallTrigger"]) { return .onCallTriggerWrapper(try Datadog.OnCallTriggerWrapper.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["scheduleTrigger"]) { return .scheduleTriggerWrapper(try Datadog.ScheduleTriggerWrapper.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["securityTrigger"]) { return .securityTriggerWrapper(try Datadog.SecurityTriggerWrapper.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["selfServiceTrigger"]) { return .selfServiceTriggerWrapper(try Datadog.SelfServiceTriggerWrapper.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["slackTrigger"]) { return .slackTriggerWrapper(try Datadog.SlackTriggerWrapper.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["softwareCatalogTrigger"]) { return .softwareCatalogTriggerWrapper(try Datadog.SoftwareCatalogTriggerWrapper.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["workflowTrigger"]) { return .workflowTriggerWrapper(try Datadog.WorkflowTriggerWrapper.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .agentTriggerWrapper(let value): try Datadog.AgentTriggerWrapper.coder.json(value)
                case .apiTriggerWrapper(let value): try Datadog.APITriggerWrapper.coder.json(value)
                case .appTriggerWrapper(let value): try Datadog.AppTriggerWrapper.coder.json(value)
                case .caseTriggerWrapper(let value): try Datadog.CaseTriggerWrapper.coder.json(value)
                case .changeEventTriggerWrapper(let value): try Datadog.ChangeEventTriggerWrapper.coder.json(value)
                case .databaseMonitoringTriggerWrapper(let value): try Datadog.DatabaseMonitoringTriggerWrapper.coder.json(value)
                case .datastoreTriggerWrapper(let value): try Datadog.DatastoreTriggerWrapper.coder.json(value)
                case .dashboardTriggerWrapper(let value): try Datadog.DashboardTriggerWrapper.coder.json(value)
                case .formTriggerWrapper(let value): try Datadog.FormTriggerWrapper.coder.json(value)
                case .githubWebhookTriggerWrapper(let value): try Datadog.GithubWebhookTriggerWrapper.coder.json(value)
                case .incidentCreatedTriggerWrapper(let value): try Datadog.IncidentCreatedTriggerWrapper.coder.json(value)
                case .incidentImpactCreatedTriggerWrapper(let value): try Datadog.IncidentImpactCreatedTriggerWrapper.coder.json(value)
                case .incidentImpactUpdatedTriggerWrapper(let value): try Datadog.IncidentImpactUpdatedTriggerWrapper.coder.json(value)
                case .incidentPostmortemUpdatedTriggerWrapper(let value): try Datadog.IncidentPostmortemUpdatedTriggerWrapper.coder.json(value)
                case .incidentResponderCreatedTriggerWrapper(let value): try Datadog.IncidentResponderCreatedTriggerWrapper.coder.json(value)
                case .incidentSavedTriggerWrapper(let value): try Datadog.IncidentSavedTriggerWrapper.coder.json(value)
                case .incidentScheduleTriggerWrapper(let value): try Datadog.IncidentScheduleTriggerWrapper.coder.json(value)
                case .incidentTriggerWrapper(let value): try Datadog.IncidentTriggerWrapper.coder.json(value)
                case .monitorTriggerWrapper(let value): try Datadog.MonitorTriggerWrapper.coder.json(value)
                case .notebookTriggerWrapper(let value): try Datadog.NotebookTriggerWrapper.coder.json(value)
                case .onCallShiftChangeTriggerWrapper(let value): try Datadog.OnCallShiftChangeTriggerWrapper.coder.json(value)
                case .onCallTriggerWrapper(let value): try Datadog.OnCallTriggerWrapper.coder.json(value)
                case .scheduleTriggerWrapper(let value): try Datadog.ScheduleTriggerWrapper.coder.json(value)
                case .securityTriggerWrapper(let value): try Datadog.SecurityTriggerWrapper.coder.json(value)
                case .selfServiceTriggerWrapper(let value): try Datadog.SelfServiceTriggerWrapper.coder.json(value)
                case .slackTriggerWrapper(let value): try Datadog.SlackTriggerWrapper.coder.json(value)
                case .softwareCatalogTriggerWrapper(let value): try Datadog.SoftwareCatalogTriggerWrapper.coder.json(value)
                case .workflowTriggerWrapper(let value): try Datadog.WorkflowTriggerWrapper.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
