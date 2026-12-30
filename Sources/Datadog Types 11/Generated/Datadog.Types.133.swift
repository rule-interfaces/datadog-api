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
    public struct ExperimentsBanditTrafficSummaryV2DTODataAttributes: Hashable, Sendable, JSON.Coded {
        public var daily: [Datadog.ExperimentsBanditDailyTrafficV2]
        public var totalSubjects: Int64
        public var variants: [Datadog.ExperimentsBanditTrafficVariantV2]
        public var dataAsOf: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var observationCounts: Datadog.ExperimentsBanditObservationCountsV2?
        public var refreshId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            daily: [Datadog.ExperimentsBanditDailyTrafficV2],
            totalSubjects: Int64,
            variants: [Datadog.ExperimentsBanditTrafficVariantV2],
            dataAsOf: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            observationCounts: Datadog.ExperimentsBanditObservationCountsV2? = nil,
            refreshId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.daily = daily
            self.totalSubjects = totalSubjects
            self.variants = variants
            self.dataAsOf = dataAsOf
            self.observationCounts = observationCounts
            self.refreshId = refreshId
        }
    }
}
