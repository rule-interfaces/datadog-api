public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricNotebookAsset: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.MetricNotebookAsset.TypeValue
        public var attributes: Datadog.MetricAssetAttributes?

        public init(id: String, attributes: Datadog.MetricAssetAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .notebooks
        }

        private init(id: String, type: Datadog.MetricNotebookAsset.TypeValue, attributes: Datadog.MetricAssetAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.MetricNotebookAsset.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MetricNotebookAsset {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notebooks
    }
}
