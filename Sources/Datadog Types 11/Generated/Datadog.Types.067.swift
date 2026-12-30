public import Coder
public import Datadog_Types_1
public import Datadog_Types_3
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsRefreshExperimentResultsV2DTOData: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.ExperimentsRefreshExperimentResultsV2DTOData.TypeValue
        public var attributes: Datadog.ExperimentsRefreshExperimentResultsV2DTODataAttributes?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, attributes: Datadog.ExperimentsRefreshExperimentResultsV2DTODataAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .experimentResultsRefresh
        }

        private init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.ExperimentsRefreshExperimentResultsV2DTOData.TypeValue,
            attributes: Datadog.ExperimentsRefreshExperimentResultsV2DTODataAttributes?
        ) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.ExperimentsRefreshExperimentResultsV2DTOData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsRefreshExperimentResultsV2DTOData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case experimentResultsRefresh = "experiment-results-refresh"
    }
}
