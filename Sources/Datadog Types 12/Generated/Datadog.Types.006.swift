public import Coder
public import Datadog_Types_1
public import Datadog_Types_4
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentNotificationTemplateUpdateData: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.IncidentNotificationTemplateUpdateData.TypeValue
        public var attributes: Datadog.IncidentNotificationTemplateUpdateAttributes?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, attributes: Datadog.IncidentNotificationTemplateUpdateAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .notificationTemplates
        }

        private init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.IncidentNotificationTemplateUpdateData.TypeValue, attributes: Datadog.IncidentNotificationTemplateUpdateAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.IncidentNotificationTemplateUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentNotificationTemplateUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notificationTemplates = "notification_templates"
    }
}
