import { SunshineData, ProcessedData } from '../types';

export const processApiData = (apiData: SunshineData[]): ProcessedData[] => {
  return apiData.map((item) => {
    const date = new Date(item.timestamp);
    const hours = item.duration / 3600000; // Convert milliseconds to hours
    const percentage = (hours / 14) * 100; // Assuming 14 hours max daylight
    
    return {
      date: date.toLocaleDateString(),
      hours: parseFloat(hours.toFixed(2)),
      percentage: parseFloat(percentage.toFixed(1)),
      month: date.toLocaleDateString('en', { month: 'short' }),
      day: date.getDate()
    };
  });
};

export const calculateStats = (data: ProcessedData[]) => {
  if (data.length === 0) {
    return {
      averageHours: '0',
      totalHours: '0',
      maxHours: '0',
      dataPoints: 0
    };
  }

  const averageHours = (data.reduce((sum, item) => sum + item.hours, 0) / data.length).toFixed(1);
  const totalHours = data.reduce((sum, item) => sum + item.hours, 0).toFixed(1);
  const maxHours = Math.max(...data.map(item => item.hours)).toFixed(1);

  return {
    averageHours,
    totalHours,
    maxHours,
    dataPoints: data.length
  };
};