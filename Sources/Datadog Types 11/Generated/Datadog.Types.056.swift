public import Coder
public import Datadog_Types_1
public import Datadog_Types_3
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsBanditRefreshV2DTOData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ExperimentsBanditRefreshV2DTODataAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.ExperimentsBanditRefreshV2DTOData.TypeValue

        public init(attributes: Datadog.ExperimentsBanditRefreshV2DTODataAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .banditRefresh
        }

        private init(attributes: Datadog.ExperimentsBanditRefreshV2DTODataAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.ExperimentsBanditRefreshV2DTOData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ExperimentsBanditRefreshV2DTOData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsBanditRefreshV2DTOData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case banditRefresh = "bandit-refresh"
    }
}
