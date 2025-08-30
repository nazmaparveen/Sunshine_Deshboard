import { useState, useEffect } from 'react';
import { SunshineData, ProcessedData } from '../types';
import { sunshineApi } from '../services/api';

export const useSunshineData = (selectedPeriod: string) => {
  const [data, setData] = useState<SunshineData[]>([]);
  const [processedData, setProcessedData] = useState<ProcessedData[]>([]);
  const [loading, setLoading] = useState<boolean>(false);
  const [error, setError] = useState<string>('');

  const fetchData = async () => {
    setLoading(true);
    setError('');
    
    try {
      // For development, use mock data
      // Replace with actual API call: const response = await sunshineApi.fetchSunshineData();
      const days = selectedPeriod === '7d' ? 7 : selectedPeriod === '30d' ? 30 : 90;
      const mockData = sunshineApi.generateMockData(days);
      setData(mockData);
    } catch (err) {
      setError('Failed to fetch sunshine data');
      console.error('API Error:', err);
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    const processed = data.map((item) => {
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
    setProcessedData(processed);
  }, [data]);

  useEffect(() => {
    fetchData();
  }, [selectedPeriod]);

  return {
    data,
    processedData,
    loading,
    error,
    refetch: fetchData
  };
};