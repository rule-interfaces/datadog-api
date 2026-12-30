public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlaylistData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.PlaylistData.TypeValue
        public var attributes: Datadog.PlaylistDataAttributes?
        public var id: String?

        public init(attributes: Datadog.PlaylistDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .rumReplayPlaylist
        }

        private init(type: Datadog.PlaylistData.TypeValue, attributes: Datadog.PlaylistDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.PlaylistData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.PlaylistData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rumReplayPlaylist = "rum_replay_playlist"
    }
}
