public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateUploadResponseData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.CreateUploadResponseData.TypeValue
        public var attributes: Datadog.CreateUploadResponseDataAttributes?
        public var id: String?

        public init(attributes: Datadog.CreateUploadResponseDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .upload
        }

        private init(type: Datadog.CreateUploadResponseData.TypeValue, attributes: Datadog.CreateUploadResponseDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.CreateUploadResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateUploadResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case upload
    }
}
