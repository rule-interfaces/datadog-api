public import Coder
import Coder_Macros
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SummarizedSpan: Hashable, Sendable, JSON.Coded {
        public var children: [Datadog.SummarizedSpan]
        @Named("durationSeconds")
        public var durationSeconds: Double
        @Named("endTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var error: Int32
        public var hiddenChildSpansCount: Int32
        public var meta: [String: String]
        public var metrics: [String: Double]
        public var name: String
        @Named("parentID")
        public var parentId: UInt64
        public var resource: String
        public var service: String
        @Named("spanID")
        public var spanId: UInt64
        public var spanKind: String
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            children: [Datadog.SummarizedSpan],
            durationSeconds: Double,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            error: Int32,
            hiddenChildSpansCount: Int32,
            meta: [String: String],
            metrics: [String: Double],
            name: String,
            parentId: UInt64,
            resource: String,
            service: String,
            spanId: UInt64,
            spanKind: String,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.children = children
            self.durationSeconds = durationSeconds
            self.endTime = endTime
            self.error = error
            self.hiddenChildSpansCount = hiddenChildSpansCount
            self.meta = meta
            self.metrics = metrics
            self.name = name
            self.parentId = parentId
            self.resource = resource
            self.service = service
            self.spanId = spanId
            self.spanKind = spanKind
            self.startTime = startTime
        }
    }
}
