public import Coder
public import Datadog_Types_1
public import Datadog_Types_4
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentRuleDataAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var condition: Datadog.IncidentRuleQueryCondition?
        public var conditionTableType: Int64?
        public var conditions: [Datadog.IncidentRuleCondition]?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdByUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var deleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var enabled: Bool?
        public var executionType: Int64?
        public var incidentSettingsAssociationUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var matchAnyCondition: Bool?
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedByUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var orgId: Int64?
        public var taskId: String?
        public var taskPayload: String?
        public var trigger: String?

        public init(
            condition: Datadog.IncidentRuleQueryCondition? = nil,
            conditionTableType: Int64? = nil,
            conditions: [Datadog.IncidentRuleCondition]? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdByUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            deleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            enabled: Bool? = nil,
            executionType: Int64? = nil,
            incidentSettingsAssociationUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            matchAnyCondition: Bool? = nil,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedByUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            orgId: Int64? = nil,
            taskId: String? = nil,
            taskPayload: String? = nil,
            trigger: String? = nil
        ) {
            self.condition = condition
            self.conditionTableType = conditionTableType
            self.conditions = conditions
            self.created = created
            self.createdByUuid = createdByUuid
            self.deleted = deleted
            self.enabled = enabled
            self.executionType = executionType
            self.incidentSettingsAssociationUuid = incidentSettingsAssociationUuid
            self.matchAnyCondition = matchAnyCondition
            self.modified = modified
            self.modifiedByUuid = modifiedByUuid
            self.orgId = orgId
            self.taskId = taskId
            self.taskPayload = taskPayload
            self.trigger = trigger
        }
    }
}
