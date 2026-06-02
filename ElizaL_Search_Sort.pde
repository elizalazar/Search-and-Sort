int SIZE = 1000;
String [] sortName={" ", "Insert", "Select", "Bubble", "Quick", "Merge"};
String [] arrayName={"Random", "Unique", "Few Value", "Reverse", "Unique X"};

void setup()
{
  int [] num = new int [SIZE];
  int[][] cycles = new int [5][5];
  int amount = 1000;
  for (int i=0; i<amount; i++)
  {
    for (int j=0; j<5; j++)
    {
      randomArray(num);
      sorting(num, 0, j, cycles);
      uniqueArray(num, 2);
      sorting(num, 1, j, cycles);
      fewValueArray(num, SIZE/5);
      sorting(num, 2, j, cycles);
      reverseArray(num);
      sorting(num, 3, j, cycles);
      uniqueArray(num, 0.2);
      sorting(num, 4, j, cycles);
    }
  }
  for (int j=0; j<6; j++)
    print(sortName[j]+"\t\t");
  println();
  for (int i=0; i<5; i++) //row
  {
    print(arrayName[i]+"\t\t");
    for (int j=0; j<5; j++) //col
      print(cycles[i][j]+"\t\t");
    println();
  }
}

void sorting(int [] num, int row, int col, int[][] cyc)
{
  int [] num2 = new int [num.length];
  arrayCopy(num, num2);
  if (col==0)
  {
    int now = millis();
    insertionSort(num2);
    cyc[row][col]+=(millis()-now);
    if (!isSorted(num2))
      println("error");
  }
  if (col==1)
  {
    int now = millis();
    selectionSort(num2);
    cyc[row][col]+=(millis()-now);
    if (!isSorted(num2))
      println("error");
  }
  if (col==2)
  {
    int now = millis();
    bubbleSort(num2);
    cyc[row][col]+=(millis()-now);
    if (!isSorted(num2))
      println("error");
  }
  if (col==3)
  {
    int now = millis();
    quickSort(num2);
    cyc[row][col]+=(millis()-now);
    if (!isSorted(num2))
      println("error");
  }
  if (col==4)
  {
    int now = millis();
    mergeSort(num2);
    cyc[row][col]+=(millis()-now);
    if (!isSorted(num2))
      println("error");
  }
}
