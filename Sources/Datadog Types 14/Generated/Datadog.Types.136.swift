public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceRepositoryInfoResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ServiceRepositoryInfoResponseAttributes
        public var id: String
        public let type: Datadog.ServiceRepositoryInfoResponseData.TypeValue

        public init(attributes: Datadog.ServiceRepositoryInfoResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .serviceRepositoryInfo
        }

        private init(attributes: Datadog.ServiceRepositoryInfoResponseAttributes, id: String, type: Datadog.ServiceRepositoryInfoResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ServiceRepositoryInfoResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ServiceRepositoryInfoResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case serviceRepositoryInfo = "service_repository_info"
    }
}
