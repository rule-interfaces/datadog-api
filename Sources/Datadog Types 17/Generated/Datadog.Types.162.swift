public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FindingNotificationPreviewResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.FindingNotificationPreviewResponseAttributes
        public var id: String
        public let type: Datadog.FindingNotificationPreviewResponseData.TypeValue

        public init(attributes: Datadog.FindingNotificationPreviewResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .notificationPreviewResponse
        }

        private init(attributes: Datadog.FindingNotificationPreviewResponseAttributes, id: String, type: Datadog.FindingNotificationPreviewResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.FindingNotificationPreviewResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FindingNotificationPreviewResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notificationPreviewResponse = "notification_preview_response"
    }
}
