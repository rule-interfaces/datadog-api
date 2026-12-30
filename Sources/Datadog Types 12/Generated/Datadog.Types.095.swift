public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDatasetVersionData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsDatasetVersionDataAttributes
        public var id: String
        public let type: Datadog.LLMObsDatasetVersionData.TypeValue

        public init(attributes: Datadog.LLMObsDatasetVersionDataAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .datasetVersion
        }

        private init(attributes: Datadog.LLMObsDatasetVersionDataAttributes, id: String, type: Datadog.LLMObsDatasetVersionData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsDatasetVersionData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsDatasetVersionData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datasetVersion = "dataset_version"
    }
}
