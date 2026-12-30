import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KindResponseMeta: Hashable, Sendable, JSON.Coded {
        public var count: Int64?

        public init(count: Int64? = nil) {
            self.count = count
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KindObj: Hashable, Sendable, JSON.Coded {
        public var kind: String
        public var description: String?
        @Named("displayName")
        public var displayName: String?

        public init(kind: String, description: String? = nil, displayName: String? = nil) {
            self.kind = kind
            self.description = description
            self.displayName = displayName
        }
    }
}
