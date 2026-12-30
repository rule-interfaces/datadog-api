public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsHoldoutAnalysisPlanV2RequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ExperimentsHoldoutAnalysisPlanV2Attributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.ExperimentsHoldoutAnalysisPlanV2RequestData.TypeValue

        public init(attributes: Datadog.ExperimentsHoldoutAnalysisPlanV2Attributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .analysisPlans
        }

        private init(attributes: Datadog.ExperimentsHoldoutAnalysisPlanV2Attributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.ExperimentsHoldoutAnalysisPlanV2RequestData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ExperimentsHoldoutAnalysisPlanV2RequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsHoldoutAnalysisPlanV2RequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case analysisPlans = "analysis-plans"
    }
}
