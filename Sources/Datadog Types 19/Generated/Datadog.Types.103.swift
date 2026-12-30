public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestUptime: Hashable, Sendable, JSON.Coded {
        public var fromTs: Int64?
        public var overall: Datadog.SyntheticsUptime?
        public var publicId: String?
        public var toTs: Int64?

        public init(fromTs: Int64? = nil, overall: Datadog.SyntheticsUptime? = nil, publicId: String? = nil, toTs: Int64? = nil) {
            self.fromTs = fromTs
            self.overall = overall
            self.publicId = publicId
            self.toTs = toTs
        }
    }
}
