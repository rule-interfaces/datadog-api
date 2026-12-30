public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovernanceConfigAttributes: Hashable, Sendable, JSON.Coded {
        public var assignmentNotificationsEnabled: Bool
        public var enabled: Bool
        public var usageAttributionConfigured: Bool
        public var xorgInsightsEnabled: Bool

        public init(assignmentNotificationsEnabled: Bool, enabled: Bool, usageAttributionConfigured: Bool, xorgInsightsEnabled: Bool) {
            self.assignmentNotificationsEnabled = assignmentNotificationsEnabled
            self.enabled = enabled
            self.usageAttributionConfigured = usageAttributionConfigured
            self.xorgInsightsEnabled = xorgInsightsEnabled
        }
    }
}
