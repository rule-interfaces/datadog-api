public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_4
import Form_IETF_RFC_3339
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var customerImpactEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var customerImpactScope: String?
        public var customerImpactStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var customerImpacted: Bool?
        public var detected: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var fields: [String: Datadog.IncidentFieldAttributes]?
        public var notificationHandles: [Datadog.IncidentNotificationHandle]?
        public var title: String?

        public init(
            customerImpactEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customerImpactScope: String? = nil,
            customerImpactStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customerImpacted: Bool? = nil,
            detected: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fields: [String: Datadog.IncidentFieldAttributes]? = nil,
            notificationHandles: [Datadog.IncidentNotificationHandle]? = nil,
            title: String? = nil
        ) {
            self.customerImpactEnd = customerImpactEnd
            self.customerImpactScope = customerImpactScope
            self.customerImpactStart = customerImpactStart
            self.customerImpacted = customerImpacted
            self.detected = detected
            self.fields = fields
            self.notificationHandles = notificationHandles
            self.title = title
        }
    }
}
