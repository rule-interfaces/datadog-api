public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelLabProjectArtifactsData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ModelLabProjectArtifactsAttributes
        public var id: String
        public let type: Datadog.ModelLabProjectArtifactsData.TypeValue

        public init(attributes: Datadog.ModelLabProjectArtifactsAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .projectFiles
        }

        private init(attributes: Datadog.ModelLabProjectArtifactsAttributes, id: String, type: Datadog.ModelLabProjectArtifactsData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ModelLabProjectArtifactsData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ModelLabProjectArtifactsData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case projectFiles = "project_files"
    }
}
