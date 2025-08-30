import { SunshineData } from '../types';

const API_BASE_URL = 'http://127.0.0.1:8000';

export const sunshineApi = {
  // Fetch sunshine data from your API
  fetchSunshineData: async (): Promise<SunshineData> => {
    try {
      const response = await fetch(`${API_BASE_URL}/sunshine/`, {
        method: 'GET',
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      });

      if (!response.ok) {
        throw new Error(`HTTP error! status: ${response.status}`);
      }

      const data = await response.json();
      return data;
    } catch (error) {
      console.error('Error fetching sunshine data:', error);
      throw error;
    }
  },

  // Generate mock data for development
  generateMockData: (days: number = 7): SunshineData[] => {
    const mockData: SunshineData[] = [];
    const now = new Date();
    
    for (let i = 0; i < days; i++) {
      const date = new Date(now);
      date.setDate(date.getDate() - i);
      
      // Simulate varying sunshine hours (0-14 hours, seasonal variation)
      const baseHours = Math.sin((date.getMonth() + 1) * Math.PI / 6) * 4 + 8;
      const randomVariation = (Math.random() - 0.5) * 4;
      const hours = Math.max(0, Math.min(14, baseHours + randomVariation));
      
      mockData.push({
        timestamp: date.toISOString(),
        duration: hours * 3600000, // Convert to milliseconds
        source: "Weather Station API"
      });
    }
    
    return mockData.reverse();
  }
};