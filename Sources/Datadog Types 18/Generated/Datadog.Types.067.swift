public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlaylistsSessionArray: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.PlaylistsSessionData]

        public init(data: [Datadog.PlaylistsSessionData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlaylistsSession: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.PlaylistsSessionData

        public init(data: Datadog.PlaylistsSessionData) {
            self.data = data
        }
    }
}
