public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationRulePreviewResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var previewResults: [Datadog.NotificationRulePreviewResult]

        public init(previewResults: [Datadog.NotificationRulePreviewResult]) {
            self.previewResults = previewResults
        }
    }
}
