/*
  fill array with random numbers 4*len
 */
void randomArray(int [] arr)
{
  for (int i=0; i<arr.length; i++)
  {
    arr[i]=(int)random(arr.length*4);
  }
}
/*
  fill with sequential numbers and shuffle
 */
void uniqueArray(int [] arr, double shuffle)
{
  for (int i=0; i<arr.length; i++)
  {
    arr[i]=i+3;
  }
  shuffleArray(arr, shuffle);
}
/*
  fill with chunk number values - randomized
 if chunks = 4, that means only 4 values in the array
 */
void fewValueArray(int [] arr, int chunks)
{
  for (int i=0; i<arr.length; i++)
  {
    arr[i]=((int)random(chunks))*7;
  }
}
/*
  highest values first
 */
void reverseArray(int [] arr)
{
  for (int i=0, j=arr.length; i<arr.length; i++, j--)
  {
    arr[i]=j;
  }
}
/*
  usual shuffle array - pick 2 random locations and swap them
 factor*len ex:(0.2*100)=20 ex:(2*100)=200
 */
void shuffleArray(int [] arr, double factor)
{
  for (int i=0; i<(factor*arr.length); i++)
  {
    swap(arr, (int)random(arr.length), (int)random(arr.length));
  }
}
/*
swapping the value "from" location "to" new location
 */
void swap(int [] arr, int from, int to)
{
  int temp = arr[from];
  arr[from]=arr[to];
  arr[to]=temp;
}
/*
  print to console - probably 10 numbers per line with spaces
 */
void showArray(int [] arr)
{
  for (int i=0; i<arr.length; i++)
  {
    if (i%15==0)
      println();
    print(arr[i]+" ");
  }
}
/*
  for each element the higher index is a higher/equal value
 */
boolean isSorted(int arr[])
{
  for (int i=0; i<arr.length-1; i++)
    if (arr[i]>arr[i+1])
      return false;
  return true;
}
