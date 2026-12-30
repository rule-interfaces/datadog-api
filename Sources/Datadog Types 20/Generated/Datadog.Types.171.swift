public import Coder
public import Datadog_Types_1
public import Datadog_Types_16
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsBanditResultsV2DTOData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ExperimentsBanditResultsV2DTODataAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.ExperimentsBanditResultsV2DTOData.TypeValue

        public init(attributes: Datadog.ExperimentsBanditResultsV2DTODataAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .banditResults
        }

        private init(attributes: Datadog.ExperimentsBanditResultsV2DTODataAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.ExperimentsBanditResultsV2DTOData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ExperimentsBanditResultsV2DTOData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsBanditResultsV2DTOData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case banditResults = "bandit-results"
    }
}
