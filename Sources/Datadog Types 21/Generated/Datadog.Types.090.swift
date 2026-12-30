public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlaylistArray: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.PlaylistData]

        public init(data: [Datadog.PlaylistData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Playlist: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.PlaylistData

        public init(data: Datadog.PlaylistData) {
            self.data = data
        }
    }
}
