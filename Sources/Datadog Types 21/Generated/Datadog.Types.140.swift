public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostmortemAttachmentRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var cells: [Datadog.PostmortemCell]?
        public var content: String?
        public var postmortemTemplateId: String?
        public var title: String?

        public init(cells: [Datadog.PostmortemCell]? = nil, content: String? = nil, postmortemTemplateId: String? = nil, title: String? = nil) {
            self.cells = cells
            self.content = content
            self.postmortemTemplateId = postmortemTemplateId
            self.title = title
        }
    }
}
