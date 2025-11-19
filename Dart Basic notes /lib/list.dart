void main() {
  // List in Dart Language

  // Dart list is similar to an array, which is an ordered collection of objects.

  // The array is the most popular and commonly used collection in any other language
  //
  // The indexing starts at (0)

  // We can also store multiple data types in a single list at a time
  var listNames = [10, 20, 30, 40];
  listNames.add(
    50,
  ); // add is a method to add data to the list at the last index

  print(listNames);
  print("Hello World");

  var names =
      []; // it is a blank list, now we use addAll method to add the whole list that is stored in the listNames variable
  names.addAll(listNames);
  print(names);

  listNames.insert(
    2,
    100,
  ); // insert is a method to insert the value at the specified index position
  print(listNames);

  listNames[2] = 78; // now we can update the index position 2 to change to 78
  print(listNames);

  // We can update multiple values in the list at a time using replaceRange
  listNames.replaceRange(0, 3, [1, 2, 3, 4]);
  // We are updating the list from start index (0) to ending index (3) and replacing with [1,2,3,4]
  print(listNames);

  listNames.removeLast(); // It removes the last element of the list
  print(listNames);

  listNames.remove(40);
  print(listNames); // It removes the value (40) from the list

  listNames.removeAt(1); // It removes the data at index (1) in the list
  print(listNames);

  listNames.removeRange(1, 3);
  print(listNames); // It removes all data in the list from start index 1 to 3

  print(
    "Length:${listNames.length}",
  ); // Shows the length of the list, how many items are stored in the list

  print("Reversed:${listNames.reversed}"); // Reverses the list data

  print("First:${listNames.first}"); // Shows the first data in the list

  print("Last:${listNames.last}"); // Shows the last data in the list

  print(
    "isEmpty:${listNames.isEmpty}",
  ); // Returns boolean value: true if list is empty, otherwise false

  print(
    "isNotEmpty:${listNames.isNotEmpty}",
  ); // Returns boolean value: true if list is not empty, otherwise false

  print(
    "Element at index 2:${listNames.elementAt(2)}",
  ); // It gives the value at index 2

  //
  //
  //
  //                                          Maps

  // In Dart programming, Maps are dictionary-like data types that exist in key-value pairs (known as key-value)

  // There is no restriction on the type of data that goes into a map data type

  // Maps are very flexible and can mutate their size based on the

  var map_name = {'key1': 'Value', 'key2': '2', 'key3': '3.0', 'key4': 'True'};

  print(map_name['key2']);

  //
  //
  // second way of declareation map in daet
  var mapName = Map();

  mapName['Name'] = "Raman";

  print(mapName);

  print(mapName.isNotEmpty);

  print(mapName.isEmpty);

  print(mapName.length);

  print(mapName.keys);

  print(mapName.values);

  print(mapName.containsKey('Name'));

  print(mapName.containsValue(false));

  print(mapName.remove('CanLocate To Office'));

  print(mapName);
}
