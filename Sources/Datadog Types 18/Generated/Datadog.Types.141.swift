public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationRulePreviewResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.NotificationRulePreviewResponseAttributes
        public let type: Datadog.NotificationRulePreviewResponseData.TypeValue
        public var id: String?

        public init(attributes: Datadog.NotificationRulePreviewResponseAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .notificationPreviewResponse
        }

        private init(attributes: Datadog.NotificationRulePreviewResponseAttributes, type: Datadog.NotificationRulePreviewResponseData.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.NotificationRulePreviewResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.NotificationRulePreviewResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notificationPreviewResponse = "notification_preview_response"
    }
}
