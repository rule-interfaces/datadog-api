public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsReplaceProtocolEnforcementInput: Hashable, Sendable, JSON.Coded {
        public var confidenceIntervalMethod: String
        public var confidenceLevel: String
        public var cupedCalculation: String
        public var defaultDuration: String
        public var environment: String
        public var flagSource: String
        public var multipleTestingCorrection: String
        public var notifications: String
        public var primaryMetric: String
        public var secondaryMetrics: String
        public var splitByExplorationDimensions: String
        public var subjectType: String
        public var targetingRules: String
        public var trafficExposure: String
        public var warehouseExposureSource: String

        public init(
            confidenceIntervalMethod: String,
            confidenceLevel: String,
            cupedCalculation: String,
            defaultDuration: String,
            environment: String,
            flagSource: String,
            multipleTestingCorrection: String,
            notifications: String,
            primaryMetric: String,
            secondaryMetrics: String,
            splitByExplorationDimensions: String,
            subjectType: String,
            targetingRules: String,
            trafficExposure: String,
            warehouseExposureSource: String
        ) {
            self.confidenceIntervalMethod = confidenceIntervalMethod
            self.confidenceLevel = confidenceLevel
            self.cupedCalculation = cupedCalculation
            self.defaultDuration = defaultDuration
            self.environment = environment
            self.flagSource = flagSource
            self.multipleTestingCorrection = multipleTestingCorrection
            self.notifications = notifications
            self.primaryMetric = primaryMetric
            self.secondaryMetrics = secondaryMetrics
            self.splitByExplorationDimensions = splitByExplorationDimensions
            self.subjectType = subjectType
            self.targetingRules = targetingRules
            self.trafficExposure = trafficExposure
            self.warehouseExposureSource = warehouseExposureSource
        }
    }
}
