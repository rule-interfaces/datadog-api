public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimelineCellContentComment: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var attachments: [Datadog.TimelineCellContentCommentAttachment]?

        public init(message: String, attachments: [Datadog.TimelineCellContentCommentAttachment]? = nil) {
            self.message = message
            self.attachments = attachments
        }
    }
}
