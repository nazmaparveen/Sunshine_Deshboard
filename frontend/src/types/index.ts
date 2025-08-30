export interface SunshineData {
  timestamp: string;
  duration: number;
  source: string;
}

export interface ProcessedData {
  date: string;
  hours: number;
  percentage: number;
  month: string;
  day: number;
}

export interface ApiResponse {
  timestamp: string;
  duration: number;
  source: string;
}

export interface ChartProps {
  data: ProcessedData[];
  loading: boolean;
}

export interface StatsCardProps {
  title: string;
  value: string;
  icon: React.ReactNode;
  color: string;
}