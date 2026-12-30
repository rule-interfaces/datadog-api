import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsAssertionTarget: Hashable, Sendable, JSON.Coded {
        public var `operator`: Datadog.SyntheticsAssertionTarget.Operator
        public var target: Datadog.SyntheticsAssertionTargetValue
        public var type: Datadog.SyntheticsAssertionTarget.TypeValue
        public var property: String?
        @Named("timingsScope")
        public var timingsScope: Datadog.SyntheticsAssertionTarget.TimingsScope?

        public init(
            operator: Datadog.SyntheticsAssertionTarget.Operator,
            target: Datadog.SyntheticsAssertionTargetValue,
            type: Datadog.SyntheticsAssertionTarget.TypeValue,
            property: String? = nil,
            timingsScope: Datadog.SyntheticsAssertionTarget.TimingsScope? = nil
        ) {
            self.`operator` = `operator`
            self.target = target
            self.type = type
            self.property = property
            self.timingsScope = timingsScope
        }
    }
}

extension Datadog.SyntheticsAssertionTarget.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contains": .contains
            case "doesNotContain": .doesNotContain
            case "is": .`is`
            case "isNot": .isNot
            case "lessThan": .lessThan
            case "lessThanOrEqual": .lessThanOrEqual
            case "moreThan": .moreThan
            case "moreThanOrEqual": .moreThanOrEqual
            case "matches": .matches
            case "doesNotMatch": .doesNotMatch
            case "validates": .validates
            case "isInMoreThan": .isInMoreThan
            case "isInLessThan": .isInLessThan
            case "doesNotExist": .doesNotExist
            case "isUndefined": .isUndefined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contains: "contains"
        case .doesNotContain: "doesNotContain"
        case .`is`: "is"
        case .isNot: "isNot"
        case .lessThan: "lessThan"
        case .lessThanOrEqual: "lessThanOrEqual"
        case .moreThan: "moreThan"
        case .moreThanOrEqual: "moreThanOrEqual"
        case .matches: "matches"
        case .doesNotMatch: "doesNotMatch"
        case .validates: "validates"
        case .isInMoreThan: "isInMoreThan"
        case .isInLessThan: "isInLessThan"
        case .doesNotExist: "doesNotExist"
        case .isUndefined: "isUndefined"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsAssertionTarget.TimingsScope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "withoutDNS": .withoutDns
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .withoutDns: "withoutDNS"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsAssertionTarget.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "body": .body
            case "header": .header
            case "statusCode": .statusCode
            case "certificate": .certificate
            case "responseTime": .responseTime
            case "property": .property
            case "recordEvery": .recordEvery
            case "recordSome": .recordSome
            case "tlsVersion": .tlsVersion
            case "minTlsVersion": .minTlsVersion
            case "latency": .latency
            case "packetLossPercentage": .packetLossPercentage
            case "packetsReceived": .packetsReceived
            case "networkHop": .networkHop
            case "receivedMessage": .receivedMessage
            case "grpcHealthcheckStatus": .grpcHealthcheckStatus
            case "grpcMetadata": .grpcMetadata
            case "grpcProto": .grpcProto
            case "connection": .connection
            case "multiNetworkHop": .multiNetworkHop
            case "jitter": .jitter
            case "mcpToolNameLength": .mcpToolNameLength
            case "mcpToolCount": .mcpToolCount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .body: "body"
        case .header: "header"
        case .statusCode: "statusCode"
        case .certificate: "certificate"
        case .responseTime: "responseTime"
        case .property: "property"
        case .recordEvery: "recordEvery"
        case .recordSome: "recordSome"
        case .tlsVersion: "tlsVersion"
        case .minTlsVersion: "minTlsVersion"
        case .latency: "latency"
        case .packetLossPercentage: "packetLossPercentage"
        case .packetsReceived: "packetsReceived"
        case .networkHop: "networkHop"
        case .receivedMessage: "receivedMessage"
        case .grpcHealthcheckStatus: "grpcHealthcheckStatus"
        case .grpcMetadata: "grpcMetadata"
        case .grpcProto: "grpcProto"
        case .connection: "connection"
        case .multiNetworkHop: "multiNetworkHop"
        case .jitter: "jitter"
        case .mcpToolNameLength: "mcpToolNameLength"
        case .mcpToolCount: "mcpToolCount"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsAssertionTarget {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contains
        case doesNotContain
        case `is`
        case isNot
        case lessThan
        case lessThanOrEqual
        case moreThan
        case moreThanOrEqual
        case matches
        case doesNotMatch
        case validates
        case isInMoreThan
        case isInLessThan
        case doesNotExist
        case isUndefined
        case other(String)
    }
}

extension Datadog.SyntheticsAssertionTarget {
    public enum TimingsScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case withoutDns
        case other(String)
    }
}

extension Datadog.SyntheticsAssertionTarget {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case body
        case header
        case statusCode
        case certificate
        case responseTime
        case property
        case recordEvery
        case recordSome
        case tlsVersion
        case minTlsVersion
        case latency
        case packetLossPercentage
        case packetsReceived
        case networkHop
        case receivedMessage
        case grpcHealthcheckStatus
        case grpcMetadata
        case grpcProto
        case connection
        case multiNetworkHop
        case jitter
        case mcpToolNameLength
        case mcpToolCount
        case other(String)
    }
}
