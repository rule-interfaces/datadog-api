public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FindingNotificationPreviewResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var previewResults: [Datadog.FindingNotificationPreviewResult]

        public init(previewResults: [Datadog.FindingNotificationPreviewResult]) {
            self.previewResults = previewResults
        }
    }
}
