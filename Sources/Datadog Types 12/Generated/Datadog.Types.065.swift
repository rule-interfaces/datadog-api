public import Coder
public import Datadog_Types_1
public import Datadog_Types_4
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentRuleDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var condition: Datadog.IncidentRuleQueryCondition
        public var conditionTableType: Int64
        public var enabled: Bool
        public var executionType: Int64
        public var taskId: Datadog.IncidentRuleDataAttributesRequest.TaskId
        public var taskPayload: String
        public var conditions: [Datadog.IncidentRuleCondition]?
        public var incidentTypeUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var matchAnyCondition: Bool?
        public var trigger: Datadog.IncidentRuleDataAttributesRequest.Trigger?

        public init(
            condition: Datadog.IncidentRuleQueryCondition,
            conditionTableType: Int64,
            enabled: Bool,
            executionType: Int64,
            taskId: Datadog.IncidentRuleDataAttributesRequest.TaskId,
            taskPayload: String,
            conditions: [Datadog.IncidentRuleCondition]? = nil,
            incidentTypeUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            matchAnyCondition: Bool? = nil,
            trigger: Datadog.IncidentRuleDataAttributesRequest.Trigger? = nil
        ) {
            self.condition = condition
            self.conditionTableType = conditionTableType
            self.enabled = enabled
            self.executionType = executionType
            self.taskId = taskId
            self.taskPayload = taskPayload
            self.conditions = conditions
            self.incidentTypeUuid = incidentTypeUuid
            self.matchAnyCondition = matchAnyCondition
            self.trigger = trigger
        }
    }
}

extension Datadog.IncidentRuleDataAttributesRequest.TaskId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "jira-create-issue-job": .jiraCreateIssueJob
            case "notify-incident-handles-job": .notifyIncidentHandlesJob
            case "servicenow-create-incident-job": .servicenowCreateIncidentJob
            case "slack-create-channel-job": .slackCreateChannelJob
            case "zoom-create-meeting-job": .zoomCreateMeetingJob
            case "google-meet-create-meeting-job": .googleMeetCreateMeetingJob
            case "workflow-automation-job": .workflowAutomationJob
            case "ms-teams-create-meeting-job": .msTeamsCreateMeetingJob
            case "google-chat-create-space-job": .googleChatCreateSpaceJob
            case "zoom-suppress-summarization-job": .zoomSuppressSummarizationJob
            case "ms-teams-suppress-summarization-job": .msTeamsSuppressSummarizationJob
            case "google-meet-suppress-summarization-job": .googleMeetSuppressSummarizationJob
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .jiraCreateIssueJob: "jira-create-issue-job"
        case .notifyIncidentHandlesJob: "notify-incident-handles-job"
        case .servicenowCreateIncidentJob: "servicenow-create-incident-job"
        case .slackCreateChannelJob: "slack-create-channel-job"
        case .zoomCreateMeetingJob: "zoom-create-meeting-job"
        case .googleMeetCreateMeetingJob: "google-meet-create-meeting-job"
        case .workflowAutomationJob: "workflow-automation-job"
        case .msTeamsCreateMeetingJob: "ms-teams-create-meeting-job"
        case .googleChatCreateSpaceJob: "google-chat-create-space-job"
        case .zoomSuppressSummarizationJob: "zoom-suppress-summarization-job"
        case .msTeamsSuppressSummarizationJob: "ms-teams-suppress-summarization-job"
        case .googleMeetSuppressSummarizationJob: "google-meet-suppress-summarization-job"
        case .other(let value): value
        }
    }
}

extension Datadog.IncidentRuleDataAttributesRequest.Trigger {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "incident_saved_trigger": .incidentSavedTrigger
            case "incident_created_trigger": .incidentCreatedTrigger
            case "incident_modified_trigger": .incidentModifiedTrigger
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .incidentSavedTrigger: "incident_saved_trigger"
        case .incidentCreatedTrigger: "incident_created_trigger"
        case .incidentModifiedTrigger: "incident_modified_trigger"
        case .other(let value): value
        }
    }
}

extension Datadog.IncidentRuleDataAttributesRequest {
    public enum TaskId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case jiraCreateIssueJob
        case notifyIncidentHandlesJob
        case servicenowCreateIncidentJob
        case slackCreateChannelJob
        case zoomCreateMeetingJob
        case googleMeetCreateMeetingJob
        case workflowAutomationJob
        case msTeamsCreateMeetingJob
        case googleChatCreateSpaceJob
        case zoomSuppressSummarizationJob
        case msTeamsSuppressSummarizationJob
        case googleMeetSuppressSummarizationJob
        case other(String)
    }
}

extension Datadog.IncidentRuleDataAttributesRequest {
    public enum Trigger: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case incidentSavedTrigger
        case incidentCreatedTrigger
        case incidentModifiedTrigger
        case other(String)
    }
}
