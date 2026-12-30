public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AIImpactUserActivityData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AIImpactUserActivityAttributes
        public let type: Datadog.AIImpactUserActivityData.TypeValue

        public init(attributes: Datadog.AIImpactUserActivityAttributes) {
            self.attributes = attributes
            self.type = .aiImpactUserActivity
        }

        private init(attributes: Datadog.AIImpactUserActivityAttributes, type: Datadog.AIImpactUserActivityData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.AIImpactUserActivityData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AIImpactUserActivityData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aiImpactUserActivity = "ai_impact_user_activity"
    }
}
