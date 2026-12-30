public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultNetpath: Hashable, Sendable, JSON.Coded {
        public var destination: Datadog.SyntheticsTestResultNetpathDestination?
        public var hops: [Datadog.SyntheticsTestResultNetpathHop]?
        public var origin: String?
        public var pathtraceId: String?
        public var `protocol`: String?
        public var source: Datadog.SyntheticsTestResultNetpathEndpoint?
        public var tags: [String]?
        public var timestamp: Int64?

        public init(
            destination: Datadog.SyntheticsTestResultNetpathDestination? = nil,
            hops: [Datadog.SyntheticsTestResultNetpathHop]? = nil,
            origin: String? = nil,
            pathtraceId: String? = nil,
            protocol: String? = nil,
            source: Datadog.SyntheticsTestResultNetpathEndpoint? = nil,
            tags: [String]? = nil,
            timestamp: Int64? = nil
        ) {
            self.destination = destination
            self.hops = hops
            self.origin = origin
            self.pathtraceId = pathtraceId
            self.`protocol` = `protocol`
            self.source = source
            self.tags = tags
            self.timestamp = timestamp
        }
    }
}
