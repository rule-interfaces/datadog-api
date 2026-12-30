public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FindingNotificationPreviewResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FindingNotificationPreviewResponseData

        public init(data: Datadog.FindingNotificationPreviewResponseData) {
            self.data = data
        }
    }
}
