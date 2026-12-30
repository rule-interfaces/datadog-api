public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FreshserviceIntegration: Hashable, Sendable, JSON.Coded {
        public var credentials: Datadog.FreshserviceAPIKey
        public let type: Datadog.FreshserviceIntegration.TypeValue

        public init(credentials: Datadog.FreshserviceAPIKey) {
            self.credentials = credentials
            self.type = .freshservice
        }

        private init(credentials: Datadog.FreshserviceAPIKey, type: Datadog.FreshserviceIntegration.TypeValue) {
            self.credentials = credentials
            self.type = type
        }
    }
}

extension Datadog.FreshserviceIntegration.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FreshserviceIntegration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case freshservice = "Freshservice"
    }
}
