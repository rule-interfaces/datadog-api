public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GreyNoiseIntegrationUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.GreyNoiseIntegrationUpdate.TypeValue
        public var credentials: Datadog.GreyNoiseAPIKeyUpdate?

        public init(credentials: Datadog.GreyNoiseAPIKeyUpdate? = nil) {
            self.credentials = credentials
            self.type = .greyNoise
        }

        private init(type: Datadog.GreyNoiseIntegrationUpdate.TypeValue, credentials: Datadog.GreyNoiseAPIKeyUpdate?) {
            self.type = type
            self.credentials = credentials
        }
    }
}

extension Datadog.GreyNoiseIntegrationUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GreyNoiseIntegrationUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case greyNoise = "GreyNoise"
    }
}
