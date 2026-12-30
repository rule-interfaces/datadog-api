public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTriggerCITestRunResult: Hashable, Sendable, JSON.Coded {
        public var device: String?
        public var location: Int64?
        public var publicId: String?
        public var resultId: String?

        public init(device: String? = nil, location: Int64? = nil, publicId: String? = nil, resultId: String? = nil) {
            self.device = device
            self.location = location
            self.publicId = publicId
            self.resultId = resultId
        }
    }
}
