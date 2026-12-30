public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlakyTestsPagination: Hashable, Sendable, JSON.Coded {
        public var nextPage: String?

        public init(nextPage: String? = nil) {
            self.nextPage = nextPage
        }
    }
}
