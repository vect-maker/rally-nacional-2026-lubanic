<script setup lang="ts">
import { computed } from 'vue'
import { Line } from 'vue-chartjs'
import {
  CategoryScale,
  Chart as ChartJS,
  Filler,
  Legend,
  LinearScale,
  LineElement,
  PointElement,
  Tooltip,
  type ChartData,
  type ChartOptions,
} from 'chart.js'

ChartJS.register(CategoryScale, LinearScale, PointElement, LineElement, Filler, Tooltip, Legend)

const props = withDefaults(
  defineProps<{
    phSeries: number[]
    tempSeries?: number[]
    labels?: string[]
    heightClass?: string
    showTemp?: boolean
  }>(),
  {
    labels: () => ['0h', '8h', '16h', '24h', '32h', '40h', '48h'],
    heightClass: 'h-48',
    showTemp: true,
  },
)

const chartData = computed<ChartData<'line'>>(() => {
  const datasets: ChartData<'line'>['datasets'] = [
    {
      label: 'Acidez pH',
      data: props.phSeries,
      borderColor: '#326942',
      backgroundColor: 'rgba(50, 105, 66, 0.12)',
      borderWidth: 2.5,
      pointBackgroundColor: '#261302',
      pointBorderColor: '#fef8f4',
      pointBorderWidth: 1.5,
      pointRadius: 3.5,
      pointHoverRadius: 5,
      tension: 0.35,
      fill: true,
      yAxisID: 'yPh',
    },
  ]

  if (props.showTemp && props.tempSeries && props.tempSeries.length > 0) {
    datasets.push({
      label: 'Temp (°C)',
      data: props.tempSeries,
      borderColor: '#c58729',
      backgroundColor: 'rgba(197, 135, 41, 0.08)',
      borderWidth: 2,
      borderDash: [5, 4],
      pointBackgroundColor: '#c58729',
      pointBorderColor: '#fef8f4',
      pointBorderWidth: 1.5,
      pointRadius: 3,
      pointHoverRadius: 4.5,
      tension: 0.35,
      fill: false,
      yAxisID: 'yTemp',
    })
  }

  return {
    labels: props.labels,
    datasets,
  }
})

const chartOptions = computed<ChartOptions<'line'>>(() => ({
  responsive: true,
  maintainAspectRatio: false,
  interaction: {
    mode: 'index',
    intersect: false,
  },
  plugins: {
    legend: {
      display: props.showTemp,
      position: 'top',
      align: 'end',
      labels: {
        boxWidth: 10,
        boxHeight: 10,
        usePointStyle: true,
        pointStyle: 'circle',
        color: '#4f453d',
        font: {
          family: '"JetBrains Mono", monospace',
          size: 10,
          weight: 600,
        },
      },
    },
    tooltip: {
      backgroundColor: '#261302',
      titleColor: '#ffdcc1',
      bodyColor: '#fef8f4',
      borderColor: '#af8d71',
      borderWidth: 1,
      padding: 10,
      titleFont: { family: '"JetBrains Mono", monospace', size: 11, weight: 'bold' },
      bodyFont: { family: '"JetBrains Mono", monospace', size: 11 },
    },
  },
  scales: {
    x: {
      grid: { display: false },
      ticks: {
        color: '#4f453d',
        font: { family: '"JetBrains Mono", monospace', size: 10 },
      },
    },
    yPh: {
      type: 'linear',
      position: 'left',
      min: 4.0,
      max: 6.2,
      grid: {
        color: 'rgba(211, 196, 186, 0.55)',
      },
      ticks: {
        stepSize: 0.5,
        color: '#326942',
        font: { family: '"JetBrains Mono", monospace', size: 10, weight: 600 },
      },
    },
    ...(props.showTemp
      ? {
          yTemp: {
            type: 'linear' as const,
            position: 'right' as const,
            min: 18,
            max: 44,
            grid: { drawOnChartArea: false },
            ticks: {
              stepSize: 6,
              color: '#643f00',
              font: { family: '"JetBrains Mono", monospace', size: 10, weight: 600 },
              callback: (value: string | number) => `${value}°`,
            },
          },
        }
      : {}),
  },
}))
</script>

<template>
  <div class="w-full" :class="heightClass">
    <Line :data="chartData" :options="chartOptions" />
  </div>
</template>
