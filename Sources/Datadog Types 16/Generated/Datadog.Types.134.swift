public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsAnalysisPlanV2DTOData: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.ExperimentsAnalysisPlanV2DTOData.TypeValue
        public var attributes: Datadog.ExperimentsAnalysisPlanV2MutationResponseDataAttributes?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, attributes: Datadog.ExperimentsAnalysisPlanV2MutationResponseDataAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .analysisPlans
        }

        private init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.ExperimentsAnalysisPlanV2DTOData.TypeValue,
            attributes: Datadog.ExperimentsAnalysisPlanV2MutationResponseDataAttributes?
        ) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.ExperimentsAnalysisPlanV2DTOData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsAnalysisPlanV2DTOData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case analysisPlans = "analysis-plans"
    }
}
