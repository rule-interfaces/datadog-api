public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsAnalysisPlanWriteV2RequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ExperimentsAnalysisPlanWriteV2RequestData.TypeValue
        public var attributes: Datadog.ExperimentsAnalysisPlanWriteV2RequestDataAttributes?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(attributes: Datadog.ExperimentsAnalysisPlanWriteV2RequestDataAttributes? = nil, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .analysisPlans
        }

        private init(
            type: Datadog.ExperimentsAnalysisPlanWriteV2RequestData.TypeValue,
            attributes: Datadog.ExperimentsAnalysisPlanWriteV2RequestDataAttributes?,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        ) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.ExperimentsAnalysisPlanWriteV2RequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsAnalysisPlanWriteV2RequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case analysisPlans = "analysis-plans"
    }
}
