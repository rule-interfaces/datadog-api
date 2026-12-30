public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_23
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsBrowserTest: Hashable, Sendable, JSON.Coded {
        public var config: Datadog.SyntheticsBrowserTestConfig
        public var locations: [String]
        public var message: String
        public var name: String
        public var options: Datadog.V1SyntheticsTestOptions
        public let type: Datadog.SyntheticsBrowserTest.TypeValue
        public var monitorId: Int64?
        public var publicId: String?
        public var status: Datadog.SyntheticsBrowserTest.Status?
        public var steps: [Datadog.SyntheticsStep]?
        public var tags: [String]?

        @inline(never)
        public init(
            config: Datadog.SyntheticsBrowserTestConfig,
            locations: [String],
            message: String,
            name: String,
            options: Datadog.V1SyntheticsTestOptions,
            monitorId: Int64? = nil,
            publicId: String? = nil,
            status: Datadog.SyntheticsBrowserTest.Status? = nil,
            steps: [Datadog.SyntheticsStep]? = nil,
            tags: [String]? = nil
        ) {
            self.config = config
            self.locations = locations
            self.message = message
            self.name = name
            self.options = options
            self.monitorId = monitorId
            self.publicId = publicId
            self.status = status
            self.steps = steps
            self.tags = tags
            self.type = .browser
        }

        private init(
            config: Datadog.SyntheticsBrowserTestConfig,
            locations: [String],
            message: String,
            name: String,
            options: Datadog.V1SyntheticsTestOptions,
            type: Datadog.SyntheticsBrowserTest.TypeValue,
            monitorId: Int64?,
            publicId: String?,
            status: Datadog.SyntheticsBrowserTest.Status?,
            steps: [Datadog.SyntheticsStep]?,
            tags: [String]?
        ) {
            self.config = config
            self.locations = locations
            self.message = message
            self.name = name
            self.options = options
            self.type = type
            self.monitorId = monitorId
            self.publicId = publicId
            self.status = status
            self.steps = steps
            self.tags = tags
        }
    }
}

extension Datadog.SyntheticsBrowserTest.Status {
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

extension Datadog.SyntheticsBrowserTest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SyntheticsBrowserTest {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case live
        case paused
        case other(String)
    }
}

extension Datadog.SyntheticsBrowserTest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case browser
    }
}
