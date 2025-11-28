/**
 * Candlestick Pattern Detection Utilities
 * Détecte les patterns classiques de chandelier japonais
 */

/**
 * Calcule le corps et les ombres d'une bougie
 */
function getCandleProperties(candle) {
  const { open, high, low, close } = candle;
  const body = Math.abs(close - open);
  const range = high - low;
  const upperShadow = high - Math.max(open, close);
  const lowerShadow = Math.min(open, close) - low;
  const isBullish = close > open;

  return {
    body,
    range,
    upperShadow,
    lowerShadow,
    isBullish,
    bodyPercent: range > 0 ? (body / range) * 100 : 0
  };
}

/**
 * Hammer Pattern (Marteau)
 * - Petit corps en haut
 * - Longue ombre inférieure (2-3x le corps)
 * - Peu ou pas d'ombre supérieure
 * - Signal haussier en bas de tendance
 */
export function isHammer(candle, prevCandles = []) {
  const props = getCandleProperties(candle);

  // Conditions:
  // 1. Ombre inférieure >= 2x le corps
  // 2. Ombre supérieure < 10% du range
  // 3. Corps < 30% du range
  const hasLongLowerShadow = props.lowerShadow >= props.body * 2;
  const hasShortUpperShadow = props.upperShadow < props.range * 0.1;
  const hasSmallBody = props.bodyPercent < 30;

  return hasLongLowerShadow && hasShortUpperShadow && hasSmallBody;
}

/**
 * Inverted Hammer (Marteau Inversé)
 * - Petit corps en bas
 * - Longue ombre supérieure
 * - Peu ou pas d'ombre inférieure
 * - Signal haussier en bas de tendance
 */
export function isInvertedHammer(candle) {
  const props = getCandleProperties(candle);

  const hasLongUpperShadow = props.upperShadow >= props.body * 2;
  const hasShortLowerShadow = props.lowerShadow < props.range * 0.1;
  const hasSmallBody = props.bodyPercent < 30;

  return hasLongUpperShadow && hasShortLowerShadow && hasSmallBody;
}

/**
 * Hanging Man (Pendu)
 * - Identique au Hammer visuellement
 * - Mais apparaît en haut de tendance (signal baissier)
 */
export function isHangingMan(candle, prevCandles = []) {
  return isHammer(candle, prevCandles);
}

/**
 * Shooting Star (Étoile Filante)
 * - Petit corps en bas
 * - Longue ombre supérieure
 * - Signal baissier en haut de tendance
 */
export function isShootingStar(candle) {
  return isInvertedHammer(candle);
}

/**
 * Doji
 * - Open ≈ Close (corps très petit)
 * - Indique indécision du marché
 */
export function isDoji(candle) {
  const props = getCandleProperties(candle);
  return props.bodyPercent < 5;
}

/**
 * Dragonfly Doji
 * - Doji avec longue ombre inférieure
 * - Peu ou pas d'ombre supérieure
 */
export function isDragonflyDoji(candle) {
  const props = getCandleProperties(candle);
  const isDoji = props.bodyPercent < 5;
  const hasLongLowerShadow = props.lowerShadow > props.range * 0.6;
  const hasShortUpperShadow = props.upperShadow < props.range * 0.1;

  return isDoji && hasLongLowerShadow && hasShortUpperShadow;
}

/**
 * Gravestone Doji
 * - Doji avec longue ombre supérieure
 * - Peu ou pas d'ombre inférieure
 */
export function isGravestoneDoji(candle) {
  const props = getCandleProperties(candle);
  const isDoji = props.bodyPercent < 5;
  const hasLongUpperShadow = props.upperShadow > props.range * 0.6;
  const hasShortLowerShadow = props.lowerShadow < props.range * 0.1;

  return isDoji && hasLongUpperShadow && hasShortLowerShadow;
}

/**
 * Bullish Engulfing (Englobante Haussière)
 * - Bougie haussière qui englobe la bougie baissière précédente
 */
export function isBullishEngulfing(candle, prevCandle) {
  if (!prevCandle) return false;

  const props = getCandleProperties(candle);
  const prevProps = getCandleProperties(prevCandle);

  return (
    props.isBullish &&
    !prevProps.isBullish &&
    candle.open < prevCandle.close &&
    candle.close > prevCandle.open
  );
}

/**
 * Bearish Engulfing (Englobante Baissière)
 * - Bougie baissière qui englobe la bougie haussière précédente
 */
export function isBearishEngulfing(candle, prevCandle) {
  if (!prevCandle) return false;

  const props = getCandleProperties(candle);
  const prevProps = getCandleProperties(prevCandle);

  return (
    !props.isBullish &&
    prevProps.isBullish &&
    candle.open > prevCandle.close &&
    candle.close < prevCandle.open
  );
}

/**
 * Morning Star (Étoile du Matin)
 * - Pattern sur 3 bougies
 * - 1: Grande bougie baissière
 * - 2: Petite bougie (gap down)
 * - 3: Grande bougie haussière
 */
export function isMorningStar(candle, prev1, prev2) {
  if (!prev1 || !prev2) return false;

  const props = getCandleProperties(candle);
  const props1 = getCandleProperties(prev1);
  const props2 = getCandleProperties(prev2);

  return (
    !props2.isBullish &&
    props2.bodyPercent > 60 &&
    props1.bodyPercent < 30 &&
    props.isBullish &&
    props.bodyPercent > 60 &&
    candle.close > (prev2.open + prev2.close) / 2
  );
}

/**
 * Evening Star (Étoile du Soir)
 * - Pattern sur 3 bougies (inverse de Morning Star)
 */
export function isEveningStar(candle, prev1, prev2) {
  if (!prev1 || !prev2) return false;

  const props = getCandleProperties(candle);
  const props1 = getCandleProperties(prev1);
  const props2 = getCandleProperties(prev2);

  return (
    props2.isBullish &&
    props2.bodyPercent > 60 &&
    props1.bodyPercent < 30 &&
    !props.isBullish &&
    props.bodyPercent > 60 &&
    candle.close < (prev2.open + prev2.close) / 2
  );
}

/**
 * Spinning Top
 * - Petit corps
 * - Longues ombres des deux côtés
 * - Indique indécision
 */
export function isSpinningTop(candle) {
  const props = getCandleProperties(candle);

  const hasSmallBody = props.bodyPercent < 30;
  const hasLongShadows =
    props.upperShadow > props.body * 0.8 &&
    props.lowerShadow > props.body * 0.8;

  return hasSmallBody && hasLongShadows;
}

/**
 * Marubozu (Bougie sans ombre)
 * - Corps très long (>90% du range)
 * - Peu ou pas d'ombres
 * - Fort signal directionnel
 */
export function isMarubozu(candle) {
  const props = getCandleProperties(candle);
  return props.bodyPercent > 90;
}

/**
 * Détecte tous les patterns pour une bougie donnée
 */
export function detectPatterns(data, index) {
  if (!data || index < 0 || index >= data.length) return [];

  const candle = data[index];
  const prev1 = index > 0 ? data[index - 1] : null;
  const prev2 = index > 1 ? data[index - 2] : null;

  const patterns = [];

  // Patterns simples
  if (isHammer(candle)) patterns.push({ name: 'Hammer', type: 'bullish', strength: 7 });
  if (isInvertedHammer(candle)) patterns.push({ name: 'Inverted Hammer', type: 'bullish', strength: 6 });
  if (isHangingMan(candle)) patterns.push({ name: 'Hanging Man', type: 'bearish', strength: 7 });
  if (isShootingStar(candle)) patterns.push({ name: 'Shooting Star', type: 'bearish', strength: 7 });

  // Doji patterns
  if (isDragonflyDoji(candle)) {
    patterns.push({ name: 'Dragonfly Doji', type: 'bullish', strength: 6 });
  } else if (isGravestoneDoji(candle)) {
    patterns.push({ name: 'Gravestone Doji', type: 'bearish', strength: 6 });
  } else if (isDoji(candle)) {
    patterns.push({ name: 'Doji', type: 'neutral', strength: 5 });
  }

  if (isSpinningTop(candle)) patterns.push({ name: 'Spinning Top', type: 'neutral', strength: 4 });
  if (isMarubozu(candle)) {
    const props = getCandleProperties(candle);
    patterns.push({
      name: props.isBullish ? 'Bullish Marubozu' : 'Bearish Marubozu',
      type: props.isBullish ? 'bullish' : 'bearish',
      strength: 8
    });
  }

  // Patterns sur 2 bougies
  if (prev1) {
    if (isBullishEngulfing(candle, prev1)) {
      patterns.push({ name: 'Bullish Engulfing', type: 'bullish', strength: 8 });
    }
    if (isBearishEngulfing(candle, prev1)) {
      patterns.push({ name: 'Bearish Engulfing', type: 'bearish', strength: 8 });
    }
  }

  // Patterns sur 3 bougies
  if (prev1 && prev2) {
    if (isMorningStar(candle, prev1, prev2)) {
      patterns.push({ name: 'Morning Star', type: 'bullish', strength: 9 });
    }
    if (isEveningStar(candle, prev1, prev2)) {
      patterns.push({ name: 'Evening Star', type: 'bearish', strength: 9 });
    }
  }

  return patterns;
}

/**
 * Détecte tous les patterns dans un dataset
 */
export function detectAllPatterns(data) {
  if (!data || data.length === 0) return {};

  const patternsMap = {};

  for (let i = 0; i < data.length; i++) {
    const patterns = detectPatterns(data, i);
    if (patterns.length > 0) {
      patternsMap[i] = patterns;
    }
  }

  return patternsMap;
}
