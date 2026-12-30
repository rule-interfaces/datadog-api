import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRecoverySessionsCreateAttributes: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.RUMRecoverySessionsCreateAttributes.RequestType.sessions)
        public let requestType: Datadog.RUMRecoverySessionsCreateAttributes.RequestType
        public var sessions: [Datadog.RUMRecoverySessionInput]

        public init(sessions: [Datadog.RUMRecoverySessionInput]) {
            self.sessions = sessions
            self.requestType = .sessions
        }

        private init(requestType: Datadog.RUMRecoverySessionsCreateAttributes.RequestType, sessions: [Datadog.RUMRecoverySessionInput]) {
            self.requestType = requestType
            self.sessions = sessions
        }
    }
}

extension Datadog.RUMRecoverySessionsCreateAttributes.RequestType {
    public var description: String { rawValue }
}

extension Datadog.RUMRecoverySessionsCreateAttributes {
    public enum RequestType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sessions
    }
}
