package import NewCodable

#if canImport(FoundationEssentials)
package import FoundationEssentials
#else
package import Foundation
#endif

extension NewJSONEncoder {
    package func encode(_ value: borrowing some JSONEncodable & ~Copyable) throws(CodingError.Encoding) -> Data {
        let bytes: GrowableEncodingBytes = try self.encode(value)
        let (storage, count) = bytes.deconstruct()
        guard let baseAddress = storage.baseAddress else {
            return Data()
        }
        return Data(bytesNoCopy: baseAddress, count: count, deallocator: .custom { pointer, _ in pointer.deallocate() })
    }
}
