public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureFlagStalenessRecommendedAction: Hashable, Sendable, JSON.Coded {
        public var action: String?
        public var description: String?

        public init(action: String? = nil, description: String? = nil) {
            self.action = action
            self.description = description
        }
    }
}
