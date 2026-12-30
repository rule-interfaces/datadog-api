public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct ExperimentsBanditDailyTrafficV2: Hashable, Sendable, JSON.Coded {
        public var cumulativeNewSubjects: Int64
        public var cumulativeObservations: Int64
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var featureFlagVariantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var newSubjects: Int64
        public var observations: Int64
        public var variantKey: String?

        public init(
            cumulativeNewSubjects: Int64,
            cumulativeObservations: Int64,
            date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            featureFlagVariantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            newSubjects: Int64,
            observations: Int64,
            variantKey: String? = nil
        ) {
            self.cumulativeNewSubjects = cumulativeNewSubjects
            self.cumulativeObservations = cumulativeObservations
            self.date = date
            self.featureFlagVariantId = featureFlagVariantId
            self.newSubjects = newSubjects
            self.observations = observations
            self.variantKey = variantKey
        }
    }
}
