public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpansAttributes: Hashable, Sendable, JSON.Coded {
        public var attributes: JSON?
        public var custom: JSON?
        public var endTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var env: String?
        public var host: String?
        public var ingestionReason: String?
        public var operationName: String?
        public var parentId: String?
        public var resourceHash: String?
        public var resourceName: String?
        public var retainedBy: String?
        public var service: String?
        public var singleSpan: Bool?
        public var spanId: String?
        public var startTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: String?
        public var tags: [String]?
        public var traceId: String?
        public var type: String?

        public init(
            attributes: JSON? = nil,
            custom: JSON? = nil,
            endTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            env: String? = nil,
            host: String? = nil,
            ingestionReason: String? = nil,
            operationName: String? = nil,
            parentId: String? = nil,
            resourceHash: String? = nil,
            resourceName: String? = nil,
            retainedBy: String? = nil,
            service: String? = nil,
            singleSpan: Bool? = nil,
            spanId: String? = nil,
            startTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: String? = nil,
            tags: [String]? = nil,
            traceId: String? = nil,
            type: String? = nil
        ) {
            self.attributes = attributes
            self.custom = custom
            self.endTimestamp = endTimestamp
            self.env = env
            self.host = host
            self.ingestionReason = ingestionReason
            self.operationName = operationName
            self.parentId = parentId
            self.resourceHash = resourceHash
            self.resourceName = resourceName
            self.retainedBy = retainedBy
            self.service = service
            self.singleSpan = singleSpan
            self.spanId = spanId
            self.startTimestamp = startTimestamp
            self.status = status
            self.tags = tags
            self.traceId = traceId
            self.type = type
        }
    }
}
