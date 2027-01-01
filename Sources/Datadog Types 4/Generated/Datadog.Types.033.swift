public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentNotificationTemplateUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var category: String?
        public var content: String?
        public var name: String?
        public var subject: String?

        public init(category: String? = nil, content: String? = nil, name: String? = nil, subject: String? = nil) {
            self.category = category
            self.content = content
            self.name = name
            self.subject = subject
        }
    }
}
