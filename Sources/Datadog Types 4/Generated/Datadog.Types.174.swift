public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogAttributes: Hashable, Sendable, JSON.Coded {
        public var attributes: JSON?
        public var host: String?
        public var message: String?
        public var service: String?
        public var status: String?
        public var tags: [String]?
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            attributes: JSON? = nil,
            host: String? = nil,
            message: String? = nil,
            service: String? = nil,
            status: String? = nil,
            tags: [String]? = nil,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.attributes = attributes
            self.host = host
            self.message = message
            self.service = service
            self.status = status
            self.tags = tags
            self.timestamp = timestamp
        }
    }
}
