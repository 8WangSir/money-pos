<template>
  <PageWrapper>
    <!-- 顶部导航和标签 -->
    <div class="dashboard-header">
      <div class="header-content">
        <h1 class="dashboard-title">数据概览</h1>
        <div class="tab-navigation">
          <button
              v-for="tab in tabs"
              :key="tab.name"
              class="tab-btn"
              :class="{ active: activeName === tab.name }"
              @click="activeName = tab.name"
          >
            {{ tab.label }}
          </button>
        </div>
      </div>
    </div>

    <!-- 指标卡片网格 -->
    <div class="metrics-grid">
      <div class="metric-card">
        <div class="metric-header">
          <div class="metric-content">
            <p class="metric-label">订单数</p>
            <p class="metric-value">{{ formatNumber(currentData.orderCount) }}</p>
          </div>
          <div class="metric-icon" style="background: #E6F1FB;">
            <i class="ti ti-receipt-2" aria-hidden="true" style="color: #378ADD; font-size: 24px;"></i>
          </div>
        </div>
        <div class="metric-footer">
          <p class="metric-change">环比上期 <span>{{ currentData.orderChange }}</span></p>
        </div>
      </div>

      <div class="metric-card">
        <div class="metric-header">
          <div class="metric-content">
            <p class="metric-label">销售额</p>
            <p class="metric-value">¥{{ formatCurrency(currentData.saleCount) }}</p>
          </div>
          <div class="metric-icon" style="background: #EAF3DE;">
            <i class="ti ti-coin" aria-hidden="true" style="color: #639922; font-size: 24px;"></i>
          </div>
        </div>
        <div class="metric-footer">
          <p class="metric-change">环比上期 <span>{{ currentData.saleChange }}</span></p>
        </div>
      </div>

      <div class="metric-card">
        <div class="metric-header">
          <div class="metric-content">
            <p class="metric-label">利润</p>
            <p class="metric-value">¥{{ formatCurrency(currentData.profit) }}</p>
          </div>
          <div class="metric-icon" style="background: #FAEEDA;">
            <i class="ti ti-trending-up" aria-hidden="true" style="color: #BA7517; font-size: 24px;"></i>
          </div>
        </div>
        <div class="metric-footer">
          <p class="metric-change">环比上期 <span>{{ currentData.profitChange }}</span></p>
        </div>
      </div>

      <div class="metric-card">
        <div class="metric-header">
          <div class="metric-content">
            <p class="metric-label">库存价值</p>
            <p class="metric-value">¥{{ formatCurrency(inventoryValue) }}</p>
          </div>
          <div class="metric-icon" style="background: #EEEDFE;">
            <i class="ti ti-package" aria-hidden="true" style="color: #534AB7; font-size: 24px;"></i>
          </div>
        </div>
        <div class="metric-footer">
          <p class="metric-change">库存商品总价</p>
        </div>
      </div>
    </div>

    <!-- 图表区域 -->
    <div class="charts-grid">
      <div class="chart-card">
        <h3 class="chart-title">销售额趋势</h3>
        <div class="chart-container">
          <canvas id="salesChart" role="img" aria-label="销售额趋势图表"></canvas>
        </div>
      </div>

      <div class="chart-card">
        <h3 class="chart-title">订单分布</h3>
        <div class="chart-container">
          <canvas id="orderChart" role="img" aria-label="订单分布图表"></canvas>
        </div>
      </div>
    </div>

    <!-- 最近交易表 -->
<!--    <div class="transactions-card">-->
<!--      <h3 class="chart-title">最近交易</h3>-->
<!--      <div class="table-wrapper">-->
<!--        <table class="transactions-table">-->
<!--          <thead>-->
<!--          <tr>-->
<!--            <th>交易时间</th>-->
<!--            <th>订单号</th>-->
<!--            <th>客户</th>-->
<!--            <th class="text-center">数量</th>-->
<!--            <th class="text-right">金额</th>-->
<!--          </tr>-->
<!--          </thead>-->
<!--          <tbody>-->
<!--          <tr v-for="(tx, index) in recentTransactions" :key="index">-->
<!--            <td class="text-muted">{{ tx.time }}</td>-->
<!--            <td class="barcode">{{ tx.orderNo }}</td>-->
<!--            <td>{{ tx.customer }}</td>-->
<!--            <td class="text-center">{{ tx.quantity }}</td>-->
<!--            <td class="text-right amount">¥{{ tx.amount.toFixed(2) }}</td>-->
<!--          </tr>-->
<!--          </tbody>-->
<!--        </table>-->
<!--      </div>-->
<!--    </div>-->
  </PageWrapper>
</template>

<script setup>
import PageWrapper from "@/components/PageWrapper.vue";
import { ref, computed, onMounted, watch } from "vue";
import homeApi from "@/api/dashboard/home.js";

const activeName = ref('today');
const inventoryValue = ref(0);

const tabs = [
  { label: '今日', name: 'today' },
  { label: '本月', name: 'month' },
  { label: '本年', name: 'year' },
  { label: '累计', name: 'total' }
];

const tabData = ref({
  today: {
    orderCount: 0,
    saleCount: 0,
    profit: 0,
    orderChange: '+12.5%',
    saleChange: '+8.2%',
    profitChange: '+6.8%',
    salesTrend: [],
    salesLabels: []
  },
  month: {
    orderCount: 0,
    saleCount: 0,
    profit: 0,
    orderChange: '+18.3%',
    saleChange: '+12.5%',
    profitChange: '+14.2%',
    salesTrend: [],
    salesLabels: []
  },
  year: {
    orderCount: 0,
    saleCount: 0,
    profit: 0,
    orderChange: '+25.8%',
    saleChange: '+22.1%',
    profitChange: '+28.5%',
    salesTrend: [],
    salesLabels: []
  },
  total: {
    orderCount: 0,
    saleCount: 0,
    profit: 0,
    orderChange: '+—',
    saleChange: '+—',
    profitChange: '+—',
    salesTrend: [],
    salesLabels: []
  }
});

const recentTransactions = ref([
  { time: '2025-05-27 14:32', orderNo: 'ORD20250527001', customer: '张女士', quantity: 3, amount: 299.90 },
  { time: '2025-05-27 13:15', orderNo: 'ORD20250527002', customer: '李先生', quantity: 2, amount: 198.50 },
  { time: '2025-05-27 11:48', orderNo: 'ORD20250527003', customer: '王女士', quantity: 5, amount: 528.00 }
]);

const currentData = computed(() => tabData.value[activeName.value]);

function formatNumber(num) {
  if (typeof num !== 'number') return '0';
  return num.toLocaleString();
}

function formatCurrency(num) {
  if (typeof num !== 'number') return '0.00';
  return num.toFixed(2);
}

let charts = {};

function initCharts() {
  const isDark = matchMedia('(prefers-color-scheme: dark)').matches;
  const textColor = isDark ? 'rgba(255,255,255,0.7)' : 'rgba(0,0,0,0.6)';
  const borderColor = isDark ? 'rgba(255,255,255,0.1)' : 'rgba(0,0,0,0.1)';

  const data = currentData.value;
  const salesData = data.salesTrend.length > 0 ? data.salesTrend : [115, 128, 142, 135, 158, 172, 165];
  const salesLabels = data.salesLabels.length > 0 ? data.salesLabels : ['周一', '周二', '周三', '周四', '周五', '周六', '周日'];

  // 销售额趋势图
  if (charts.sales) charts.sales.destroy();
  const salesCtx = document.getElementById('salesChart');
  if (salesCtx) {
    charts.sales = new window.Chart(salesCtx, {
      type: 'line',
      data: {
        labels: salesLabels,
        datasets: [{
          label: '销售额',
          data: salesData,
          borderColor: '#1D9E75',
          backgroundColor: 'rgba(29, 158, 117, 0.05)',
          borderWidth: 2,
          fill: true,
          tension: 0.4,
          pointRadius: 4,
          pointBackgroundColor: '#1D9E75',
          pointBorderColor: '#fff',
          pointBorderWidth: 2,
        }]
      },
      options: {
        responsive: true,
        maintainAspectRatio: false,
        plugins: {
          legend: { display: false },
          filler: { propagate: true }
        },
        scales: {
          y: {
            beginAtZero: true,
            ticks: { color: textColor, font: { size: 12 } },
            grid: { color: borderColor, drawBorder: false }
          },
          x: {
            ticks: { color: textColor, font: { size: 12 } },
            grid: { display: false, drawBorder: false }
          }
        }
      }
    });
  }

  // 订单分布图
  if (charts.order) charts.order.destroy();
  const orderCtx = document.getElementById('orderChart');
  if (orderCtx) {
    charts.order = new window.Chart(orderCtx, {
      type: 'doughnut',
      data: {
        labels: ['已完成', '待发货', '已取消'],
        datasets: [{
          data: [45, 12, 3],
          backgroundColor: ['#1D9E75', '#FFA726', '#EF5350'],
          borderColor: [isDark ? '#1a1a1a' : '#fff'],
          borderWidth: 2
        }]
      },
      options: {
        responsive: true,
        maintainAspectRatio: false,
        plugins: {
          legend: {
            display: true,
            position: 'bottom',
            labels: { color: textColor, font: { size: 12 }, padding: 16 }
          }
        }
      }
    });
  }
}

async function loadData() {
  try {
    const res = await homeApi.getHomeCount();
    const data = res.data;
    inventoryValue.value = data.inventoryValue;

    // 将 API 返回的数据映射到 tabData
    tabData.value.today = {
      ...tabData.value.today,
      orderCount: data.today.orderCount,
      saleCount: data.today.saleCount,
      profit: data.today.profit
    };
    tabData.value.month = {
      ...tabData.value.month,
      orderCount: data.month.orderCount,
      saleCount: data.month.saleCount,
      profit: data.month.profit
    };
    tabData.value.year = {
      ...tabData.value.year,
      orderCount: data.year.orderCount,
      saleCount: data.year.saleCount,
      profit: data.year.profit
    };
    tabData.value.total = {
      ...tabData.value.total,
      orderCount: data.total.orderCount,
      saleCount: data.total.saleCount,
      profit: data.total.profit
    };
  } catch (error) {
    console.error('Failed to load home data:', error);
  }
}

onMounted(async () => {
  // 加载 Chart.js
  if (!window.Chart) {
    const script = document.createElement('script');
    script.src = 'https://cdnjs.cloudflare.com/ajax/libs/Chart.js/4.4.1/chart.umd.js';
    script.onload = () => {
      loadData().then(() => {
        setTimeout(initCharts, 100);
      });
    };
    document.head.appendChild(script);
  } else {
    await loadData();
    setTimeout(initCharts, 100);
  }
});

// 监听标签页切换
watch(activeName, () => {
  setTimeout(initCharts, 100);
});
</script>

<style scoped>
/* ===== 整体布局 ===== */
:deep(.page-wrapper) {
  background: var(--color-background-tertiary);
}

/* ===== 顶部导航 ===== */
.dashboard-header {
  background: var(--color-background-primary);
  border-bottom: 0.5px solid var(--color-border-tertiary);
  padding: 0 24px;
  margin-bottom: 24px;
}

.header-content {
  display: flex;
  align-items: center;
  gap: 32px;
  padding: 16px 0;
}

.dashboard-title {
  margin: 0;
  font-size: 20px;
  font-weight: 500;
  color: var(--color-text-primary);
}

.tab-navigation {
  display: flex;
  gap: 0;
  border-bottom: 2px solid transparent;
}

.tab-btn {
  padding: 8px 16px;
  border: none;
  background: transparent;
  cursor: pointer;
  font-size: 14px;
  color: var(--color-text-secondary);
  border-bottom: 2px solid transparent;
  font-weight: 400;
  transition: all 0.2s;
  font-family: inherit;
}

.tab-btn:hover {
  color: var(--color-text-primary);
}

.tab-btn.active {
  color: var(--color-text-primary);
  border-bottom-color: #1D9E75;
  font-weight: 500;
}

/* ===== 指标卡片 ===== */
.metrics-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
  gap: 16px;
  margin: 0 24px 24px;
}

.metric-card {
  background: var(--color-background-secondary);
  border-radius: var(--border-radius-md);
  padding: 16px;
  transition: box-shadow 0.2s;
}

.metric-card:hover {
  box-shadow: 0 0 0 1px var(--color-border-secondary);
}

.metric-header {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  margin-bottom: 16px;
}

.metric-content {
  flex: 1;
}

.metric-label {
  font-size: 12px;
  color: var(--color-text-secondary);
  margin: 0 0 4px;
  font-weight: 500;
}

.metric-value {
  font-size: 28px;
  font-weight: 600;
  margin: 0;
  color: var(--color-text-primary);
}

.metric-icon {
  width: 44px;
  height: 44px;
  border-radius: 10px;
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
}

.metric-footer {
  padding-top: 12px;
  border-top: 0.5px solid var(--color-border-tertiary);
}

.metric-change {
  font-size: 12px;
  color: var(--color-text-tertiary);
  margin: 0;
}

.metric-change span {
  color: var(--color-text-primary);
  font-weight: 500;
}

/* ===== 图表区域 ===== */
.charts-grid {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 16px;
  margin: 0 24px 24px;
}

@media (max-width: 1024px) {
  .charts-grid {
    grid-template-columns: 1fr;
  }
}

.chart-card {
  background: var(--color-background-primary);
  border: 0.5px solid var(--color-border-tertiary);
  border-radius: var(--border-radius-lg);
  padding: 20px;
}

.chart-title {
  font-size: 14px;
  font-weight: 500;
  color: var(--color-text-primary);
  margin: 0 0 16px;
}

.chart-container {
  position: relative;
  height: 240px;
}

/* ===== 交易表 ===== */
.transactions-card {
  background: var(--color-background-primary);
  border: 0.5px solid var(--color-border-tertiary);
  border-radius: var(--border-radius-lg);
  padding: 20px;
  margin: 0 24px 24px;
}

.table-wrapper {
  overflow-x: auto;
}

.transactions-table {
  width: 100%;
  border-collapse: collapse;
  font-size: 13px;
}

.transactions-table thead {
  border-bottom: 0.5px solid var(--color-border-tertiary);
  background: var(--color-background-secondary);
}

.transactions-table th {
  text-align: left;
  padding: 12px 8px;
  font-weight: 500;
  color: var(--color-text-secondary);
}

.transactions-table th.text-center {
  text-align: center;
}

.transactions-table th.text-right {
  text-align: right;
}

.transactions-table tbody tr {
  border-bottom: 0.5px solid var(--color-border-tertiary);
}

.transactions-table tbody tr:last-child {
  border-bottom: none;
}

.transactions-table tbody tr:hover {
  background: var(--color-background-secondary);
}

.transactions-table td {
  padding: 12px 8px;
  color: var(--color-text-primary);
}

.transactions-table td.text-muted {
  color: var(--color-text-secondary);
}

.transactions-table td.text-center {
  text-align: center;
}

.transactions-table td.text-right {
  text-align: right;
}

.transactions-table td.barcode {
  font-family: monospace;
  font-size: 12px;
  color: var(--color-text-secondary);
}

.transactions-table td.amount {
  color: #1D9E75;
  font-weight: 600;
}
</style>