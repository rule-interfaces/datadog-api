public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelLabRunArtifactsData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ModelLabRunArtifactsAttributes
        public var id: String
        public let type: Datadog.ModelLabRunArtifactsData.TypeValue

        public init(attributes: Datadog.ModelLabRunArtifactsAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .artifacts
        }

        private init(attributes: Datadog.ModelLabRunArtifactsAttributes, id: String, type: Datadog.ModelLabRunArtifactsData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ModelLabRunArtifactsData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ModelLabRunArtifactsData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case artifacts
    }
}
