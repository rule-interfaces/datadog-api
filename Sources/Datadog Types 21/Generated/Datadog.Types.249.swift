public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GreyNoiseIntegration: Hashable, Sendable, JSON.Coded {
        public var credentials: Datadog.GreyNoiseAPIKey
        public let type: Datadog.GreyNoiseIntegration.TypeValue

        public init(credentials: Datadog.GreyNoiseAPIKey) {
            self.credentials = credentials
            self.type = .greyNoise
        }

        private init(credentials: Datadog.GreyNoiseAPIKey, type: Datadog.GreyNoiseIntegration.TypeValue) {
            self.credentials = credentials
            self.type = type
        }
    }
}

extension Datadog.GreyNoiseIntegration.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GreyNoiseIntegration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case greyNoise = "GreyNoise"
    }
}
