public import Coder
public import Datadog_Types_1
public import Datadog_Types_12
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentTodoAttributes: Hashable, Sendable, JSON.Coded {
        public var assignees: [Datadog.IncidentTodoAssignee]
        public var content: String
        public var completed: String?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dueDate: String?
        public var incidentId: String?
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            assignees: [Datadog.IncidentTodoAssignee],
            content: String,
            completed: String? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dueDate: String? = nil,
            incidentId: String? = nil,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.assignees = assignees
            self.content = content
            self.completed = completed
            self.created = created
            self.dueDate = dueDate
            self.incidentId = incidentId
            self.modified = modified
        }
    }
}
