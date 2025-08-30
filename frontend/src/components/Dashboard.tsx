import React, { useState, useEffect } from 'react';
import { LineChart, Line, XAxis, YAxis, CartesianGrid, Tooltip, Legend, ResponsiveContainer, BarChart, Bar, PieChart, Pie, Cell, AreaChart, Area } from 'recharts';
import { Sun, Calendar, Clock, TrendingUp, Download, RefreshCw } from 'lucide-react';
import { exportToCSV } from '../utils/exportToCSV';

interface SunshineData {
  timestamp: string;
  duration: number;
  source: string;
}

interface ProcessedData {
  date: string;
  hours: number;
  percentage: number;
  month: string;
  day: number;
}

const Dashboard: React.FC = () => {
  const [data, setData] = useState<SunshineData[]>([]);
  const [processedData, setProcessedData] = useState<ProcessedData[]>([]);
  const [loading, setLoading] = useState<boolean>(false);
  const [selectedPeriod, setSelectedPeriod] = useState<string>('7d');
  const [error, setError] = useState<string>('');

  // Mock API call to simulate the sunshine API
  const fetchSunshineData = async () => {
    setLoading(true);
    setError('');
    try {
      // Simulate API delay
      await new Promise(resolve => setTimeout(resolve, 1000));
      
      // Generate mock data based on the API response format shown
      const mockData: SunshineData[] = [];
      const now = new Date();
      
      for (let i = 0; i < (selectedPeriod === '7d' ? 7 : selectedPeriod === '30d' ? 30 : 90); i++) {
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
      
      setData(mockData.reverse());
    } catch (err) {
      setError('Failed to fetch sunshine data');
    } finally {
      setLoading(false);
    }
  };

  // Process data for visualization
  useEffect(() => {
    const processed = data.map((item, index) => {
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
  const fetchSunshineData = async () => {
    // your code here...
  };
  fetchSunshineData();
}, [selectedPeriod]);

  const averageHours = processedData.length > 0 
    ? (processedData.reduce((sum, item) => sum + item.hours, 0) / processedData.length).toFixed(1)
    : '0';

  const totalHours = processedData.reduce((sum, item) => sum + item.hours, 0).toFixed(1);
  
  const maxHours = processedData.length > 0 
    ? Math.max(...processedData.map(item => item.hours)).toFixed(1)
    : '0';

  // Colors for charts
  const colors = ['#FFD700', '#FFA500', '#FF6B35', '#4ECDC4', '#45B7D1', '#96CEB4', '#FFEAA7'];
  
  // Data for pie chart (weekly breakdown)
  const weeklyData = processedData.slice(-7).map((item, index) => ({
    name: new Date(item.date).toLocaleDateString('en', { weekday: 'short' }),
    value: item.hours,
    fill: colors[index % colors.length]
  }));

  return (
    <div className="min-h-screen bg-gradient-to-br from-blue-50 to-orange-50 p-6">
      <div className="max-w-7xl mx-auto">
        {/* Header */}
        <div className="bg-white rounded-xl shadow-lg p-6 mb-6">
          <div className="flex items-center justify-between">
            <div className="flex items-center space-x-3">
              <div className="bg-gradient-to-r from-yellow-400 to-orange-500 p-3 rounded-full">
                <Sun className="h-8 w-8 text-white" />
              </div>
              <div>
                <h1 className="text-3xl font-bold text-gray-800">Sunshine Duration Dashboard</h1>
                <p className="text-gray-600">Real-time sunshine data visualization and analytics</p>
              </div>
            </div>
            <div className="flex items-center space-x-4">
              <label htmlFor="period" className="sr-only">
  Select period
</label>
<select
  id="period"
  value={selectedPeriod}
  onChange={(e) => setSelectedPeriod(e.target.value)}
  className="border border-gray-300 rounded-lg px-4 py-2 focus:ring-2 focus:ring-yellow-400 focus:border-transparent"
>
  <option value="7d">Last 7 Days</option>
  <option value="30d">Last 30 Days</option>
  <option value="90d">Last 90 Days</option>
</select>

              <button 
                onClick={fetchSunshineData}
                disabled={loading}
                className="bg-gradient-to-r from-yellow-400 to-orange-500 text-white px-4 py-2 rounded-lg hover:shadow-lg transition-all duration-200 flex items-center space-x-2 disabled:opacity-50"
              >
                <RefreshCw className={`h-4 w-4 ${loading ? 'animate-spin' : ''}`} />
                <span>Refresh</span>
              </button>
            </div>
          </div>
        </div>

        {error && (
          <div className="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded-lg mb-6">
            {error}
          </div>
        )}

        {/* Stats Cards */}
        <div className="grid grid-cols-1 md:grid-cols-4 gap-6 mb-6">
          <div className="bg-white rounded-xl shadow-lg p-6">
            <div className="flex items-center justify-between">
              <div>
                <p className="text-gray-600 text-sm font-medium">Average Hours</p>
                <p className="text-3xl font-bold text-yellow-600">{averageHours}</p>
              </div>
              <div className="bg-yellow-100 p-3 rounded-full">
                <Sun className="h-6 w-6 text-yellow-600" />
              </div>
            </div>
          </div>
          
          <div className="bg-white rounded-xl shadow-lg p-6">
            <div className="flex items-center justify-between">
              <div>
                <p className="text-gray-600 text-sm font-medium">Total Hours</p>
                <p className="text-3xl font-bold text-orange-600">{totalHours}</p>
              </div>
              <div className="bg-orange-100 p-3 rounded-full">
                <Clock className="h-6 w-6 text-orange-600" />
              </div>
            </div>
          </div>
          
          <div className="bg-white rounded-xl shadow-lg p-6">
            <div className="flex items-center justify-between">
              <div>
                <p className="text-gray-600 text-sm font-medium">Peak Hours</p>
                <p className="text-3xl font-bold text-red-600">{maxHours}</p>
              </div>
              <div className="bg-red-100 p-3 rounded-full">
                <TrendingUp className="h-6 w-6 text-red-600" />
              </div>
            </div>
          </div>
          
          <div className="bg-white rounded-xl shadow-lg p-6">
            <div className="flex items-center justify-between">
              <div>
                <p className="text-gray-600 text-sm font-medium">Data Points</p>
                <p className="text-3xl font-bold text-blue-600">{processedData.length}</p>
              </div>
              <div className="bg-blue-100 p-3 rounded-full">
                <Calendar className="h-6 w-6 text-blue-600" />
              </div>
            </div>
          </div>
        </div>

        {/* Charts Grid */}
        <div className="grid grid-cols-1 lg:grid-cols-2 gap-6">
          {/* Line Chart */}
          <div className="bg-white rounded-xl shadow-lg p-6">
            <h3 className="text-xl font-semibold text-gray-800 mb-4">Sunshine Hours Trend</h3>
            {loading ? (
              <div className="h-64 flex items-center justify-center">
                <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-yellow-500"></div>
              </div>
            ) : (
              <ResponsiveContainer width="100%" height={300}>
                <LineChart data={processedData}>
                  <CartesianGrid strokeDasharray="3 3" stroke="#f0f0f0" />
                  <XAxis 
                    dataKey="date" 
                    tick={{ fontSize: 12 }}
                    angle={-45}
                    textAnchor="end"
                    height={60}
                  />
                  <YAxis tick={{ fontSize: 12 }} />
                  <Tooltip 
                    contentStyle={{
                      backgroundColor: '#fff',
                      border: '1px solid #e0e0e0',
                      borderRadius: '8px',
                      boxShadow: '0 4px 6px -1px rgba(0, 0, 0, 0.1)'
                    }}
                  />
                  <Legend />
                  <Line 
                    type="monotone" 
                    dataKey="hours" 
                    stroke="#FFD700" 
                    strokeWidth={3}
                    dot={{ fill: '#FFD700', strokeWidth: 2, r: 4 }}
                    activeDot={{ r: 6, stroke: '#FFD700', strokeWidth: 2 }}
                    name="Sunshine Hours"
                  />
                </LineChart>
              </ResponsiveContainer>
            )}
          </div>

          {/* Area Chart */}
          <div className="bg-white rounded-xl shadow-lg p-6">
            <h3 className="text-xl font-semibold text-gray-800 mb-4">Sunshine Percentage Coverage</h3>
            {loading ? (
              <div className="h-64 flex items-center justify-center">
                <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-orange-500"></div>
              </div>
            ) : (
              <ResponsiveContainer width="100%" height={300}>
                <AreaChart data={processedData}>
                  <CartesianGrid strokeDasharray="3 3" stroke="#f0f0f0" />
                  <XAxis 
                    dataKey="date" 
                    tick={{ fontSize: 12 }}
                    angle={-45}
                    textAnchor="end"
                    height={60}
                  />
                  <YAxis tick={{ fontSize: 12 }} />
                  <Tooltip 
                    contentStyle={{
                      backgroundColor: '#fff',
                      border: '1px solid #e0e0e0',
                      borderRadius: '8px',
                      boxShadow: '0 4px 6px -1px rgba(0, 0, 0, 0.1)'
                    }}
                  />
                  <Legend />
                  <Area
                    type="monotone"
                    dataKey="percentage"
                    stroke="#FF6B35"
                    fill="url(#colorGradient)"
                    strokeWidth={2}
                    name="Coverage %"
                  />
                  <defs>
                    <linearGradient id="colorGradient" x1="0" y1="0" x2="0" y2="1">
                      <stop offset="5%" stopColor="#FF6B35" stopOpacity={0.8}/>
                      <stop offset="95%" stopColor="#FF6B35" stopOpacity={0.2}/>
                    </linearGradient>
                  </defs>
                </AreaChart>
              </ResponsiveContainer>
            )}
          </div>

          {/* Bar Chart */}
          <div className="bg-white rounded-xl shadow-lg p-6">
            <h3 className="text-xl font-semibold text-gray-800 mb-4">Daily Sunshine Distribution</h3>
            {loading ? (
              <div className="h-64 flex items-center justify-center">
                <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-blue-500"></div>
              </div>
            ) : (
              <ResponsiveContainer width="100%" height={300}>
                <BarChart data={processedData.slice(-14)}>
                  <CartesianGrid strokeDasharray="3 3" stroke="#f0f0f0" />
                  <XAxis 
                    dataKey="day" 
                    tick={{ fontSize: 12 }}
                  />
                  <YAxis tick={{ fontSize: 12 }} />
                  <Tooltip 
                    contentStyle={{
                      backgroundColor: '#fff',
                      border: '1px solid #e0e0e0',
                      borderRadius: '8px',
                      boxShadow: '0 4px 6px -1px rgba(0, 0, 0, 0.1)'
                    }}
                  />
                  <Legend />
                  <Bar 
                    dataKey="hours" 
                    fill="url(#barGradient)"
                    name="Hours"
                    radius={[4, 4, 0, 0]}
                  />
                  <defs>
                    <linearGradient id="barGradient" x1="0" y1="0" x2="0" y2="1">
                      <stop offset="5%" stopColor="#4ECDC4" stopOpacity={0.8}/>
                      <stop offset="95%" stopColor="#45B7D1" stopOpacity={0.8}/>
                    </linearGradient>
                  </defs>
                </BarChart>
              </ResponsiveContainer>
            )}
          </div>

          {/* Pie Chart */}
          <div className="bg-white rounded-xl shadow-lg p-6">
            <h3 className="text-xl font-semibold text-gray-800 mb-4">Weekly Distribution</h3>
            {loading ? (
              <div className="h-64 flex items-center justify-center">
                <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-green-500"></div>
              </div>
            ) : (
              <ResponsiveContainer width="100%" height={300}>
                <PieChart>
                  <Pie
                    data={weeklyData}
                    cx="50%"
                    cy="50%"
                    innerRadius={60}
                    outerRadius={100}
                    paddingAngle={5}
                    dataKey="value"
                    label={({ name, value }) => `${name}: ${value}h`}
                  >
                    {weeklyData.map((entry, index) => (
                      <Cell key={`cell-${index}`} fill={entry.fill} />
                    ))}
                  </Pie>
                  <Tooltip 
                    contentStyle={{
                      backgroundColor: '#fff',
                      border: '1px solid #e0e0e0',
                      borderRadius: '8px',
                      boxShadow: '0 4px 6px -1px rgba(0, 0, 0, 0.1)'
                    }}
                  />
                  <Legend />
                </PieChart>
              </ResponsiveContainer>
            )}
          </div>
        </div>

        {/* API Response Section */}
        <div className="bg-white rounded-xl shadow-lg p-6 mt-6">
          <div className="flex items-center justify-between mb-4">
            <h3 className="text-xl font-semibold text-gray-800">Latest API Response</h3>
          <button
  onClick={() => exportToCSV(data, "sunshine_data")}
  className="flex items-center space-x-2 text-blue-600 hover:text-blue-800 transition-colors"
>
  <Download className="h-4 w-4" />
  <span>Export Data</span>
</button>

          </div>
          
          <div className="bg-gray-900 rounded-lg p-4 overflow-auto">
            <pre className="text-green-400 text-sm">
{`{
  "timestamp": "${new Date().toISOString()}",
  "duration": ${data.length > 0 ? data[data.length - 1].duration : 0},
  "source": "Weather Station API"
}`}
            </pre>
          </div>
          
          <div className="mt-4 grid grid-cols-1 md:grid-cols-3 gap-4 text-sm">
            <div>
              <span className="font-medium text-gray-600">Request URL:</span>
              <div className="bg-gray-100 p-2 rounded mt-1 font-mono">
                http://127.0.0.1:8000/sunshine/
              </div>
            </div>
            <div>
              <span className="font-medium text-gray-600">Status Code:</span>
              <div className="bg-green-100 text-green-800 p-2 rounded mt-1 font-mono">
                200 - Successful Response
              </div>
            </div>
            <div>
              <span className="font-medium text-gray-600">Content Type:</span>
              <div className="bg-blue-100 text-blue-800 p-2 rounded mt-1 font-mono">
                application/json
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
};

export default Dashboard;