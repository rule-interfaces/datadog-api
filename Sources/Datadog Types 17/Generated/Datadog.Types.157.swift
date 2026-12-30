public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDatasetDraftStateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsDatasetDraftStateDataAttributes
        public var id: String
        public let type: Datadog.LLMObsDatasetDraftStateData.TypeValue

        public init(attributes: Datadog.LLMObsDatasetDraftStateDataAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .draftStateData
        }

        private init(attributes: Datadog.LLMObsDatasetDraftStateDataAttributes, id: String, type: Datadog.LLMObsDatasetDraftStateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsDatasetDraftStateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsDatasetDraftStateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case draftStateData = "draft_state_data"
    }
}
