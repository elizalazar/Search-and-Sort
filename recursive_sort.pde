void quickSort(int[] arr)
{
  quickSort(arr, 0, arr.length-1);
}
/*
pick a pivot
 - everything higher goes to right side of pivot
 - everything lower goes to left side of pivot
 */
void quickSort(int[] arr, int low, int high)
{
  if (low>=high)
    return;
  int pivot = (low+high)/2;
  for (int i=low; i<pivot; i++)//bottom of pivot - shuffle down
  {
    if (arr[i]>arr[pivot])
    {
      shuffleDown(arr, i, pivot);
      i--;
      pivot--;
    }
  }
  for (int i=(low+high)/2+1; i<=high; i++) //top of pivot - shuffle up
  {
    if (arr[i]<arr[pivot])
    {
      shuffleUp(arr, i, pivot);
      pivot++;
    }
  }

  quickSort(arr, low, pivot-1);
  quickSort(arr, pivot+1, high);
}

void mergeSort(int[] arr)
{
  mergeSort(arr, 0, arr.length-1);
}

void mergeSort(int[] arr, int low, int high)
{
  //low to pivot  merge  (pivot+1 to high)
  if (low>=high)
    return;
  int pivot = (low+high)/2;
  mergeSort(arr, low, pivot);
  mergeSort(arr, pivot+1, high);
  int count=low;
  for (int i=pivot+1; i<=high; i++)
  {
    for (int j=count; j<i; j++)
    {
      if (arr[i]<arr[j])
      {
        count=j+1;
        shuffleUp(arr, i, j);
        break;
      }
    }
  }
}
