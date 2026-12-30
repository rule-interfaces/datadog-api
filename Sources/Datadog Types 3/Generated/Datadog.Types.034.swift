public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovernanceMitigationRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var detectionIds: [String]
        public var detectionType: String
        public var mitigationParameters: JSON?
        public var mitigationType: String?

        public init(detectionIds: [String], detectionType: String, mitigationParameters: JSON? = nil, mitigationType: String? = nil) {
            self.detectionIds = detectionIds
            self.detectionType = detectionType
            self.mitigationParameters = mitigationParameters
            self.mitigationType = mitigationType
        }
    }
}
