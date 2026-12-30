public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedDashboardIncludedDashboardAttributes: Hashable, Sendable, JSON.Coded {
        public var title: String

        public init(title: String) {
            self.title = title
        }
    }
}
