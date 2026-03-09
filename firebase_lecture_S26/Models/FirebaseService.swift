//
//  FirebaseService.swift
//  firebase_lecture_S26
//
//  Created by Alec Hance on 3/4/26.
//

import FirebaseFirestore

class FirebaseService {
    static let shared = FirebaseService()
    let db: Firestore
    
    private init() {
        db = Firestore.firestore()
    }
    
    func addToWatchList(movie: Movie) {
        //let ref = db.collection("USERS").document("test").collection("MOVIES")
//        ref.document(movie.id.uuidString).setData([
//            "name": movie.name,
//            "duration": movie.duration,
//            "year": movie.year,
//            "status": movie.status
//        ])
        do {
            try db.collection("USERS").document("test").collection("MOVIES").document(movie.id.uuidString).setData(from: movie)
            
        } catch {
            print("error handling")
        }
    }
    
    func getMovies() async -> [Movie] {
        let ref = db.collection("USERS").document("test").collection("MOVIES")
        var movies: [Movie] = []
        do {
            let querySnapshot = try await ref.getDocuments()
            for document in querySnapshot.documents {
//                let data = document.data()
//                if let name = data["name"] as? String,
//                   let duration = data["duration"] as? Int,
//                   let year = data["year"] as? Int,
//                   let status = data["status"] as? Int,
//                   let id = UUID(uuidString: document.documentID) {
//                    movies.append(Movie(name: name, duration: duration, year: year, status: status))
//                }
                if let movie = try? document.data(as: Movie.self) {
                    movies.append(movie)
                }
            }
        } catch {
            print("error")
        }
        return movies
    }
    
    func removeFromWatchList(movie: Movie) async {
        let ref = db.collection("USERS").document("test").collection("MOVIES").document(movie.id.uuidString)
        do {
            try await ref.delete()
        } catch {
            print("Error deleting movie")
        }
    }
}


