public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRecoveryCancelAttributes: Hashable, Sendable, JSON.Coded {
        public let status: Datadog.RUMRecoveryCancelAttributes.Status

        public init() {
            self.status = .cancelled
        }

        private init(status: Datadog.RUMRecoveryCancelAttributes.Status) {
            self.status = status
        }
    }
}

extension Datadog.RUMRecoveryCancelAttributes.Status {
    public var description: String { rawValue }
}

extension Datadog.RUMRecoveryCancelAttributes {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cancelled
    }
}
