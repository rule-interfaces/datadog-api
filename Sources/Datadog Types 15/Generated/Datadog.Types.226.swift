public import Datadog_Types_1
public import Datadog_Types_8
public import JSON

extension Datadog {
    public enum SyntheticsNetworkAssertion: Hashable, Sendable, JSON.Coded {
        indirect case syntheticsNetworkAssertionLatency(Datadog.SyntheticsNetworkAssertionLatency)
        indirect case syntheticsNetworkAssertionMultiNetworkHop(Datadog.SyntheticsNetworkAssertionMultiNetworkHop)
        indirect case syntheticsNetworkAssertionPacketLossPercentage(Datadog.SyntheticsNetworkAssertionPacketLossPercentage)
        indirect case syntheticsNetworkAssertionJitter(Datadog.SyntheticsNetworkAssertionJitter)
        case other(JSON)
    }
}

extension Datadog.SyntheticsNetworkAssertion {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("latency") { return .syntheticsNetworkAssertionLatency(try Datadog.SyntheticsNetworkAssertionLatency.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("multiNetworkHop") {
                    return .syntheticsNetworkAssertionMultiNetworkHop(try Datadog.SyntheticsNetworkAssertionMultiNetworkHop.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("packetLossPercentage") {
                    return .syntheticsNetworkAssertionPacketLossPercentage(try Datadog.SyntheticsNetworkAssertionPacketLossPercentage.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("jitter") { return .syntheticsNetworkAssertionJitter(try Datadog.SyntheticsNetworkAssertionJitter.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .syntheticsNetworkAssertionLatency(let value): try Datadog.SyntheticsNetworkAssertionLatency.coder.json(value)
                case .syntheticsNetworkAssertionMultiNetworkHop(let value): try Datadog.SyntheticsNetworkAssertionMultiNetworkHop.coder.json(value)
                case .syntheticsNetworkAssertionPacketLossPercentage(let value): try Datadog.SyntheticsNetworkAssertionPacketLossPercentage.coder.json(value)
                case .syntheticsNetworkAssertionJitter(let value): try Datadog.SyntheticsNetworkAssertionJitter.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
