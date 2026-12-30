public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_13
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FindingCaseResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var assignedTo: Datadog.RelationshipToUser?
        public var attributes: [String: [String]]?
        public var closedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var creationSource: String?
        public var description: String?
        public var dueDate: String?
        public var insights: [Datadog.CaseInsightsItems]?
        public var jiraIssue: Datadog.FindingJiraIssue?
        public var key: String?
        public var linearIssue: Datadog.FindingLinearIssue?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var priority: String?
        public var servicenowTicket: Datadog.FindingServiceNowTicket?
        public var status: String?
        public var statusGroup: String?
        public var statusName: String?
        public var title: String?
        public var type: String?
        public var typeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        @inline(never)
        public init(
            archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            assignedTo: Datadog.RelationshipToUser? = nil,
            attributes: [String: [String]]? = nil,
            closedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            creationSource: String? = nil,
            description: String? = nil,
            dueDate: String? = nil,
            insights: [Datadog.CaseInsightsItems]? = nil,
            jiraIssue: Datadog.FindingJiraIssue? = nil,
            key: String? = nil,
            linearIssue: Datadog.FindingLinearIssue? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            priority: String? = nil,
            servicenowTicket: Datadog.FindingServiceNowTicket? = nil,
            status: String? = nil,
            statusGroup: String? = nil,
            statusName: String? = nil,
            title: String? = nil,
            type: String? = nil,
            typeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.archivedAt = archivedAt
            self.assignedTo = assignedTo
            self.attributes = attributes
            self.closedAt = closedAt
            self.createdAt = createdAt
            self.creationSource = creationSource
            self.description = description
            self.dueDate = dueDate
            self.insights = insights
            self.jiraIssue = jiraIssue
            self.key = key
            self.linearIssue = linearIssue
            self.modifiedAt = modifiedAt
            self.priority = priority
            self.servicenowTicket = servicenowTicket
            self.status = status
            self.statusGroup = statusGroup
            self.statusName = statusName
            self.title = title
            self.type = type
            self.typeId = typeId
        }
    }
}
