public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceRepositoryInfoRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ServiceRepositoryInfoRequestAttributes
        public let type: Datadog.ServiceRepositoryInfoRequestData.TypeValue

        public init(attributes: Datadog.ServiceRepositoryInfoRequestAttributes) {
            self.attributes = attributes
            self.type = .serviceRepositoryInfo
        }

        private init(attributes: Datadog.ServiceRepositoryInfoRequestAttributes, type: Datadog.ServiceRepositoryInfoRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ServiceRepositoryInfoRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ServiceRepositoryInfoRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case serviceRepositoryInfo = "service_repository_info"
    }
}
