public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsHoldoutAnalysisPlanV2Data: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.ExperimentsHoldoutAnalysisPlanV2Data.TypeValue
        public var attributes: Datadog.ExperimentsHoldoutAnalysisPlanV2Attributes?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, attributes: Datadog.ExperimentsHoldoutAnalysisPlanV2Attributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .analysisPlans
        }

        private init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.ExperimentsHoldoutAnalysisPlanV2Data.TypeValue, attributes: Datadog.ExperimentsHoldoutAnalysisPlanV2Attributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.ExperimentsHoldoutAnalysisPlanV2Data.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsHoldoutAnalysisPlanV2Data {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case analysisPlans = "analysis-plans"
    }
}
