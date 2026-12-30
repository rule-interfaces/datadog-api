public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AIGuardContentPart: Hashable, Sendable, JSON.Coded {
        public var type: Datadog.AIGuardContentPart.TypeValue
        public var imageUrl: Datadog.AIGuardImageURL?
        public var text: String?

        public init(type: Datadog.AIGuardContentPart.TypeValue, imageUrl: Datadog.AIGuardImageURL? = nil, text: String? = nil) {
            self.type = type
            self.imageUrl = imageUrl
            self.text = text
        }
    }
}

extension Datadog.AIGuardContentPart.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "image_url": .imageUrl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .imageUrl: "image_url"
        case .other(let value): value
        }
    }
}

extension Datadog.AIGuardContentPart {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case imageUrl
        case other(String)
    }
}
