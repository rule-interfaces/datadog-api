public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CSMThreatsAgentEventsWarning: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var detail: String?
        public var title: String?

        public init(code: String? = nil, detail: String? = nil, title: String? = nil) {
            self.code = code
            self.detail = detail
            self.title = title
        }
    }
}
