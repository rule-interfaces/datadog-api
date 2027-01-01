public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_19
public import Datadog_Types_23
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts14.V1.Synthetics.Tests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mobile: Mobile.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts14.V1.Synthetics.Tests.Mobile.Request.Create) async throws(Datadog.Failure) -> Datadog.SyntheticsMobileTest
            func get(publicId: String) async throws(Datadog.Failure) -> Datadog.SyntheticsMobileTest
            func replace(publicId: String, _ request: DatadogContracts14.V1.Synthetics.Tests.Mobile.Request.Replace) async throws(Datadog.Failure) -> Datadog.SyntheticsMobileTest
        }
    }
}

extension DatadogContracts14.V1.Synthetics.Tests.Mobile: HTTP.Interface {}

extension DatadogContracts14.V1.Synthetics.Tests.Mobile.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/synthetics/tests/mobile"
        HTTP.Body.json(DatadogContracts14.V1.Synthetics.Tests.Mobile.Request.Create.self)
    }
}

extension DatadogContracts14.V1.Synthetics.Tests.Mobile.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/synthetics/tests/mobile"
        \.publicId
    }
}

extension DatadogContracts14.V1.Synthetics.Tests.Mobile.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/synthetics/tests/mobile"
        \.publicId
        HTTP.Body.json(DatadogContracts14.V1.Synthetics.Tests.Mobile.Request.Replace.self)
    }
}

extension DatadogContracts14.V1.Synthetics.Tests.Mobile {
    public enum Request {}
}

extension DatadogContracts14.V1.Synthetics.Tests.Mobile.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var config: Datadog.SyntheticsMobileTestConfig
        public var message: String
        public var name: String
        public var options: Datadog.SyntheticsMobileTestOptions
        public let type: DatadogContracts14.V1.Synthetics.Tests.Mobile.Request.Create.TypeValue
        public var deviceIds: [String]?
        public var monitorId: Int64?
        public var publicId: String?
        public var status: DatadogContracts14.V1.Synthetics.Tests.Mobile.Request.Create.Status?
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
            status: DatadogContracts14.V1.Synthetics.Tests.Mobile.Request.Create.Status? = nil,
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
            type: DatadogContracts14.V1.Synthetics.Tests.Mobile.Request.Create.TypeValue,
            deviceIds: [String]?,
            monitorId: Int64?,
            publicId: String?,
            status: DatadogContracts14.V1.Synthetics.Tests.Mobile.Request.Create.Status?,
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

extension DatadogContracts14.V1.Synthetics.Tests.Mobile.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var config: Datadog.SyntheticsMobileTestConfig
        public var message: String
        public var name: String
        public var options: Datadog.SyntheticsMobileTestOptions
        public let type: DatadogContracts14.V1.Synthetics.Tests.Mobile.Request.Replace.TypeValue
        public var deviceIds: [String]?
        public var monitorId: Int64?
        public var publicId: String?
        public var status: DatadogContracts14.V1.Synthetics.Tests.Mobile.Request.Replace.Status?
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
            status: DatadogContracts14.V1.Synthetics.Tests.Mobile.Request.Replace.Status? = nil,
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
            type: DatadogContracts14.V1.Synthetics.Tests.Mobile.Request.Replace.TypeValue,
            deviceIds: [String]?,
            monitorId: Int64?,
            publicId: String?,
            status: DatadogContracts14.V1.Synthetics.Tests.Mobile.Request.Replace.Status?,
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

extension DatadogContracts14.V1.Synthetics.Tests.Mobile.Request.Create.Status {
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

extension DatadogContracts14.V1.Synthetics.Tests.Mobile.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension DatadogContracts14.V1.Synthetics.Tests.Mobile.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case live
        case paused
        case other(String)
    }
}

extension DatadogContracts14.V1.Synthetics.Tests.Mobile.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mobile
    }
}

extension DatadogContracts14.V1.Synthetics.Tests.Mobile.Request.Replace.Status {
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

extension DatadogContracts14.V1.Synthetics.Tests.Mobile.Request.Replace.TypeValue {
    public var description: String { rawValue }
}

extension DatadogContracts14.V1.Synthetics.Tests.Mobile.Request.Replace {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case live
        case paused
        case other(String)
    }
}

extension DatadogContracts14.V1.Synthetics.Tests.Mobile.Request.Replace {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mobile
    }
}
