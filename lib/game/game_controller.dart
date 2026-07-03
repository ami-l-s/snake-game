// lib/game/game_controller.dart
import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import '../models/game_models.dart';
import '../services/storage_service.dart';

class GameController extends ChangeNotifier {
  final Random _random = Random();

  // Game state
  GameState _gameState = GameState.idle;
  GameState get gameState => _gameState;

  int _score = 0;
  int get score => _score;

  int _coins = 0;
  int get coins => _coins;

  int _highScore = 0;
  int get highScore => _highScore;

  String _activePowerUpMessage = '';
  String get activePowerUpMessage => _activePowerUpMessage;

  // Snake and food (simplified – expand as needed)
  List<Point<int>> _snake = [Point(5, 5), Point(4, 5), Point(3, 5)];
  List<Point<int>> get snake => _snake;

  Point<int> _food = Point(10, 10);
  Point<int> get food => _food;

  Direction _currentDirection = Direction.right;
  Direction get currentDirection => _currentDirection;

  // Skin
  SnakeSkin _selectedSkin = allSkins.first;
  SnakeSkin get selectedSkin => _selectedSkin;
  SnakeSkin get currentSkin => _selectedSkin;

  // Game constants
  int get gridSize => 20;

  // Game timer
  Timer? _gameTimer;

  // Additional properties for widgets
  List<Portal> get portals => [];
  List<Point<int>> get obstacles => [];
  FoodType _foodType = FoodType.normal;
  FoodType get foodType => _foodType;
  Point<int>? get powerUpItem => null;
  PowerUpType? get powerUpItemType => null;
  List<ActivePowerUp> get activePowerUps => [];
  Direction get direction => _currentDirection;

  // Constructor
  GameController() {
    _loadCoins();
    _loadHighScore();
  }

  void _loadCoins() {
    _coins = StorageService.instance.coins;
    notifyListeners();
  }

  void _loadHighScore() {
    _highScore = StorageService.instance.highScore;
    notifyListeners();
  }

  void setSkin(SnakeSkin skin) {
    _selectedSkin = skin;
    notifyListeners();
  }

  void startGame() {
    _gameState = GameState.playing;
    _score = 0;
    _snake = [Point(5, 5), Point(4, 5), Point(3, 5)];
    _currentDirection = Direction.right;
    _generateFood();
    _startGameLoop();
    notifyListeners();
  }

  void _startGameLoop() {
    _gameTimer?.cancel();
    _gameTimer = Timer.periodic(const Duration(milliseconds: 200), (timer) {
      if (_gameState == GameState.playing) {
        _moveSnake();
      }
    });
  }

  void _moveSnake() {
    if (_snake.isEmpty) return;
    
    Point<int> head = _snake.first;
    Point<int> newHead = Point<int>(
      head.x + _currentDirection.delta.x, 
      head.y + _currentDirection.delta.y
    );

    // Check wall collision
    if (newHead.x < 1 || newHead.x > gridSize || newHead.y < 1 || newHead.y > gridSize) {
      _gameOver();
      return;
    }

    // Check self collision
    if (_snake.contains(newHead)) {
      _gameOver();
      return;
    }

    _snake.insert(0, newHead);

    // Check food
    if (newHead == _food) {
      // Add points based on food type
      int pointsToAdd = 1;
      switch (_foodType) {
        case FoodType.golden:
          pointsToAdd = 10;
          break;
        case FoodType.bonus:
          pointsToAdd = 3;
          break;
        case FoodType.powerUp:
          pointsToAdd = 2;
          break;
        default:
          pointsToAdd = 1;
      }
      _score += pointsToAdd;
      _generateFood();
    } else {
      _snake.removeLast();
    }

    notifyListeners();
  }

  void _gameOver() {
    _gameState = GameState.gameOver;
    _gameTimer?.cancel();
    saveStats(); // Auto-save stats when game over
    notifyListeners();
  }

  void togglePause() {
    if (_gameState == GameState.playing) {
      _gameState = GameState.paused;
      _gameTimer?.cancel();
    } else if (_gameState == GameState.paused) {
      _gameState = GameState.playing;
      _startGameLoop();
    }
    notifyListeners();
  }

  void changeDirection(Direction newDirection) {
    if ((_currentDirection == Direction.right && newDirection == Direction.left) ||
        (_currentDirection == Direction.left && newDirection == Direction.right) ||
        (_currentDirection == Direction.up && newDirection == Direction.down) ||
        (_currentDirection == Direction.down && newDirection == Direction.up)) {
      return; // prevent 180-degree turns
    }
    _currentDirection = newDirection;
    // No need to call notifyListeners for direction change alone
  }

  void addCoins(int amount) {
    if (amount <= 0) return;
    
    _coins += amount;
    StorageService.instance.addCoins(amount);
    debugPrint('Added $amount coins. Total: $_coins'); // For debugging
    notifyListeners();
  }

  bool spendCoins(int amount) {
    if (_coins >= amount) {
      _coins -= amount;
      StorageService.instance.spendCoins(amount);
      notifyListeners();
      return true;
    }
    return false;
  }

  void saveStats() {
    // Save high score if needed
    if (_score > _highScore) {
      _highScore = _score;
      StorageService.instance.setHighScore(_score);
      debugPrint('New high score: $_highScore');
    }
    
    // Every 2 score = 1 coin (earned during gameplay)
    final earnedCoins = _score ~/ 2;
    if (earnedCoins > 0) {
      addCoins(earnedCoins);
      debugPrint('Earned $earnedCoins coins from score $_score');
    }
    
    notifyListeners();
  }

  bool get isNewHighScore => _score > _highScore;

  void _generateFood() {
    // Pick a random food type (weighted: normal is more common)
    final roll = _random.nextInt(10);
    if (roll < 6) {
      _foodType = FoodType.normal;
    } else if (roll < 8) {
      _foodType = FoodType.bonus;
    } else if (roll < 9) {
      _foodType = FoodType.powerUp;
    } else {
      _foodType = FoodType.golden;
    }

    final emptyCells = <Point<int>>[];
    for (int x = 1; x <= gridSize; x++) {
      for (int y = 1; y <= gridSize; y++) {
        final point = Point<int>(x, y);
        if (!_snake.contains(point)) {
          emptyCells.add(point);
        }
      }
    }

    if (emptyCells.isEmpty) {
      // Game win condition - snake filled the board
      _gameOver();
      return;
    } else {
      _food = emptyCells[_random.nextInt(emptyCells.length)];
    }

    notifyListeners();
  }

  void reset() {
    _gameTimer?.cancel();
    _gameState = GameState.idle;
    _score = 0;
    _snake = [Point(5, 5), Point(4, 5), Point(3, 5)];
    _currentDirection = Direction.right;
    _foodType = FoodType.normal;
    _generateFood();
    notifyListeners();
  }

  @override
  void dispose() {
    _gameTimer?.cancel();
    super.dispose();
  }
}