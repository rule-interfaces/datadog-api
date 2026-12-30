public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMSdkConfigDynamicOption: Hashable, Sendable, JSON.Coded {
        public let rcSerializedType: Datadog.RUMSdkConfigDynamicOption.RcSerializedType
        public var strategy: Datadog.RUMSdkConfigDynamicOption.Strategy
        public var attribute: String?
        public var extractor: Datadog.RUMSdkConfigSerializedRegex?
        public var key: String?
        public var name: String?
        public var path: String?
        public var selector: String?

        public init(
            strategy: Datadog.RUMSdkConfigDynamicOption.Strategy,
            attribute: String? = nil,
            extractor: Datadog.RUMSdkConfigSerializedRegex? = nil,
            key: String? = nil,
            name: String? = nil,
            path: String? = nil,
            selector: String? = nil
        ) {
            self.strategy = strategy
            self.attribute = attribute
            self.extractor = extractor
            self.key = key
            self.name = name
            self.path = path
            self.selector = selector
            self.rcSerializedType = .dynamic
        }

        private init(
            rcSerializedType: Datadog.RUMSdkConfigDynamicOption.RcSerializedType,
            strategy: Datadog.RUMSdkConfigDynamicOption.Strategy,
            attribute: String?,
            extractor: Datadog.RUMSdkConfigSerializedRegex?,
            key: String?,
            name: String?,
            path: String?,
            selector: String?
        ) {
            self.rcSerializedType = rcSerializedType
            self.strategy = strategy
            self.attribute = attribute
            self.extractor = extractor
            self.key = key
            self.name = name
            self.path = path
            self.selector = selector
        }
    }
}

extension Datadog.RUMSdkConfigDynamicOption.RcSerializedType {
    public var description: String { rawValue }
}

extension Datadog.RUMSdkConfigDynamicOption.Strategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "js": .js
            case "cookie": .cookie
            case "dom": .dom
            case "localStorage": .localStorage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .js: "js"
        case .cookie: "cookie"
        case .dom: "dom"
        case .localStorage: "localStorage"
        case .other(let value): value
        }
    }
}

extension Datadog.RUMSdkConfigDynamicOption {
    public enum RcSerializedType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dynamic
    }
}

extension Datadog.RUMSdkConfigDynamicOption {
    public enum Strategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case js
        case cookie
        case dom
        case localStorage
        case other(String)
    }
}
