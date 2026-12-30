public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamSyncAttributes: Hashable, Sendable, JSON.Coded {
        public var source: Datadog.TeamSyncAttributes.Source
        public var type: Datadog.TeamSyncAttributes.TypeValue
        public var frequency: Datadog.TeamSyncAttributes.Frequency?
        public var selectionState: [Datadog.TeamSyncSelectionStateItem]?
        public var syncMembership: Bool?

        public init(
            source: Datadog.TeamSyncAttributes.Source,
            type: Datadog.TeamSyncAttributes.TypeValue,
            frequency: Datadog.TeamSyncAttributes.Frequency? = nil,
            selectionState: [Datadog.TeamSyncSelectionStateItem]? = nil,
            syncMembership: Bool? = nil
        ) {
            self.source = source
            self.type = type
            self.frequency = frequency
            self.selectionState = selectionState
            self.syncMembership = syncMembership
        }
    }
}

extension Datadog.TeamSyncAttributes.Frequency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "once": .once
            case "continuously": .continuously
            case "paused": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .once: "once"
        case .continuously: "continuously"
        case .paused: "paused"
        case .other(let value): value
        }
    }
}

extension Datadog.TeamSyncAttributes.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "github": .github
            case "servicenow": .servicenow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .github: "github"
        case .servicenow: "servicenow"
        case .other(let value): value
        }
    }
}

extension Datadog.TeamSyncAttributes.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "link": .link
            case "provision": .provision
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .link: "link"
        case .provision: "provision"
        case .other(let value): value
        }
    }
}

extension Datadog.TeamSyncAttributes {
    public enum Frequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case once
        case continuously
        case paused
        case other(String)
    }
}

extension Datadog.TeamSyncAttributes {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case github
        case servicenow
        case other(String)
    }
}

extension Datadog.TeamSyncAttributes {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case link
        case provision
        case other(String)
    }
}
