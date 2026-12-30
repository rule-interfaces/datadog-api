public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovernanceControlUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var detectionParameters: JSON?
        public var mitigationParameters: JSON?
        public var mitigationType: String?

        public init(detectionParameters: JSON? = nil, mitigationParameters: JSON? = nil, mitigationType: String? = nil) {
            self.detectionParameters = detectionParameters
            self.mitigationParameters = mitigationParameters
            self.mitigationType = mitigationType
        }
    }
}
