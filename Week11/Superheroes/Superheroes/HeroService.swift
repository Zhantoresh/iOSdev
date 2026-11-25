import Foundation


protocol HeroServicing {
    func fetchHeroes(completion: @escaping (Result<[Hero], Error>) -> Void)
    func fetchImageData(from url: URL, completion: @escaping (Data?) -> Void) -> URLSessionDataTask
}


final class HeroService: HeroServicing {
    private let allHeroesURL = URL(string: "https://cdn.jsdelivr.net/gh/akabab/superhero-api@0.3.0/api/all.json")

    
    func fetchHeroes(completion: @escaping (Result<[Hero], Error>) -> Void) {
        guard let url = allHeroesURL else {
            completion(.failure(URLError(.badURL)))
            return
        }

        let task = URLSession.shared.dataTask(with: url) { data, response, error in
           
            if let error {
                completion(.failure(error))
                return
            }

            
            guard let httpResponse = response as? HTTPURLResponse,
                  (200..<300).contains(httpResponse.statusCode),
                  let data else {
                completion(.failure(URLError(.badServerResponse)))
                return
            }

           
            do {
                let heroes = try JSONDecoder().decode([Hero].self, from: data)
                completion(.success(heroes))
            } catch {
                print("Decoding error:", error)
                completion(.failure(error))
            }
        }

        
        task.resume()
    }

    
    @discardableResult
    func fetchImageData(from url: URL, completion: @escaping (Data?) -> Void) -> URLSessionDataTask {
        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            guard error == nil,
                  let httpResponse = response as? HTTPURLResponse,
                  (200..<300).contains(httpResponse.statusCode),
                  let data else {
                completion(nil)
                return
            }
            completion(data)
        }
        task.resume()
        return task
    }
}
