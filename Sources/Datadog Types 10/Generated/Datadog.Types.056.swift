public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateUploadRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.CreateUploadRequestData.TypeValue
        public var attributes: Datadog.CreateUploadRequestDataAttributes?

        public init(attributes: Datadog.CreateUploadRequestDataAttributes? = nil) {
            self.attributes = attributes
            self.type = .upload
        }

        private init(type: Datadog.CreateUploadRequestData.TypeValue, attributes: Datadog.CreateUploadRequestDataAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.CreateUploadRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateUploadRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case upload
    }
}
