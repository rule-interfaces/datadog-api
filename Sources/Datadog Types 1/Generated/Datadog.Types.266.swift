import Coder_Macros
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct APMTraceSpan: Hashable, Sendable, JSON.Coded {
        public var duration: Int64
        @Named("endTime")
        public var endTime: Int64
        public var error: Int32
        public var meta: [String: String]
        public var metrics: [String: Double]
        public var name: String
        @Named("parentID")
        public var parentId: UInt64
        public var resource: String
        public var service: String
        @Named("spanID")
        public var spanId: UInt64
        @Named("startTime")
        public var startTime: Int64
        @Named("traceID")
        public var traceId: UInt64
        @Named("traceIDFull")
        public var traceIdFull: String
        public var type: String
        @Named("resourceHash")
        public var resourceHash: String?
        public var restricted: Bool?
        public var selfTime: Double?

        public init(
            duration: Int64,
            endTime: Int64,
            error: Int32,
            meta: [String: String],
            metrics: [String: Double],
            name: String,
            parentId: UInt64,
            resource: String,
            service: String,
            spanId: UInt64,
            startTime: Int64,
            traceId: UInt64,
            traceIdFull: String,
            type: String,
            resourceHash: String? = nil,
            restricted: Bool? = nil,
            selfTime: Double? = nil
        ) {
            self.duration = duration
            self.endTime = endTime
            self.error = error
            self.meta = meta
            self.metrics = metrics
            self.name = name
            self.parentId = parentId
            self.resource = resource
            self.service = service
            self.spanId = spanId
            self.startTime = startTime
            self.traceId = traceId
            self.traceIdFull = traceIdFull
            self.type = type
            self.resourceHash = resourceHash
            self.restricted = restricted
            self.selfTime = selfTime
        }
    }
}
