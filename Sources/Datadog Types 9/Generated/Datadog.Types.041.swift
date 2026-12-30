public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidateAPIKeyResponse: Hashable, Sendable, JSON.Coded {
        public let status: Datadog.ValidateAPIKeyResponse.Status

        public init() {
            self.status = .ok
        }

        private init(status: Datadog.ValidateAPIKeyResponse.Status) {
            self.status = status
        }
    }
}

extension Datadog.ValidateAPIKeyResponse.Status {
    public var description: String { rawValue }
}

extension Datadog.ValidateAPIKeyResponse {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ok
    }
}
