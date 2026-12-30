public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SplitIntegrationUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.SplitIntegrationUpdate.TypeValue
        public var credentials: Datadog.SplitAPIKeyUpdate?

        public init(credentials: Datadog.SplitAPIKeyUpdate? = nil) {
            self.credentials = credentials
            self.type = .split
        }

        private init(type: Datadog.SplitIntegrationUpdate.TypeValue, credentials: Datadog.SplitAPIKeyUpdate?) {
            self.type = type
            self.credentials = credentials
        }
    }
}

extension Datadog.SplitIntegrationUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SplitIntegrationUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case split = "Split"
    }
}
