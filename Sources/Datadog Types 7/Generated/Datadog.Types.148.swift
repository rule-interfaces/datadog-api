public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSignalAttributes: Hashable, Sendable, JSON.Coded {
        public var attributes: JSON?
        public var custom: JSON?
        public var message: String?
        public var tags: [String]?
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Rest
        public var additional: [String: JSON]

        public init(
            attributes: JSON? = nil,
            custom: JSON? = nil,
            message: String? = nil,
            tags: [String]? = nil,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.attributes = attributes
            self.custom = custom
            self.message = message
            self.tags = tags
            self.timestamp = timestamp
            self.additional = additional
        }
    }
}
