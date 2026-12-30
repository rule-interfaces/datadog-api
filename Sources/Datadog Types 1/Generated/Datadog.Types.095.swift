public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLogsEventAttributes: Hashable, Sendable, JSON.Coded {
        public var attributes: JSON?
        public var message: String?
        public var service: String?
        public var tags: [String]?
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(attributes: JSON? = nil, message: String? = nil, service: String? = nil, tags: [String]? = nil, timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.attributes = attributes
            self.message = message
            self.service = service
            self.tags = tags
            self.timestamp = timestamp
        }
    }
}
