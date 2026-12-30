public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimelineCellContentCaseCreated: Hashable, Sendable, JSON.Coded {
        public var caseKey: String
        public var assignee: String?
        public var attributes: [String: [String]]?
        public var notebookId: Int64?
        public var priority: String?
        public var splitFromCaseId: String?
        public var splitReason: String?
        public var statusName: String?
        public var title: String?
        public var type: String?

        public init(
            caseKey: String,
            assignee: String? = nil,
            attributes: [String: [String]]? = nil,
            notebookId: Int64? = nil,
            priority: String? = nil,
            splitFromCaseId: String? = nil,
            splitReason: String? = nil,
            statusName: String? = nil,
            title: String? = nil,
            type: String? = nil
        ) {
            self.caseKey = caseKey
            self.assignee = assignee
            self.attributes = attributes
            self.notebookId = notebookId
            self.priority = priority
            self.splitFromCaseId = splitFromCaseId
            self.splitReason = splitReason
            self.statusName = statusName
            self.title = title
            self.type = type
        }
    }
}
