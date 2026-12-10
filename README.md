
This is a Godot project.
Designed for Advent Of Code puzzles.

Project is created in Godot version 4.7.
I used gd script so it should work on all editions.
If not, I will make a c# edition as well.

File structure:

First folders ends on 4 digits. The year folders.

Second folders ends in max 3 digits. The day folders.

Tscn files are saved Node3D scenes.
The last letter in filename is the puzzle step.

Txt files can be used for input data.
If you put 'test' in the name, it is expected to have a paired file with the same filename + '-result'

Add puzzle:

Either - 
- Create a Node3D and save it in your day folder.
Add a script to it and change extends from Node3D to Puzzle
- Create new scene from Shared/puzzle.tscn

your code start in the '''func _run() -> String:''' and return the result as string.
Your data set will be in Array[String] inputdata
