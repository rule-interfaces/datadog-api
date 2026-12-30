import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSIntegrationIamPermissionsResponseData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.AWSIntegrationIamPermissionsResponseData.TypeValue.permissions)
        public let type: Datadog.AWSIntegrationIamPermissionsResponseData.TypeValue
        public var attributes: Datadog.AWSIntegrationIamPermissionsResponseAttributes?
        public var id: String?

        public init(attributes: Datadog.AWSIntegrationIamPermissionsResponseAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .permissions
        }

        private init(type: Datadog.AWSIntegrationIamPermissionsResponseData.TypeValue, attributes: Datadog.AWSIntegrationIamPermissionsResponseAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.AWSIntegrationIamPermissionsResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AWSIntegrationIamPermissionsResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case permissions
    }
}
