public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_19
public import Datadog_Types_8
public import JSON

extension Datadog {
    public enum SyntheticsAssertion: Hashable, Sendable, JSON.Coded {
        indirect case syntheticsAssertionTarget(Datadog.SyntheticsAssertionTarget)
        indirect case syntheticsAssertionBodyHashTarget(Datadog.SyntheticsAssertionBodyHashTarget)
        indirect case syntheticsAssertionJsonPathTarget(Datadog.SyntheticsAssertionJSONPathTarget)
        indirect case syntheticsAssertionJsonSchemaTarget(Datadog.SyntheticsAssertionJSONSchemaTarget)
        indirect case syntheticsAssertionXPathTarget(Datadog.SyntheticsAssertionXPathTarget)
        indirect case syntheticsAssertionJavascript(Datadog.SyntheticsAssertionJavascript)
        indirect case syntheticsAssertionMcpServerCapabilitiesTarget(Datadog.SyntheticsAssertionMCPServerCapabilitiesTarget)
        indirect case syntheticsAssertionMcpRespectsSpecification(Datadog.SyntheticsAssertionMCPRespectsSpecification)
        case other(JSON)
    }
}

extension Datadog.SyntheticsAssertion {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("bodyHash") { return .syntheticsAssertionBodyHashTarget(try Datadog.SyntheticsAssertionBodyHashTarget.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcpServerCapabilities") {
                    return .syntheticsAssertionMcpServerCapabilitiesTarget(try Datadog.SyntheticsAssertionMCPServerCapabilitiesTarget.coder.parse(json: json))
                }
                if json.isObject && json["operator"] == .string("validatesJSONPath") {
                    return .syntheticsAssertionJsonPathTarget(try Datadog.SyntheticsAssertionJSONPathTarget.coder.parse(json: json))
                }
                if json.isObject && json["operator"] == .string("validatesJSONSchema") {
                    return .syntheticsAssertionJsonSchemaTarget(try Datadog.SyntheticsAssertionJSONSchemaTarget.coder.parse(json: json))
                }
                if json.isObject && json["operator"] == .string("validatesXPath") { return .syntheticsAssertionXPathTarget(try Datadog.SyntheticsAssertionXPathTarget.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("javascript") { return .syntheticsAssertionJavascript(try Datadog.SyntheticsAssertionJavascript.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcpRespectsSpecification") {
                    return .syntheticsAssertionMcpRespectsSpecification(try Datadog.SyntheticsAssertionMCPRespectsSpecification.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["type", "operator", "target"]) { return .syntheticsAssertionTarget(try Datadog.SyntheticsAssertionTarget.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .syntheticsAssertionTarget(let value): try Datadog.SyntheticsAssertionTarget.coder.json(value)
                case .syntheticsAssertionBodyHashTarget(let value): try Datadog.SyntheticsAssertionBodyHashTarget.coder.json(value)
                case .syntheticsAssertionJsonPathTarget(let value): try Datadog.SyntheticsAssertionJSONPathTarget.coder.json(value)
                case .syntheticsAssertionJsonSchemaTarget(let value): try Datadog.SyntheticsAssertionJSONSchemaTarget.coder.json(value)
                case .syntheticsAssertionXPathTarget(let value): try Datadog.SyntheticsAssertionXPathTarget.coder.json(value)
                case .syntheticsAssertionJavascript(let value): try Datadog.SyntheticsAssertionJavascript.coder.json(value)
                case .syntheticsAssertionMcpServerCapabilitiesTarget(let value): try Datadog.SyntheticsAssertionMCPServerCapabilitiesTarget.coder.json(value)
                case .syntheticsAssertionMcpRespectsSpecification(let value): try Datadog.SyntheticsAssertionMCPRespectsSpecification.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
