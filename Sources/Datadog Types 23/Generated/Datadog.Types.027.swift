public import Datadog_Types_1
public import Datadog_Types_20
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FolderCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.FolderCreateAttributes
        public let type: Datadog.FolderCreateData.TypeValue
        public var relationships: Datadog.FolderCreateRelationships?

        public init(attributes: Datadog.FolderCreateAttributes, relationships: Datadog.FolderCreateRelationships? = nil) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .folders
        }

        private init(attributes: Datadog.FolderCreateAttributes, type: Datadog.FolderCreateData.TypeValue, relationships: Datadog.FolderCreateRelationships?) {
            self.attributes = attributes
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.FolderCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FolderCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folders
    }
}
