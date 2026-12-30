import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelationResponseMeta: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        @Named("includeCount")
        public var includeCount: Int64?

        public init(count: Int64? = nil, includeCount: Int64? = nil) {
            self.count = count
            self.includeCount = includeCount
        }
    }
}
