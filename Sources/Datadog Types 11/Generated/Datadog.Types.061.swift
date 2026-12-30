public import Coder
public import Datadog_Types_1
public import Datadog_Types_3
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsHoldoutResultsRefreshV2DTOData: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.ExperimentsHoldoutResultsRefreshV2DTOData.TypeValue
        public var attributes: Datadog.ExperimentsHoldoutResultsRefreshV2DTODataAttributes?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, attributes: Datadog.ExperimentsHoldoutResultsRefreshV2DTODataAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .holdoutResultsRefresh
        }

        private init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.ExperimentsHoldoutResultsRefreshV2DTOData.TypeValue,
            attributes: Datadog.ExperimentsHoldoutResultsRefreshV2DTODataAttributes?
        ) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.ExperimentsHoldoutResultsRefreshV2DTOData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsHoldoutResultsRefreshV2DTOData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case holdoutResultsRefresh = "holdout-results-refresh"
    }
}
