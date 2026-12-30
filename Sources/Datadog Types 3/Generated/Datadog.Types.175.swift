public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsPublicProtocolResponseDataAttributesAnalysisPlan: Hashable, Sendable, JSON.Coded {
        public var computeCuped: Bool?
        public var confidenceIntervalMethod: String?
        public var confidenceLevel: Double?
        public var multipleTestingCorrectionMethod: String?

        public init(computeCuped: Bool? = nil, confidenceIntervalMethod: String? = nil, confidenceLevel: Double? = nil, multipleTestingCorrectionMethod: String? = nil) {
            self.computeCuped = computeCuped
            self.confidenceIntervalMethod = confidenceIntervalMethod
            self.confidenceLevel = confidenceLevel
            self.multipleTestingCorrectionMethod = multipleTestingCorrectionMethod
        }
    }
}
