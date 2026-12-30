public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingDimensionsMappingBodyItemAttributes: Hashable, Sendable, JSON.Coded {
        public var endpoints: [Datadog.BillingDimensionsMappingBodyItemAttributesEndpointsItems]?
        public var inAppLabel: String?
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(endpoints: [Datadog.BillingDimensionsMappingBodyItemAttributesEndpointsItems]? = nil, inAppLabel: String? = nil, timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.endpoints = endpoints
            self.inAppLabel = inAppLabel
            self.timestamp = timestamp
        }
    }
}
