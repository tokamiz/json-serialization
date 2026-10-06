# JSON Serialization

## JSON-Syntax verstehen und korrigieren

Du arbeitest an einer Musik-App und hast JSON-Daten von einem Server erhalten, aber einige davon enthalten Syntaxfehler. **Analysiere die JSON-Strings** und erkenne, welche gültig sind und welche Fehler enthalten.

**Betrachte diese JSON-Strings sorgfältig:**

```dart
// JSON String A
String jsonA = '''
{
  "songTitle": "Bohemian Rhapsody",
  "artist": "Queen",
  "duration": 355,
  "isPopular": true
}
''';

// JSON String B  
// Ein ungültiges JSON
String jsonB = '''
{
  songTitle: "Hotel California",  // songTitle soll in Anführungszeichen sein.
  'artist': "Eagles", // artist soll in den doppelten Anführungszeichen sein.
  "duration": 391,
  "isPopular": true, // kein Komma ist am Ende des JSONs nötig.
}
''';

// JSON String C
String jsonC = '''
{
  "songTitle": "Imagine",
  "artist": "John Lennon", 
  "duration": 183,
  "isPopular": true,
  "genres": ["Rock", "Pop"]
}
''';
```


- **Identifiziere alle Syntaxfehler** in den JSON-Strings A, B und C.
Erkläre für jeden Fehler, warum er ungültig ist.

Das 'jsonB' ist ein ungültiges JSON.
Alle Schlüssel sollen in den doppelten Anführungszeichen dargestellt werden. Deswegen songTitle und 'artist' liefern Fehler.
Kein Komma ist am Ende des JSONs nötig.


- **Korrigiere den fehlerhaften JSON-String B**, sodass er gültiges JSON wird.
Schreibe den vollständig korrigierten String auf.

```dart
{
  "songTitle": "Hotel California",  
  "artist": "Eagles",
  "duration": 391,
  "isPopular": true
}
```


## Grundlegende JSON-Operationen implementieren

Du entwickelst eine **Aufgaben-App** und musst mit verschiedenen JSON-Datentypen arbeiten. **Implementiere die folgenden JSON-Operationen** mit `jsonEncode()` und `jsonDecode()`.


- **Erstelle eine Map** für eine Aufgabe mit folgenden Eigenschaften:
- `taskTitle`: "Einkaufen gehen" (String)
- `priority`: 3 (int) 
- `isCompleted`: false (bool)
- `dueDate`: null
- `tags`: ["Haushalt", "Wichtig"] (List<String>)

**Konvertiere diese Map zu JSON** mit `jsonEncode()` und gib das Ergebnis aus.


- **Gegeben ist dieser JSON-String** von einem Server:
```dart
String serverResponse = '{"taskTitle":"Projekt abschließen","priority":1,"isCompleted":true,"dueDate":"2024-12-31","tags":["Arbeit","Deadline"]}';
```

**Konvertiere ihn zurück zu einer Map** mit `jsonDecode()` und greife auf jeden einzelnen Wert zu. Gib alle Werte einzeln formatiert aus (z.B. "Aufgabe: Projekt abschließen").
### die Lösung ist in der Datei 'tasks.dart' dargestellt

## Playlist-Manager mit JSON-Serialization

Du entwickelst einen **Playlist-Manager** für eine Musik-App. **Erstelle eine vollständige `Song`-Klasse** mit JSON-Serialization-Unterstützung.

**Die Song-Klasse soll folgende Eigenschaften haben:**
- `title` (String): Titel des Songs
- `artist` (String): Künstler
- `album` (String): Album-Name  
- `duration` (int): Länge in Sekunden
- `genre` (String): Musikrichtung
- `isLiked` (bool): Ob der Song geliked wurde
- `playCount` (int): Anzahl der Wiedergaben


- **Implementiere die `Song`-Klasse** mit:
- Einem Konstruktor mit allen required Parametern
- Einer `toJson()` Methode, die eine `Map<String, dynamic>` zurückgibt
- Einer `factory Song.fromJson()` Methode für die Deserialisierung
- Einer `toString()` Methode für schöne Ausgabe (Format: "Titel von Künstler (Genre)")


- **Erstelle 3 Song-Objekte** mit realistischen Daten deiner Lieblingssongs.
**Konvertiere jeden Song zu JSON** und gib die JSON-Strings aus.


- **Simuliere das Empfangen von Song-Daten vom Server:**
Erstelle einen JSON-String für einen Song und konvertiere ihn zurück zu einem `Song`-Objekt.
Beweise, dass die Konvertierung funktioniert, indem du das rekonstruierte Objekt ausgibst.
### die Lösung ist in der Datei 'music.dart' dargestellt

## E-Commerce Warenkorb mit komplexer JSON-Struktur

Du arbeitest an einem **Online-Shop** und musst einen Warenkorb mit JSON serialisieren. **Erstelle ein komplexes System** mit verschachtelten Objekten und Listen.


- **Implementiere eine `Product`-Klasse** mit folgenden Eigenschaften:
- `id` (int): Produkt-ID
- `name` (String): Produktname
- `price` (double): Preis in Euro
- `category` (String): Produktkategorie
- `inStock` (bool): Verfügbarkeit

**Implementiere toJson() und fromJson() Methoden** für die Product-Klasse.


- **Implementiere eine `CartItem`-Klasse** mit:
- `product` (Product): Das Produkt-Objekt  
- `quantity` (int): Anzahl im Warenkorb

**Implementiere toJson() und fromJson() Methoden**. 
**Beachte:** Die `toJson()` Methode muss `product.toJson()` aufrufen für das verschachtelte Objekt.


- **Erstelle eine `ShoppingCart`-Klasse** mit:
- `items` (List<CartItem>): Liste der Warenkorb-Artikel
- `customerName` (String): Name des Kunden  
- `totalValue` (double): Gesamtwert (berechnet aus allen Items)

**Implementiere toJson() und fromJson() Methoden** für die komplette Warenkorb-Serialization.


- **Teste das komplette System:**
- Erstelle 2-3 verschiedene Produkte
- Füge sie als CartItems zu einem Warenkorb hinzu
- Serialisiere den gesamten Warenkorb zu JSON
- Deserialisiere ihn wieder zurück zu einem ShoppingCart-Objekt
- Gib sowohl das JSON als auch den rekonstruierten Warenkorb aus
### die Lösung ist in der Datei 'commerce.dart' dargestellt

## Fehlerbehandlung und robuste JSON-Verarbeitung

Du arbeitest mit **unzuverlässigen API-Daten** und musst robuste JSON-Verarbeitung implementieren. **Erstelle ein System**, das mit fehlenden oder fehlerhaften Daten umgehen kann.


- **Erstelle eine `User`-Klasse** mit folgenden Eigenschaften:
- `id` (int): Benutzer-ID
- `name` (String): Name (required)
- `email` (String?): E-Mail (optional, kann null sein)
- `age` (int?): Alter (optional, kann null sein)
- `isActive` (bool): Aktiv-Status (Standard: true)

**Implementiere fromJson() mit Fehlerbehandlung:**
- Verwende null-safe Casts (`as String?`)
- Setze Standardwerte für fehlende optionale Felder
- Verwende `(json['rating'] as num).toDouble()` für flexible Zahlen-Konvertierung


- **Teste deine Implementierung** mit diesem problematischen JSON:
```dart
String problematicJson = '''
{
  "id": 1,
  "name": "Max Mustermann", 
  "email": null,
  "isActive": true
}
''';
```

**Erstelle ein User-Objekt** aus diesem JSON und beweise, dass deine Fehlerbehandlung funktioniert.


- **Implementiere eine Funktion `parseUserList()`**, die eine JSON-Liste von Benutzern verarbeitet:
- Parameter: `String jsonString` (enthält ein JSON-Array)
- Rückgabe: `List<User>`
- **Verwende try-catch** um Parsing-Fehler abzufangen
- Bei Fehlern: Gib eine leere Liste zurück und print eine Fehlermeldung

**Teste die Funktion** mit einem JSON-Array von 2-3 Benutzern.
### die Lösung ist in der Datei 'user.dart' dargestellt

## Abgabe

Pushe deine Lösung in dieses Repository und warte auf Feedback im Feedback PR.
