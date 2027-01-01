public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsJoinKeys: Hashable, Sendable, JSON.Coded {
        public var primary: String?
        public var secondary: [String]?

        public init(primary: String? = nil, secondary: [String]? = nil) {
            self.primary = primary
            self.secondary = secondary
        }
    }
}
