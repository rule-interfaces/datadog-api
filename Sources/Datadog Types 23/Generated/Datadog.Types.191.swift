public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_20
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FolderDetailData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.FolderAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var relationships: Datadog.FolderRelationships
        public let type: Datadog.FolderDetailData.TypeValue

        public init(attributes: Datadog.FolderAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, relationships: Datadog.FolderRelationships) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .folders
        }

        private init(attributes: Datadog.FolderAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, relationships: Datadog.FolderRelationships, type: Datadog.FolderDetailData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = type
        }
    }
}

extension Datadog.FolderDetailData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FolderDetailData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folders
    }
}
