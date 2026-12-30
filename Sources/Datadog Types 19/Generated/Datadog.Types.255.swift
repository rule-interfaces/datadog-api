public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsAssertionXPathTarget: Hashable, Sendable, JSON.Coded {
        public let `operator`: Datadog.SyntheticsAssertionXPathTarget.Operator
        public var type: Datadog.SyntheticsAssertionXPathTarget.TypeValue
        public var property: String?
        public var target: Datadog.SyntheticsAssertionXPathTargetTarget?

        public init(type: Datadog.SyntheticsAssertionXPathTarget.TypeValue, property: String? = nil, target: Datadog.SyntheticsAssertionXPathTargetTarget? = nil) {
            self.type = type
            self.property = property
            self.target = target
            self.`operator` = .validatesXPath
        }

        private init(
            operator: Datadog.SyntheticsAssertionXPathTarget.Operator,
            type: Datadog.SyntheticsAssertionXPathTarget.TypeValue,
            property: String?,
            target: Datadog.SyntheticsAssertionXPathTargetTarget?
        ) {
            self.`operator` = `operator`
            self.type = type
            self.property = property
            self.target = target
        }
    }
}

extension Datadog.SyntheticsAssertionXPathTarget.Operator {
    public var description: String { rawValue }
}

extension Datadog.SyntheticsAssertionXPathTarget.TypeValue {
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

extension Datadog.SyntheticsAssertionXPathTarget {
    public enum Operator: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case validatesXPath
    }
}

extension Datadog.SyntheticsAssertionXPathTarget {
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
