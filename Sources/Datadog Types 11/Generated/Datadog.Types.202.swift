public import Coder
public import Datadog_Types_1
public import Datadog_Types_3
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct ExperimentsBanditPointEstimateV2: Hashable, Sendable, JSON.Coded {
        public var confidenceInterval: Datadog.ExperimentsBanditConfidenceIntervalV2
        public var featureFlagVariantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var pointEstimate: Double
        public var refreshId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var resultsLastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var dataAsOf: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var variantKey: String?

        public init(
            confidenceInterval: Datadog.ExperimentsBanditConfidenceIntervalV2,
            featureFlagVariantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            pointEstimate: Double,
            refreshId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            resultsLastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            dataAsOf: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            variantKey: String? = nil
        ) {
            self.confidenceInterval = confidenceInterval
            self.featureFlagVariantId = featureFlagVariantId
            self.pointEstimate = pointEstimate
            self.refreshId = refreshId
            self.resultsLastUpdated = resultsLastUpdated
            self.dataAsOf = dataAsOf
            self.variantKey = variantKey
        }
    }
}
