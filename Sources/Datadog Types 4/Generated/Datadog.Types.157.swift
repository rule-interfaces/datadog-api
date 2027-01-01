public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentationSimpleSearchMetaPage: Hashable, Sendable, JSON.Coded {
        public var current: Int32?
        public var limit: Int32?
        public var totalCount: Int32?
        public var totalPages: Int32?

        public init(current: Int32? = nil, limit: Int32? = nil, totalCount: Int32? = nil, totalPages: Int32? = nil) {
            self.current = current
            self.limit = limit
            self.totalCount = totalCount
            self.totalPages = totalPages
        }
    }
}
