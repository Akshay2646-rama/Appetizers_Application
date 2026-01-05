//
//  Network_Manger.swift
//  Networkmanger
//
//  Created by Nxtwave on 07/08/25.
//

import SwiftUI

enum APError: Error {
    case invalidURL
    case invalidData
}

final class NetworkManager {
    
    static let shared = NetworkManager()
    private let cache = NSCache<NSString, UIImage>()
    static let  baseURL = "https://dummyjson.com/recipes"
    
    
    private init() { }
    
    
    func getAppetizers() async throws -> [Recipe] {
        
        guard let url = URL(string : NetworkManager.baseURL) else {
            throw APError.invalidURL
        }
        
        
        let (data, _) = try await URLSession.shared.data(from: url)
        
        do {
            let decoder = JSONDecoder()
            return try decoder.decode(Welcome.self, from: data).recipes
        } catch {
            throw APError.invalidData
        }
    }
    
    
    func loadImage(from urlString: String) async -> UIImage? {
        if let cached = cache.object(forKey: urlString as NSString) {
            return cached
        }
        
        guard let url = URL(string: urlString) else { return nil }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            if let image = UIImage(data: data) {
                cache.setObject(image, forKey: urlString as NSString)
                return image
            }
        } catch {
            print("Image load error:", error)
        }
        
        return nil
    }
}
    //
    //    func downloadImage(fromURLString urlString: String, completed: @escaping (UIImage?) -> Void) {
    //
    //        let cacheKey = NSString(string: urlString)
    //        if let image = cache.object(forKey: cacheKey) {
    //            completed(image)
    //            return
    //        }
    //        guard let url = URL(string: urlString) else {
    //            completed(nil)
    //            return
    //        }
    //
    //        let task = URLSession.shared.dataTask(with: URLRequest(url: url)) { data, response, error in
    //            guard let data, let image = UIImage(data: data) else {
    //                completed(nil)
    //                return
    //            }
    //
    //            self.cache.setObject(image, forKey: cacheKey)
    //            completed(image)
    //        }
    //
    //        task.resume()
    //    }
    //}

