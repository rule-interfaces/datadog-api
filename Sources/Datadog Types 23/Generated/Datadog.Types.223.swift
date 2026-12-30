public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomDestinationCreateRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var forwarderDestination: Datadog.CustomDestinationForwardDestination
        public var name: String
        public var enabled: Bool?
        public var forwardTags: Bool?
        public var forwardTagsRestrictionList: [String]?
        public var forwardTagsRestrictionListType: Datadog.CustomDestinationCreateRequestAttributes.ForwardTagsRestrictionListType?
        public var query: String?

        public init(
            forwarderDestination: Datadog.CustomDestinationForwardDestination,
            name: String,
            enabled: Bool? = nil,
            forwardTags: Bool? = nil,
            forwardTagsRestrictionList: [String]? = nil,
            forwardTagsRestrictionListType: Datadog.CustomDestinationCreateRequestAttributes.ForwardTagsRestrictionListType? = nil,
            query: String? = nil
        ) {
            self.forwarderDestination = forwarderDestination
            self.name = name
            self.enabled = enabled
            self.forwardTags = forwardTags
            self.forwardTagsRestrictionList = forwardTagsRestrictionList
            self.forwardTagsRestrictionListType = forwardTagsRestrictionListType
            self.query = query
        }
    }
}

extension Datadog.CustomDestinationCreateRequestAttributes.ForwardTagsRestrictionListType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOW_LIST": .allowList
            case "BLOCK_LIST": .blockList
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowList: "ALLOW_LIST"
        case .blockList: "BLOCK_LIST"
        case .other(let value): value
        }
    }
}

extension Datadog.CustomDestinationCreateRequestAttributes {
    public enum ForwardTagsRestrictionListType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowList
        case blockList
        case other(String)
    }
}
