public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlakyTestsSearchFilter: Hashable, Sendable, JSON.Coded {
        public var includeHistory: Bool?
        public var query: String?

        public init(includeHistory: Bool? = nil, query: String? = nil) {
            self.includeHistory = includeHistory
            self.query = query
        }
    }
}
