public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AIGuardSdsFinding: Hashable, Sendable, JSON.Coded {
        public var category: String
        public var location: Datadog.AIGuardSdsFindingLocation
        public var ruleDisplayName: String
        public var ruleTag: String

        public init(category: String, location: Datadog.AIGuardSdsFindingLocation, ruleDisplayName: String, ruleTag: String) {
            self.category = category
            self.location = location
            self.ruleDisplayName = ruleDisplayName
            self.ruleTag = ruleTag
        }
    }
}
