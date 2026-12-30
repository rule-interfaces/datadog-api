public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventsResponseMetadataPage: Hashable, Sendable, JSON.Coded {
        public var after: String?

        public init(after: String? = nil) {
            self.after = after
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventsWarning: Hashable, Sendable, JSON.Coded {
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
