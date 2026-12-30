public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HTTPBody: Hashable, Sendable, JSON.Coded {
        public var content: String?
        public var contentType: String?

        public init(content: String? = nil, contentType: String? = nil) {
            self.content = content
            self.contentType = contentType
        }
    }
}
