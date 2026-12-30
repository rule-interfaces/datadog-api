public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_11
public import Datadog_Types_12
public import Datadog_Types_13
public import Datadog_Types_15
public import JSON

extension Datadog {
    public enum SourcemapItem: Hashable, Sendable, JSON.Coded {
        indirect case jsSourcemapData(Datadog.JSSourcemapData)
        indirect case reactNativeSourcemapData(Datadog.ReactNativeSourcemapData)
        indirect case iosSourcemapData(Datadog.IOSSourcemapData)
        indirect case jvmSourcemapData(Datadog.JVMSourcemapData)
        indirect case flutterSourcemapData(Datadog.FlutterSourcemapData)
        indirect case elfSourcemapData(Datadog.ELFSourcemapData)
        indirect case ndkSourcemapData(Datadog.NDKSourcemapData)
        indirect case il2CppSourcemapData(Datadog.IL2CPPSourcemapData)
        indirect case wasmSourcemapData(Datadog.WASMSourcemapData)
        indirect case portablePdbSourcemapData(Datadog.PortablePdbSourcemapData)
        case other(JSON)
    }
}

extension Datadog.SourcemapItem {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("sourcemaps") {
                    do throws(JSON.Error) {
                        return .jsSourcemapData(try Datadog.JSSourcemapData.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("sourcemaps") {
                    do throws(JSON.Error) {
                        return .reactNativeSourcemapData(try Datadog.ReactNativeSourcemapData.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("sourcemaps") {
                    do throws(JSON.Error) {
                        return .iosSourcemapData(try Datadog.IOSSourcemapData.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("sourcemaps") {
                    do throws(JSON.Error) {
                        return .jvmSourcemapData(try Datadog.JVMSourcemapData.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("sourcemaps") {
                    do throws(JSON.Error) {
                        return .flutterSourcemapData(try Datadog.FlutterSourcemapData.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("sourcemaps") {
                    do throws(JSON.Error) {
                        return .elfSourcemapData(try Datadog.ELFSourcemapData.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("sourcemaps") {
                    do throws(JSON.Error) {
                        return .ndkSourcemapData(try Datadog.NDKSourcemapData.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("sourcemaps") {
                    do throws(JSON.Error) {
                        return .il2CppSourcemapData(try Datadog.IL2CPPSourcemapData.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("sourcemaps") {
                    do throws(JSON.Error) {
                        return .wasmSourcemapData(try Datadog.WASMSourcemapData.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("sourcemaps") { return .portablePdbSourcemapData(try Datadog.PortablePdbSourcemapData.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .jsSourcemapData(let value): try Datadog.JSSourcemapData.coder.json(value)
                case .reactNativeSourcemapData(let value): try Datadog.ReactNativeSourcemapData.coder.json(value)
                case .iosSourcemapData(let value): try Datadog.IOSSourcemapData.coder.json(value)
                case .jvmSourcemapData(let value): try Datadog.JVMSourcemapData.coder.json(value)
                case .flutterSourcemapData(let value): try Datadog.FlutterSourcemapData.coder.json(value)
                case .elfSourcemapData(let value): try Datadog.ELFSourcemapData.coder.json(value)
                case .ndkSourcemapData(let value): try Datadog.NDKSourcemapData.coder.json(value)
                case .il2CppSourcemapData(let value): try Datadog.IL2CPPSourcemapData.coder.json(value)
                case .wasmSourcemapData(let value): try Datadog.WASMSourcemapData.coder.json(value)
                case .portablePdbSourcemapData(let value): try Datadog.PortablePdbSourcemapData.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
