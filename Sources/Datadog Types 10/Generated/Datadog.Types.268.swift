import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionEnv: Hashable, Sendable, JSON.Coded {
        public let env: Datadog.ConnectionEnv.Env
        @Named("connectionGroups")
        public var connectionGroups: [Datadog.ConnectionGroup]?
        public var connections: [Datadog.Connection]?

        public init(connectionGroups: [Datadog.ConnectionGroup]? = nil, connections: [Datadog.Connection]? = nil) {
            self.connectionGroups = connectionGroups
            self.connections = connections
            self.env = .`default`
        }

        private init(env: Datadog.ConnectionEnv.Env, connectionGroups: [Datadog.ConnectionGroup]?, connections: [Datadog.Connection]?) {
            self.env = env
            self.connectionGroups = connectionGroups
            self.connections = connections
        }
    }
}

extension Datadog.ConnectionEnv.Env {
    public var description: String { rawValue }
}

extension Datadog.ConnectionEnv {
    public enum Env: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `default`
    }
}
