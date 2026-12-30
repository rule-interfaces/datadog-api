public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FolderData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.FolderAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.FolderData.TypeValue

        public init(attributes: Datadog.FolderAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .folders
        }

        private init(attributes: Datadog.FolderAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.FolderData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.FolderData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FolderData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folders
    }
}
