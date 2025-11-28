import { useState, useEffect } from 'react';

const API_URL = import.meta.env.VITE_API_URL || 'http://localhost:8000';

export function useCryptoPrice(symbols = [], window = '1 minute', limit = 100) {
  const [data, setData] = useState({});
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  useEffect(() => {
    if (!symbols.length) return;

    let isActive = true;
    const fetchData = async () => {
      try {
        const requests = symbols.map(symbol =>
          fetch(`${API_URL}/ohlcv?symbol=${symbol}&window=${encodeURIComponent(window)}&limit=${limit}`)
            .then(r => r.json())
            .then(d => ({ symbol, data: d.items || [] }))
        );

        const results = await Promise.all(requests);
        if (isActive) {
          const newData = {};
          results.forEach(({ symbol, data }) => {
            newData[symbol] = data;
          });
          setData(newData);
          setLoading(false);
          setError(null);
        }
      } catch (err) {
        if (isActive) {
          setError(err.message);
          setLoading(false);
        }
      }
    };

    fetchData();
    const interval = setInterval(fetchData, 5000); // Update every 5s

    return () => {
      isActive = false;
      clearInterval(interval);
    };
  }, [symbols.join(','), window, limit]);

  return { data, loading, error };
}

export function useIndicators(symbol, window = '1 minute', limit = 100) {
  const [indicators, setIndicators] = useState([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    if (!symbol) return;

    let isActive = true;
    const fetchData = async () => {
      try {
        const res = await fetch(`${API_URL}/indicators?symbol=${symbol}&window=${encodeURIComponent(window)}&limit=${limit}`);
        const json = await res.json();
        if (isActive) {
          setIndicators(json.items || []);
          setLoading(false);
        }
      } catch (err) {
        if (isActive) {
          setIndicators([]);
          setLoading(false);
        }
      }
    };

    fetchData();
    const interval = setInterval(fetchData, 5000);

    return () => {
      isActive = false;
      clearInterval(interval);
    };
  }, [symbol, window, limit]);

  return { indicators, loading };
}

export function useMarketStats() {
  const [stats, setStats] = useState([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    let isActive = true;

    const fetchStats = async () => {
      try {
        const symbolsRes = await fetch(`${API_URL}/symbols`);
        const symbols = await symbolsRes.json();

        const requests = symbols.map(symbol =>
          fetch(`${API_URL}/ohlcv?symbol=${symbol}&window=1 minute&limit=2`)
            .then(r => r.json())
            .then(d => {
              const items = d.items || [];
              if (items.length >= 2) {
                const current = items[items.length - 1];
                const previous = items[items.length - 2];
                const change = ((current.close - previous.close) / previous.close) * 100;
                return {
                  symbol,
                  price: current.close,
                  change,
                  high: current.high,
                  low: current.low,
                  volume: current.ticks || 0,
                };
              }
              return null;
            })
            .catch(() => null)
        );

        const results = await Promise.all(requests);
        if (isActive) {
          setStats(results.filter(Boolean));
          setLoading(false);
        }
      } catch (err) {
        if (isActive) {
          setStats([]);
          setLoading(false);
        }
      }
    };

    fetchStats();
    const interval = setInterval(fetchStats, 3000); // Update every 3s

    return () => {
      isActive = false;
      clearInterval(interval);
    };
  }, []);

  return { stats, loading };
}
