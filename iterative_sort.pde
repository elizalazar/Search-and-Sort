void selectionSort(int [] arr)
{
  for (int i=0; i<arr.length-1; i++)
  {
    int low = i;
    for (int j=i+1; j<arr.length; j++)
    {
      if (arr[low]>arr[j])
        low=j;
    }
    if (low!=i)
      swap(arr, low, i);
  }
}

void bubbleSort(int [] arr)
{
  int swaps = 1;
  while (swaps>0)
  {
    swaps=0;
    for (int i=0; i<arr.length-1; i++)
    {
      if (arr[i]>arr[i+1])
      {
        swap(arr, i, i+1);
        swaps++;
      }
    }
  }
}
/*
start with sorted array - size 1
 then take next item merge into sorted array
 each time sorted array gets one bigger
 */
void insertionSort(int [] arr)
{
  for (int i=1; i<arr.length; i++) //items to be inserted
  {
    for (int j=0; j<i; j++) //sorted array
    {
      if (arr[i]<arr[j])
      {
        shuffleUp(arr, i, j);
        break;
      }
    }
  }
}
/*
shuffle or slide up - "from" is the location moving "to" destination
 */
void shuffleUp(int [] arr, int from, int to)
{
  int temp = arr[from];
  for (int i=from; i>to; i--)
  {
    arr[i]=arr[i-1];
  }
  arr[to]=temp;
}
/*
shuffle or slide down - "from" is the location moving "to" destination
 */
void shuffleDown(int [] arr, int from, int to)
{
  int temp = arr[from];
  for (int i=from; i<to; i++)
  {
    arr[i]=arr[i+1];
  }
  arr[to]=temp;
}
