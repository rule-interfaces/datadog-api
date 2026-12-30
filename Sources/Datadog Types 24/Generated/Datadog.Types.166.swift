public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_19
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsMobileTest: Hashable, Sendable, JSON.Coded {
        public var config: Datadog.SyntheticsMobileTestConfig
        public var message: String
        public var name: String
        public var options: Datadog.SyntheticsMobileTestOptions
        public let type: Datadog.SyntheticsMobileTest.TypeValue
        public var deviceIds: [String]?
        public var monitorId: Int64?
        public var publicId: String?
        public var status: Datadog.SyntheticsMobileTest.Status?
        public var steps: [Datadog.SyntheticsMobileStep]?
        public var tags: [String]?

        public init(
            config: Datadog.SyntheticsMobileTestConfig,
            message: String,
            name: String,
            options: Datadog.SyntheticsMobileTestOptions,
            deviceIds: [String]? = nil,
            monitorId: Int64? = nil,
            publicId: String? = nil,
            status: Datadog.SyntheticsMobileTest.Status? = nil,
            steps: [Datadog.SyntheticsMobileStep]? = nil,
            tags: [String]? = nil
        ) {
            self.config = config
            self.message = message
            self.name = name
            self.options = options
            self.deviceIds = deviceIds
            self.monitorId = monitorId
            self.publicId = publicId
            self.status = status
            self.steps = steps
            self.tags = tags
            self.type = .mobile
        }

        private init(
            config: Datadog.SyntheticsMobileTestConfig,
            message: String,
            name: String,
            options: Datadog.SyntheticsMobileTestOptions,
            type: Datadog.SyntheticsMobileTest.TypeValue,
            deviceIds: [String]?,
            monitorId: Int64?,
            publicId: String?,
            status: Datadog.SyntheticsMobileTest.Status?,
            steps: [Datadog.SyntheticsMobileStep]?,
            tags: [String]?
        ) {
            self.config = config
            self.message = message
            self.name = name
            self.options = options
            self.type = type
            self.deviceIds = deviceIds
            self.monitorId = monitorId
            self.publicId = publicId
            self.status = status
            self.steps = steps
            self.tags = tags
        }
    }
}

extension Datadog.SyntheticsMobileTest.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "live": .live
            case "paused": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .live: "live"
        case .paused: "paused"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsMobileTest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SyntheticsMobileTest {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case live
        case paused
        case other(String)
    }
}

extension Datadog.SyntheticsMobileTest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mobile
    }
}
