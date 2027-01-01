public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectNotificationSettings: Hashable, Sendable, JSON.Coded {
        public var destinations: [Int64]?
        public var enabled: Bool?
        public var notifyOnCaseAssignment: Bool?
        public var notifyOnCaseClosed: Bool?
        public var notifyOnCaseComment: Bool?
        public var notifyOnCaseCommentMention: Bool?
        public var notifyOnCasePriorityChange: Bool?
        public var notifyOnCaseStatusChange: Bool?
        public var notifyOnCaseUnassignment: Bool?

        public init(
            destinations: [Int64]? = nil,
            enabled: Bool? = nil,
            notifyOnCaseAssignment: Bool? = nil,
            notifyOnCaseClosed: Bool? = nil,
            notifyOnCaseComment: Bool? = nil,
            notifyOnCaseCommentMention: Bool? = nil,
            notifyOnCasePriorityChange: Bool? = nil,
            notifyOnCaseStatusChange: Bool? = nil,
            notifyOnCaseUnassignment: Bool? = nil
        ) {
            self.destinations = destinations
            self.enabled = enabled
            self.notifyOnCaseAssignment = notifyOnCaseAssignment
            self.notifyOnCaseClosed = notifyOnCaseClosed
            self.notifyOnCaseComment = notifyOnCaseComment
            self.notifyOnCaseCommentMention = notifyOnCaseCommentMention
            self.notifyOnCasePriorityChange = notifyOnCasePriorityChange
            self.notifyOnCaseStatusChange = notifyOnCaseStatusChange
            self.notifyOnCaseUnassignment = notifyOnCaseUnassignment
        }
    }
}
