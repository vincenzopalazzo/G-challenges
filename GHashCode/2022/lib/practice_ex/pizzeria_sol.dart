import 'dart:math';

import 'package:hashd/core/solution.dart';
import 'package:hashd/practice_ex/model.dart';

/// Implementation Solution of Hash code 2022
/// https://codingcompetitions.withgoogle.com/hashcode/round/00000000008f5ca9/00000000008f6f33
///
/// Author: https://github.com/vincenzopalazzo
class OnePizza extends Solution<Restaurant> {
  Map<String, int> likeCounter = {};
  Map<String, int> dislikeCounter = {};
  int totLikeIngredient = 0;
  int totDislikeIngredient = 0;

  void addLikeIngredient(String ingredient) {
    if (likeCounter.containsKey(ingredient)) {
      var counter = likeCounter[ingredient]!;
      likeCounter[ingredient] = counter + 1;
      return;
    }
    totLikeIngredient++;
    likeCounter[ingredient] = 1;
  }

  void addDislikeIngredient(String ingredient) {
    if (dislikeCounter.containsKey(ingredient)) {
      var counter = dislikeCounter[ingredient]!;
      dislikeCounter[ingredient] = counter + 1;
      return;
    }
    totDislikeIngredient++;
    dislikeCounter[ingredient] = 1;
  }

  /// First step of the algorithm
  /// fill the map to take into count the number of ingredients
  /// Time Complexity O(N)
  void fillCounterMaps(Restaurant restaurant) {
    for (var client in restaurant.clients) {
      for (var element in client.preference) {
        addLikeIngredient(element);
      }
      for (var element in client.dislike) {
        addDislikeIngredient(element);
      }
    }
  }

  /// idf of an ingredient: ln(N / df), where df is the number of clients
  /// mentioning it and N the total number of clients. Rare ingredients
  /// carry more information, so they weigh more (issue #5).
  double idf(int df, int totalClients) {
    if (df <= 0 || totalClients <= 0) {
      return 0;
    }
    return log(totalClients / df);
  }

  /// Second step: tf-idf ranking of the clients (issue #5).
  ///
  /// tf is each client's preference/dislike count normalised by the total
  /// number of distinct ingredients; idf weights each ingredient by how
  /// rare it is across all clients. Clients whose likes are rare (and
  /// dislikes common) rank higher and get priority when building the
  /// pizza, because satisfying them blocks fewer other clients.
  ///
  ///   likeRank    = sum over liked ingredients of idf / totLike
  ///   dislikeRank = 1 - sum over disliked ingredients of idf / totDislike
  ///   rank        = likeRank + dislikeRank
  ///
  /// Time complexity O(N * avg ingredients + N log N)
  void rankingUserByLike(List<Client> clients) {
    final totalClients = clients.length;
    for (var client in clients) {
      var likeScore = 0.0;
      for (var ingredient in client.preference) {
        likeScore += idf(likeCounter[ingredient] ?? 0, totalClients);
      }
      var dislikeScore = 0.0;
      for (var ingredient in client.dislike) {
        dislikeScore += idf(dislikeCounter[ingredient] ?? 0, totalClients);
      }
      client.likeRank =
          totLikeIngredient == 0 ? 0 : likeScore / totLikeIngredient;
      client.dislikeRank = totDislikeIngredient == 0
          ? 1
          : 1 - dislikeScore / totDislikeIngredient;
      client.rank = client.likeRank + client.dislikeRank;
    }
    // Sort by rank (descending, via Client.compareTo)
    clients.sort();
    rawLog(clients);
  }

  /// The last step is to make the pizza with the rank result
  /// so we give more important to people with a high rank
  /// due the sorting list of client by rank.
  ///
  /// Time complexity O(Clients * Ingredient)
  void makePizza(Pizza pizza, List<Client> clients) {
    for (var client in clients) {
      pizza.addClientChoice(client);
    }
  }

  @override
  Pizza solve(Restaurant input) {
    fillCounterMaps(input);
    rankingUserByLike(input.clients);
    var pizza = Pizza();
    makePizza(pizza, input.clients);
    return pizza;
  }

  @override
  Restaurant parse() {
    var restaurant = Restaurant(clients: List.empty(growable: true));
    var clients = input!.readInt();
    for (var i = 0; i < clients; i++) {
      var likes = input!.splitRawLine();
      rawLog("Likes: ${likes.toString()}");
      var dislike = input!.splitRawLine();
      rawLog("Dislike: ${dislike.toString()}");
      var client = Client(
          preference:
              likes.isNotEmpty ? likes.getRange(1, likes.length).toSet() : {},
          dislike: dislike.isNotEmpty
              ? dislike.getRange(1, dislike.length).toSet()
              : {});
      restaurant.clients.add(client);
    }
    return restaurant;
  }

  @override
  void store(result) {
    if (result is! Pizza) {
      throw Exception("Wrong type of the result");
    }
    output!.writeLine(result.toString());
    rawLog(result.toString());
  }
}
