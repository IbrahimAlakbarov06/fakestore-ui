//
//  ImageLoader.swift
//  FakeStore
//
//  Created by İbrahim Alakbarov on 31.07.26.
//


import UIKit

final class ImageLoader {
    static let shared = ImageLoader()
    private init() {}

    private let cache = NSCache<NSString, UIImage>()
    private var runningTasks: [String: URLSessionDataTask] = [:]
    private let lock = NSLock()

    @discardableResult
    func loadImage(from urlString: String, completion: @escaping (Result<UIImage, Error>) -> Void) -> URLSessionDataTask? {
        if let cached = cache.object(forKey: urlString as NSString) {
            completion(.success(cached))
            return nil
        }

        guard let url = URL(string: urlString) else {
            completion(.failure(URLError(.badURL)))
            return nil
        }

        let task = URLSession.shared.dataTask(with: url) { [weak self] data, _, error in
            guard let self else { return }
            defer {
                self.lock.lock()
                self.runningTasks[urlString] = nil
                self.lock.unlock()
            }

            if let error = error {
                completion(.failure(error))
                return
            }
            guard let data = data, let image = UIImage(data: data) else {
                completion(.failure(URLError(.badServerResponse)))
                return
            }

            self.cache.setObject(image, forKey: urlString as NSString)
            completion(.success(image))
        }

        lock.lock()
        runningTasks[urlString] = task
        lock.unlock()

        task.resume()
        return task
    }

    func cancel(for urlString: String) {
        lock.lock()
        runningTasks[urlString]?.cancel()
        runningTasks[urlString] = nil
        lock.unlock()
    }
}