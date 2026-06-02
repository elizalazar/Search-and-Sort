int search(int [] arr, int item)
{
  for (int i=0; i<arr.length; i++)
    if (arr[i]==item)
      return i;
  return -1;
}
int binarySearch(int [] arr, int item)
{
  return binarySearch(arr, item, 0, arr.length-1);
}
int binarySearch(int [] arr, int item, int low, int high)
{
  if (low>high)
    return -1;
  int pivot = (low+high)/2;
  if (arr[pivot]==item)
    return pivot;
  if (item>arr[pivot])
    return binarySearch(arr, item, pivot+1, high);
  return binarySearch(arr, item, low, pivot-1);
}
