public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FreshserviceIntegrationUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.FreshserviceIntegrationUpdate.TypeValue
        public var credentials: Datadog.FreshserviceAPIKeyUpdate?

        public init(credentials: Datadog.FreshserviceAPIKeyUpdate? = nil) {
            self.credentials = credentials
            self.type = .freshservice
        }

        private init(type: Datadog.FreshserviceIntegrationUpdate.TypeValue, credentials: Datadog.FreshserviceAPIKeyUpdate?) {
            self.type = type
            self.credentials = credentials
        }
    }
}

extension Datadog.FreshserviceIntegrationUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FreshserviceIntegrationUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case freshservice = "Freshservice"
    }
}
