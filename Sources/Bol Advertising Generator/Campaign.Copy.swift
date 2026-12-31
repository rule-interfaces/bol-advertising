#if Generator
    import Byte
    import File_System
    import OpenAPI_Interface_Command

    extension Campaign {
        enum Copy {}
    }

    extension Campaign.Copy {
        static func write() throws(OpenAPI.Generator.Command.Error) {
            let original = "Tests/Fixtures/campaign-management.yml"
            let copy = "Tests/Fixtures/campaign-management.indented.yml"
            let text: Swift.String
            do {
                let bytes = try File(try File.Path(original)).read.bytes()
                text = Swift.String(decoding: bytes.map(\.underlying), as: UTF8.self)
            } catch {
                throw .file(original, error)
            }
            do {
                try File(try File.Path(copy)).write.atomic(indented(text))
            } catch {
                throw .file(copy, error)
            }
        }

        private static func indented(_ text: Swift.String) -> Swift.String {
            var openings: [Int] = []
            let lines = text.split(separator: "\n", omittingEmptySubsequences: false).map { line -> Swift.String in
                let depth = line.prefix { $0 == " " }.count
                let rest = line.dropFirst(depth)
                if rest.hasSuffix("[") || rest.hasSuffix("[ {") {
                    openings.append(depth)
                } else if rest == "]" || rest == "} ]", openings.popLast() == depth {
                    return " " + line
                }
                return Swift.String(line)
            }
            return lines.joined(separator: "\n")
        }
    }
#endif
