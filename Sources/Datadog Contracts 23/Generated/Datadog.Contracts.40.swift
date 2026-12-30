public import Datadog_Types
public import Datadog_Types_19
public import Datadog_Types_23
public import Datadog_Types_24
public import Datadog_Types_8
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts23.V1.Synthetics.Tests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Browser: Browser.Interface, Sendable {
        public protocol Interface {
            var results: DatadogContracts23.V1.Synthetics.Tests.Browser.Results { get }
            func create(_ request: DatadogContracts23.V1.Synthetics.Tests.Browser.Request.Create) async throws(Datadog.Failure) -> Datadog.SyntheticsBrowserTest
            func get(publicId: String) async throws(Datadog.Failure) -> Datadog.SyntheticsBrowserTest
            func replace(publicId: String, _ request: DatadogContracts23.V1.Synthetics.Tests.Browser.Request.Replace) async throws(Datadog.Failure) -> Datadog.SyntheticsBrowserTest
        }
    }
}

extension DatadogContracts23.V1.Synthetics.Tests.Browser: HTTP.Interface {}

extension DatadogContracts23.V1.Synthetics.Tests.Browser.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/synthetics/tests/browser"
        HTTP.Body.json(DatadogContracts23.V1.Synthetics.Tests.Browser.Request.Create.self)
    }
}

extension DatadogContracts23.V1.Synthetics.Tests.Browser.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/synthetics/tests/browser"
        \.publicId
    }
}

extension DatadogContracts23.V1.Synthetics.Tests.Browser.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/synthetics/tests/browser"
        \.publicId
        HTTP.Body.json(DatadogContracts23.V1.Synthetics.Tests.Browser.Request.Replace.self)
    }
}

extension DatadogContracts23.V1.Synthetics.Tests.Browser {
    public enum Request {}
}

extension DatadogContracts23.V1.Synthetics.Tests.Browser.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var config: Datadog.SyntheticsBrowserTestConfig
        public var locations: [String]
        public var message: String
        public var name: String
        public var options: Datadog.V1SyntheticsTestOptions
        public let type: DatadogContracts23.V1.Synthetics.Tests.Browser.Request.Create.TypeValue
        public var monitorId: Int64?
        public var publicId: String?
        public var status: DatadogContracts23.V1.Synthetics.Tests.Browser.Request.Create.Status?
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
            status: DatadogContracts23.V1.Synthetics.Tests.Browser.Request.Create.Status? = nil,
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
            type: DatadogContracts23.V1.Synthetics.Tests.Browser.Request.Create.TypeValue,
            monitorId: Int64?,
            publicId: String?,
            status: DatadogContracts23.V1.Synthetics.Tests.Browser.Request.Create.Status?,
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

extension DatadogContracts23.V1.Synthetics.Tests.Browser.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var config: Datadog.SyntheticsBrowserTestConfig
        public var locations: [String]
        public var message: String
        public var name: String
        public var options: Datadog.V1SyntheticsTestOptions
        public let type: DatadogContracts23.V1.Synthetics.Tests.Browser.Request.Replace.TypeValue
        public var monitorId: Int64?
        public var publicId: String?
        public var status: DatadogContracts23.V1.Synthetics.Tests.Browser.Request.Replace.Status?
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
            status: DatadogContracts23.V1.Synthetics.Tests.Browser.Request.Replace.Status? = nil,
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
            type: DatadogContracts23.V1.Synthetics.Tests.Browser.Request.Replace.TypeValue,
            monitorId: Int64?,
            publicId: String?,
            status: DatadogContracts23.V1.Synthetics.Tests.Browser.Request.Replace.Status?,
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

extension DatadogContracts23.V1.Synthetics.Tests.Browser.Request.Create.Status {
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

extension DatadogContracts23.V1.Synthetics.Tests.Browser.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension DatadogContracts23.V1.Synthetics.Tests.Browser.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case live
        case paused
        case other(String)
    }
}

extension DatadogContracts23.V1.Synthetics.Tests.Browser.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case browser
    }
}

extension DatadogContracts23.V1.Synthetics.Tests.Browser.Request.Replace.Status {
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

extension DatadogContracts23.V1.Synthetics.Tests.Browser.Request.Replace.TypeValue {
    public var description: String { rawValue }
}

extension DatadogContracts23.V1.Synthetics.Tests.Browser.Request.Replace {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case live
        case paused
        case other(String)
    }
}

extension DatadogContracts23.V1.Synthetics.Tests.Browser.Request.Replace {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case browser
    }
}
