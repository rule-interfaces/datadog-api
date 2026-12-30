public import Datadog_Types_1
public import JSON

extension Datadog {
    public enum CustomAttributeValuesUnion: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case textList([String])
        indirect case number(Double)
        indirect case numberList([Double])
        case other(JSON)
    }
}

extension Datadog.CustomAttributeValuesUnion {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .textList(try JSON.Array(String.coder).parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .numberList(try JSON.Array(Double.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .textList(let value): try JSON.Array(String.coder).json(value)
                case .number(let value): try Double.coder.json(value)
                case .numberList(let value): try JSON.Array(Double.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
