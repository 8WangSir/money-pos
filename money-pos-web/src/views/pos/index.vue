<template>
  <PageWrapper>
    <div class="pos-layout">
      <!-- 左侧主区域 -->
      <div class="pos-main">
        <!-- 搜索栏 -->
        <div class="pos-card search-card">
          <div class="search-row">
            <div class="search-inputs">
              <div class="search-field">
                <svg class="search-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5"><path d="M3.75 6.75h16.5M3.75 12h16.5M3.75 17.25h16.5"/></svg>
                <el-autocomplete
                    v-model="goodsSelect.barcode"
                    value-key="barcode"
                    placeholder="条码 或 商品名称"
                    clearable
                    class="search-autocomplete"
                    :fetch-suggestions="goodsSelect.queryGoods"
                    @select="goodsSelect.selectGoods"
                    @keydown.enter="goodsSelect.enterGoods"
                >
                  <template #default="{ item }">
                    <div class="suggest-item">
                      <span class="suggest-barcode">{{ item.barcode }}</span>
                      <span class="suggest-name">{{ item.name }} · 库存 {{ item.stock }}</span>
                    </div>
                  </template>
                </el-autocomplete>
              </div>
              <div class="search-field">
                <svg class="search-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5"><path d="M15.75 6a3.75 3.75 0 1 1-7.5 0 3.75 3.75 0 0 1 7.5 0ZM4.501 20.118a7.5 7.5 0 0 1 14.998 0A17.933 17.933 0 0 1 12 21.75c-2.676 0-5.216-.584-7.499-1.632Z"/></svg>
                <el-autocomplete
                    v-model="memberSelect.name"
                    value-key="name"
                    placeholder="会员名 或 手机号"
                    clearable
                    class="search-autocomplete"
                    :fetch-suggestions="memberSelect.queryMember"
                    @select="memberSelect.selectMember"
                >
                  <template #default="{ item }">
                    <div class="suggest-item">
                      <span class="suggest-name">{{ item.name }}</span>
                      <span class="suggest-barcode">{{ item.phone }} · 券 {{ item.coupon }}</span>
                    </div>
                  </template>
                  <template #suffix>
                                        <span v-if="selectedMember" class="member-badge">
                                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" width="12" height="12"><path d="M16.5 6v.75a3.75 3.75 0 0 1-7.5 0V6m-2.25 9.75h12a2.25 2.25 0 0 0 0-4.5h-12a2.25 2.25 0 0 0 0 4.5Z"/></svg>
                                            余券 {{ selectedMember.coupon }}
                                        </span>
                  </template>
                </el-autocomplete>
              </div>
            </div>
            <button class="checkout-btn hidden md:flex" @click="showOrder">
              <span class="checkout-main">收款</span>
              <span class="checkout-hint">Space</span>
            </button>
          </div>
        </div>

        <!-- 商品列表 -->
        <div class="pos-card order-card">
          <!-- 汇总栏 -->
          <div class="order-summary">
            <span class="summary-count">共 <strong>{{ total }}</strong> 件商品</span>
            <div class="summary-amounts">
              <div class="amount-item">
                <span class="amount-label">原价</span>
                <span class="amount-val">¥{{ totalAmount }}</span>
              </div>
              <div class="amount-divider"></div>
              <div class="amount-item">
                <span class="amount-label">优惠</span>
                <span class="amount-val discount">¥{{ NP.minus(totalAmount, payAmount) }}</span>
              </div>
              <div class="amount-divider"></div>
              <div class="amount-item">
                <span class="amount-label">应付</span>
                <span class="amount-val pay">¥{{ payAmount }}</span>
              </div>
            </div>
          </div>

          <!-- 表格 -->
          <el-table
              :data="order"
              class="pos-table"
              :empty-text="'暂无商品，扫码或搜索添加'"
          >
            <el-table-column v-if="!tool.simple" prop="goodsBarcode" label="条码" align="center" width="140">
              <template #default="{ row }">
                <span class="barcode-text">{{ row.goodsBarcode }}</span>
              </template>
            </el-table-column>
            <el-table-column prop="goodsName" label="商品" min-width="120" :fixed="mobile ? 'left' : false">
              <template #default="{ row }">
                <span class="goods-name">{{ row.goodsName }}</span>
              </template>
            </el-table-column>
            <el-table-column label="数量" align="center" width="120">
              <template #default="{ row, $index }">
                <div class="qty-ctrl">
                  <button class="qty-btn" @click="row.quantity--; changeQuantity(row, $index)">−</button>
                  <el-input
                      v-model.number="row.quantity"
                      class="qty-input"
                      @change="changeQuantity(row, $index)"
                  />
                  <button class="qty-btn" @click="row.quantity++; changeQuantity(row, $index)">+</button>
                </div>
              </template>
            </el-table-column>
            <el-table-column v-if="!tool.simple" prop="salePrice" label="原价" align="center" width="90">
              <template #default="{ row }">
                <span class="price-origin">¥{{ row.salePrice }}</span>
              </template>
            </el-table-column>
            <el-table-column v-if="!tool.simple" label="会员价" align="center" width="90">
              <template #default="{ row }">
                <span class="price-vip">{{ tool.vip ? '¥' + row.vipPrice : '—' }}</span>
              </template>
            </el-table-column>
            <el-table-column label="购物券" align="center" width="90">
              <template #default="{ row }">
                <span class="price-coupon">{{ tool.vip ? row.coupon : '—' }}</span>
              </template>
            </el-table-column>
            <el-table-column label="应收" align="center" width="120">
              <template #default="{ row }">
                <div v-if="tool.editPrice" class="edit-price-wrap">
                  <el-input v-model="row.goodsPrice" class="edit-price-input" size="small" />
                  <button class="reset-btn" @click="cancelEditPrice(row)" title="还原">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" width="13" height="13"><path d="M16.023 9.348h4.992v-.001M2.985 19.644v-4.992m0 0h4.992m-4.993 0 3.181 3.183a8.25 8.25 0 0 0 13.803-3.7M4.031 9.865a8.25 8.25 0 0 1 13.803-3.7l3.181 3.182m0-4.991v4.99"/></svg>
                  </button>
                </div>
                <span v-else class="price-pay">¥{{ row.goodsPrice }}</span>
              </template>
            </el-table-column>
            <el-table-column label="小计" align="center" width="100">
              <template #default="{ row }">
                <span class="price-subtotal">¥{{ NP.times(row.quantity, row.goodsPrice) }}</span>
              </template>
            </el-table-column>
          </el-table>
        </div>
      </div>

      <!-- 右侧操作面板 -->
      <div class="pos-sidebar">
        <!-- 操作按钮 -->
        <div class="pos-card">
          <p class="sidebar-section-title">操作</p>
          <div class="action-grid">
            <button class="action-btn" @click="refresh">
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" width="16" height="16"><path d="M16.023 9.348h4.992v-.001M2.985 19.644v-4.992m0 0h4.992m-4.993 0 3.181 3.183a8.25 8.25 0 0 0 13.803-3.7M4.031 9.865a8.25 8.25 0 0 1 13.803-3.7l3.181 3.182m0-4.991v4.99"/></svg>
              刷新
            </button>
            <button class="action-btn" :class="{ active: tool.vip }" @click="brushVip">
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" width="16" height="16"><path d="M11.48 3.499a.562.562 0 0 1 1.04 0l2.125 5.111a.563.563 0 0 0 .475.345l5.518.442c.499.04.701.663.321.988l-4.204 3.602a.563.563 0 0 0-.182.557l1.285 5.385a.562.562 0 0 1-.84.61l-4.725-2.885a.562.562 0 0 0-.586 0L6.982 20.54a.562.562 0 0 1-.84-.61l1.285-5.386a.562.562 0 0 0-.182-.557l-4.204-3.602a.562.562 0 0 1 .321-.988l5.518-.442a.563.563 0 0 0 .475-.345L11.48 3.5Z"/></svg>
              {{ tool.vip ? '取消会员' : '刷会员' }}
            </button>
            <button class="action-btn" :class="{ active: tool.editPrice }" @click="editPrice">
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" width="16" height="16"><path d="m16.862 4.487 1.687-1.688a1.875 1.875 0 1 1 2.652 2.652L10.582 16.07a4.5 4.5 0 0 1-1.897 1.13L6 18l.8-2.685a4.5 4.5 0 0 1 1.13-1.897l8.932-8.931Zm0 0L19.5 7.125"/></svg>
              {{ tool.editPrice ? '完成' : '改价格' }}
            </button>
            <button class="action-btn danger" @click="clearOrder">
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" width="16" height="16"><path d="m14.74 9-.346 9m-4.788 0L9.26 9m9.968-3.21c.342.052.682.107 1.022.166m-1.022-.165L18.16 19.673a2.25 2.25 0 0 1-2.244 2.077H8.084a2.25 2.25 0 0 1-2.244-2.077L4.772 5.79m14.456 0a48.108 48.108 0 0 0-3.478-.397m-12 .562c.34-.059.68-.114 1.022-.165m0 0a48.11 48.11 0 0 1 3.478-.397m7.5 0v-.916c0-1.18-.91-2.164-2.09-2.201a51.964 51.964 0 0 0-3.32 0c-1.18.037-2.09 1.022-2.09 2.201v.916m7.5 0a48.667 48.667 0 0 0-7.5 0"/></svg>
              清空
            </button>
            <button v-if="mobile" class="action-btn active" style="grid-column: span 2" @click="showOrder">
              收款
            </button>
            <button v-if="mobile" class="action-btn" :class="{ active: tool.simple }" @click="tool.simple = !tool.simple">
              精简
            </button>
          </div>
        </div>

        <!-- 结算明细 -->
        <div class="pos-card detail-card">
          <p class="sidebar-section-title">结算明细</p>
          <div class="detail-rows">
            <div class="detail-row">
              <span class="detail-label">商品总价</span>
              <span class="detail-val">¥{{ totalAmount.toFixed(2) }}</span>
            </div>
            <div class="detail-row">
              <span class="detail-label">会员优惠</span>
              <span class="detail-val green">-¥{{ NP.minus(totalAmount, payAmount).toFixed(2) }}</span>
            </div>
            <div class="detail-row">
              <span class="detail-label">购物券抵扣</span>
              <span class="detail-val green">-¥{{ couponAmount.toFixed(2) }}</span>
            </div>
            <div class="detail-row total-row">
              <span class="detail-label">应付总计</span>
              <span class="detail-val total">¥{{ NP.minus(payAmount, couponAmount).toFixed(2) }}</span>
            </div>
          </div>
        </div>

        <!-- 确认收款按钮 -->
        <button class="confirm-btn" @click="showOrder">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" width="18" height="18">
            <path d="M2.25 8.25h19.5M2.25 9h19.5m-16.5 5.25h6m-6 2.25h3m-3.75 3h15a2.25 2.25 0 0 0 2.25-2.25V6.75A2.25 2.25 0 0 0 19.5 4.5h-15a2.25 2.25 0 0 0-2.25 2.25v10.5A2.25 2.25 0 0 0 4.5 19.5Z"/></svg>
          确认收款
        </button>
        <p class="shortcut-hint">按 Space 快速收款</p>
      </div>
    </div>

    <!-- 收款确认弹窗 -->
    <el-dialog
        v-model="dialogVisible"
        title="订单确认"
        class="checkout-dialog"
        width="480px"
    >
      <div class="dialog-content">
        <!-- 商品清单 -->
        <div class="dialog-goods-list">
          <div class="dialog-list-header">
            <span>商品</span>
            <span>原价</span>
            <span>现价</span>
            <span>小计</span>
          </div>
          <div v-for="(item, index) in order" :key="index" class="dialog-goods-row">
            <div class="dialog-goods-main">
              <span class="dialog-goods-name">{{ item.goodsName }}</span>
              <span class="dialog-goods-qty">× {{ item.quantity }}</span>
            </div>
            <span class="dialog-price-origin">¥{{ item.salePrice }}</span>
            <span class="dialog-price-now">¥{{ item.goodsPrice }}</span>
            <span class="dialog-price-sub">¥{{ NP.times(item.goodsPrice, item.quantity).toFixed(2) }}</span>
          </div>
        </div>

        <!-- 合计区 -->
        <div class="dialog-totals">
          <div class="dialog-total-row">
            <span>商品总价</span>
            <span>¥{{ totalAmount.toFixed(2) }}</span>
          </div>
          <div class="dialog-total-row">
            <span>优惠减免</span>
            <span class="green">-¥{{ NP.minus(totalAmount, payAmount).toFixed(2) }}</span>
          </div>
          <div class="dialog-total-row">
            <span>购物券</span>
            <span class="green">-¥{{ couponAmount.toFixed(2) }}</span>
          </div>
          <div v-if="tool.vip && selectedMember && selectedMember.type !== 'INNER'" class="dialog-total-row">
            <span>会员 {{ selectedMember.name }}</span>
            <span>余券 {{ NP.minus(selectedMember.coupon, couponAmount) }}</span>
          </div>
          <div class="dialog-total-row final">
            <span>应付金额</span>
            <span class="final-amount">¥{{ NP.minus(payAmount, couponAmount).toFixed(2) }}</span>
          </div>
        </div>
      </div>
      <template #footer>
        <div class="dialog-footer">
          <el-button plain @click="dialogVisible = false">取消</el-button>
          <button class="confirm-btn dialog-confirm-btn" @click="settleAccounts">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" width="16" height="16"><path d="M9 12.75 11.25 15 15 9.75M21 12a9 9 0 1 1-18 0 9 9 0 0 1 18 0Z"/></svg>
            确认收款
          </button>
        </div>
      </template>
    </el-dialog>

    <print-order ref="printOrder" />
  </PageWrapper>
</template>

<script setup>
import PageWrapper from "@/components/PageWrapper.vue";
import PrintOrder from "@/views/pos/printOrder.vue";

import { computed, ref } from "vue";
import { ElMessage, ElLoading } from "element-plus";
import NP from "number-precision";
import { isMobile } from "@/utils/index.js";
import posApi from "@/api/pos/pos.js";

const mobile = isMobile();
const goods = ref([]);
const members = ref([]);
const innerMember = ref();
const dialogVisible = ref(false);
const loading = ref(null);
const printOrder = ref();
refresh();
const selectedMember = ref(null);
const order = ref([]);
const tool = ref({
  vip: false,
  editPrice: false,
  simple: mobile,
});

const total = computed(() => order.value.reduce((prev, next) => prev + (next.quantity | 0), 0));
const totalAmount = computed(() => order.value.reduce((prev, next) => NP.plus(prev, NP.times(next.quantity, next.salePrice)), 0));
const couponAmount = computed(() => order.value.reduce((prev, next) => NP.plus(prev, NP.times(next.quantity, tool.value.vip ? next.coupon : 0)), 0));
const payAmount = computed(() => order.value.reduce((prev, next) => NP.plus(prev, NP.times(next.quantity, next.goodsPrice)), 0));

document.onkeydown = (e) => {
  if (e.code === "Space" && document.activeElement.tagName !== "INPUT") {
    showOrder();
  }
};

const goodsSelect = ref({
  barcode: null,
  queryGoods: (keyword, cb) => {
    if (goods.value.length < 16 && (keyword === "null" || keyword === null || keyword === "")) {
      cb(goods.value);
    } else {
      const filterGoods = goods.value.filter(
          (e) => e.barcode.includes(keyword) || e.name.includes(keyword)
      );
      cb(filterGoods.length > 15 ? [] : filterGoods);
    }
  },
  selectGoods: (item) => {
    const o = order.value.find((e) => e.goodsBarcode === item.barcode);
    if (o) {
      o.quantity += 1;
    } else {
      order.value.push({
        goodsId: item.id,
        goodsBarcode: item.barcode,
        goodsName: item.name,
        quantity: 1,
        salePrice: item.salePrice,
        vipPrice: item.vipPrice,
        coupon: item.coupon,
        goodsPrice: tool.value.vip ? item.vipPrice : item.salePrice,
      });
    }
    goodsSelect.value.barcode = null;
  },
  enterGoods: () => {
    const target = goods.value.find((e) => e.barcode === goodsSelect.value.barcode);
    if (target) goodsSelect.value.selectGoods(target);
  },
});

const memberSelect = ref({
  name: null,
  queryMember: (keyword, cb) => {
    if (members.value.length < 16 && (keyword === "null" || keyword === null || keyword === "")) {
      cb(members.value);
    } else {
      const filterMembers = members.value.filter(
          (e) => e.name.includes(keyword) || e.phone.includes(keyword)
      );
      cb(filterMembers.length > 15 ? [] : filterMembers);
    }
  },
  selectMember: (item) => {
    selectedMember.value = item;
    tool.value.vip = true;
    order.value.forEach((o) => (o.goodsPrice = o.vipPrice));
  },
});

function changeQuantity(row, index) {
  if (row.quantity <= 0) {
    order.value.splice(index, 1);
  }
}

function showOrder() {
  if (loading.value != null) return;
  if (dialogVisible.value) {
    settleAccounts();
  } else {
    if (order.value.length > 0) {
      dialogVisible.value = true;
    } else {
      ElMessage.warning("没有商品");
    }
  }
}

function settleAccounts() {
  loading.value = ElLoading.service({
    lock: true,
    text: "结算中",
    background: "rgba(0, 0, 0, 0.5)",
  });
  const data = {
    member: selectedMember.value ? selectedMember.value.id : null,
    orderDetail: order.value,
  };
  posApi
      .settleAccounts(data)
      .then((res) => {
        ElMessage.success("订单结算成功");
        dialogVisible.value = false;
        const info = res.data;
        if (info.vip) {
          selectedMember.value.coupon = NP.minus(selectedMember.value.coupon, info.couponAmount);
        }
        if (!mobile) {
          // printOrder.value.print({
          //   info: info,
          //   detail: order.value,
          //   member: selectedMember.value,
          // });
        }
        settleAccountsOk();
        loading.value.close();
        loading.value = null;
      })
      .catch(() => {
        loading.value.close();
        loading.value = null;
      });
}

function settleAccountsOk() {
  memberSelect.value.name = null;
  selectedMember.value = null;
  tool.value.vip = false;
  tool.value.editPrice = false;
  clearOrder();
  refresh();
}

async function refresh() {
  goods.value = await posApi.listGoods().then((res) => res.data);
  members.value = await posApi.listMember().then((res) => res.data);
  innerMember.value = members.value.find((e) => e.type === "INNER");
}

function brushVip() {
  if (tool.value.vip) {
    selectedMember.value = null;
    memberSelect.value.name = null;
  } else {
    selectedMember.value = innerMember.value;
    memberSelect.value.name = innerMember.value.name;
  }
  tool.value.vip = !tool.value.vip;
  order.value.forEach((o) => (o.goodsPrice = tool.value.vip ? o.vipPrice : o.salePrice));
}

function editPrice() {
  tool.value.editPrice = !tool.value.editPrice;
  order.value.forEach((o) => (o.oldGoodsPrice = o.goodsPrice));
}

function cancelEditPrice(row) {
  row.goodsPrice = row.oldGoodsPrice;
}

function clearOrder() {
  order.value = [];
}
</script>

<style scoped>
/* ===== 布局 ===== */
.pos-layout {
  display: grid;
  grid-template-columns: 1fr 260px;
  gap: 16px;
  align-items: start;
}
@media (max-width: 768px) {
  .pos-layout {
    grid-template-columns: 1fr;
    grid-template-rows: auto auto;
  }
  .pos-sidebar {
    order: -1;
  }
}

.pos-main {
  display: flex;
  flex-direction: column;
  gap: 14px;
}
.pos-sidebar {
  display: flex;
  flex-direction: column;
  gap: 12px;
  position: sticky;
  top: 16px;
}

/* ===== 卡片 ===== */
.pos-card {
  background: #ffffff;
  border: 1px solid #e8e8e8;
  border-radius: 12px;
  padding: 16px;
}

/* ===== 搜索区 ===== */
.search-card {
  padding: 16px;
}
.search-row {
  display: flex;
  gap: 12px;
  align-items: stretch;
}
.search-inputs {
  flex: 1;
  display: flex;
  flex-direction: column;
  gap: 10px;
}
.search-field {
  display: flex;
  align-items: center;
  gap: 10px;
  height: 48px;
  background: #f7f8fa;
  border: 1px solid #ebebeb;
  border-radius: 8px;
  padding: 0 12px;
  transition: border-color 0.15s;
}
.search-field:focus-within {
  border-color: #1D9E75;
  background: #fff;
}
.search-icon {
  width: 17px;
  height: 17px;
  color: #aaa;
  flex-shrink: 0;
}
.search-autocomplete {
  flex: 1;
}
.search-autocomplete :deep(.el-input__wrapper) {
  background: transparent;
  box-shadow: none !important;
  padding: 0;
}
.search-autocomplete :deep(.el-input__inner) {
  font-size: 15px;
  height: 46px;
  line-height: 46px;
  color: #1a1a1a;
}
.search-autocomplete :deep(.el-input__inner::placeholder) {
  color: #bbb;
}

.suggest-item {
  display: flex;
  flex-direction: column;
  padding: 4px 0;
  gap: 2px;
}
.suggest-barcode {
  font-size: 12px;
  color: #999;
  font-family: monospace;
}
.suggest-name {
  font-size: 14px;
  color: #333;
}

.member-badge {
  display: inline-flex;
  align-items: center;
  gap: 4px;
  background: #e6f7f1;
  color: #0F6E56;
  font-size: 12px;
  padding: 3px 10px;
  border-radius: 20px;
  white-space: nowrap;
}

/* ===== 收款按钮 ===== */
.checkout-btn {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 3px;
  min-width: 96px;
  background: #1D9E75;
  border: none;
  border-radius: 10px;
  cursor: pointer;
  transition: background 0.15s, transform 0.1s;
  padding: 0 16px;
}
.checkout-btn:hover {
  background: #0F6E56;
}
.checkout-btn:active {
  transform: scale(0.97);
}
.checkout-main {
  font-size: 18px;
  font-weight: 600;
  color: #fff;
}
.checkout-hint {
  font-size: 11px;
  color: rgba(255, 255, 255, 0.65);
}

/* ===== 订单汇总 ===== */
.order-card {
  padding: 0;
  overflow: hidden;
}
.order-summary {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 14px 16px;
  border-bottom: 1px solid #f0f0f0;
  background: #fafafa;
}
.summary-count {
  font-size: 13px;
  color: #666;
}
.summary-count strong {
  color: #1a1a1a;
  font-weight: 600;
}
.summary-amounts {
  display: flex;
  align-items: center;
  gap: 12px;
}
.amount-item {
  display: flex;
  flex-direction: column;
  align-items: flex-end;
  gap: 1px;
}
.amount-label {
  font-size: 11px;
  color: #aaa;
}
.amount-val {
  font-size: 14px;
  font-weight: 500;
  color: #1a1a1a;
}
.amount-val.discount {
  color: #1D9E75;
}
.amount-val.pay {
  font-size: 18px;
  font-weight: 700;
  color: #1D9E75;
}
.amount-divider {
  width: 1px;
  height: 28px;
  background: #eee;
}

/* ===== 表格 ===== */
.pos-table {
  width: 100%;
}
.pos-table :deep(.el-table__header-wrapper th) {
  background: #f9f9f9;
  color: #888;
  font-weight: 500;
  font-size: 12px;
  padding: 10px 0;
  border-bottom: 1px solid #efefef;
}
.pos-table :deep(.el-table__row td) {
  padding: 10px 0;
  border-bottom: 1px solid #f5f5f5;
}
.pos-table :deep(.el-table__row:last-child td) {
  border-bottom: none;
}
.pos-table :deep(.el-table__row:hover td) {
  background: #f6fdf9 !important;
}
.pos-table :deep(.el-table__empty-text) {
  color: #bbb;
  font-size: 14px;
  padding: 48px 0;
}

.barcode-text {
  font-size: 12px;
  color: #999;
  font-family: monospace;
}
.goods-name {
  font-size: 14px;
  font-weight: 500;
  color: #1a1a1a;
}
.price-origin {
  font-size: 13px;
  color: #bbb;
  text-decoration: line-through;
}
.price-vip {
  font-size: 13px;
  color: #1D9E75;
  font-weight: 500;
}
.price-coupon {
  font-size: 13px;
  color: #f59e0b;
}
.price-pay {
  font-size: 14px;
  color: #1D9E75;
  font-weight: 600;
}
.price-subtotal {
  font-size: 14px;
  font-weight: 600;
  color: #1a1a1a;
}

/* ===== 数量控制 ===== */
.qty-ctrl {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 4px;
}
.qty-btn {
  width: 24px;
  height: 24px;
  border-radius: 50%;
  border: 1px solid #ddd;
  background: #fff;
  cursor: pointer;
  font-size: 15px;
  line-height: 1;
  color: #555;
  display: flex;
  align-items: center;
  justify-content: center;
  transition: all 0.1s;
  flex-shrink: 0;
}
.qty-btn:hover {
  background: #1D9E75;
  border-color: #1D9E75;
  color: #fff;
}
.qty-input {
  width: 40px;
}
.qty-input :deep(.el-input__wrapper) {
  padding: 0 4px;
  box-shadow: none !important;
  border: 1px solid #eee;
  border-radius: 4px;
}
.qty-input :deep(.el-input__inner) {
  text-align: center;
  font-weight: 500;
  font-size: 14px;
  height: 28px;
}

/* ===== 改价格 ===== */
.edit-price-wrap {
  display: flex;
  align-items: center;
  gap: 4px;
  justify-content: center;
}
.edit-price-input {
  width: 64px;
}
.edit-price-input :deep(.el-input__wrapper) {
  padding: 0 6px;
  box-shadow: none !important;
  border: 1px solid #1D9E75;
  border-radius: 4px;
}
.edit-price-input :deep(.el-input__inner) {
  text-align: center;
  font-size: 13px;
  height: 26px;
  color: #1D9E75;
}
.reset-btn {
  width: 22px;
  height: 22px;
  border: 1px solid #ddd;
  border-radius: 4px;
  background: #fff;
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
  color: #999;
  transition: all 0.1s;
  flex-shrink: 0;
}
.reset-btn:hover {
  border-color: #1D9E75;
  color: #1D9E75;
}

/* ===== 侧边栏 ===== */
.sidebar-section-title {
  font-size: 11px;
  font-weight: 500;
  color: #bbb;
  text-transform: uppercase;
  letter-spacing: 0.06em;
  margin-bottom: 10px;
}
.action-grid {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 8px;
}
.action-btn {
  height: 44px;
  border: 1px solid #e8e8e8;
  border-radius: 8px;
  background: #fff;
  cursor: pointer;
  font-size: 13px;
  color: #333;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 5px;
  transition: all 0.15s;
  font-family: inherit;
}
.action-btn:hover {
  background: #f5f5f5;
  border-color: #ccc;
}
.action-btn.active {
  background: #e6f7f1;
  border-color: #1D9E75;
  color: #0F6E56;
}
.action-btn.danger {
  color: #c0392b;
}
.action-btn.danger:hover {
  background: #fef2f2;
  border-color: #fca5a5;
}

/* ===== 结算明细卡片 ===== */
.detail-card {
  background: #fafafa;
}
.detail-rows {
  display: flex;
  flex-direction: column;
  gap: 8px;
}
.detail-row {
  display: flex;
  justify-content: space-between;
  align-items: center;
  font-size: 13px;
}
.detail-label {
  color: #888;
}
.detail-val {
  font-weight: 500;
  color: #1a1a1a;
}
.detail-val.green {
  color: #1D9E75;
}
.total-row {
  border-top: 1px solid #e8e8e8;
  padding-top: 10px;
  margin-top: 4px;
}
.total-row .detail-label {
  font-size: 14px;
  font-weight: 500;
  color: #333;
}
.detail-val.total {
  font-size: 20px;
  font-weight: 700;
  color: #1D9E75;
}

/* ===== 确认收款按钮 ===== */
.confirm-btn {
  width: 100%;
  height: 50px;
  background: #1D9E75;
  border: none;
  border-radius: 10px;
  color: #fff;
  font-size: 16px;
  font-weight: 600;
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  transition: background 0.15s, transform 0.1s;
  font-family: inherit;
}
.confirm-btn:hover {
  background: #0F6E56;
}
.confirm-btn:active {
  transform: scale(0.98);
}
.shortcut-hint {
  text-align: center;
  font-size: 11px;
  color: #ccc;
}

/* ===== 弹窗 ===== */
.checkout-dialog :deep(.el-dialog__header) {
  padding: 20px 24px 12px;
  border-bottom: 1px solid #f0f0f0;
  margin: 0;
}
.checkout-dialog :deep(.el-dialog__title) {
  font-size: 16px;
  font-weight: 600;
  color: #1a1a1a;
}
.checkout-dialog :deep(.el-dialog__body) {
  padding: 0;
}
.checkout-dialog :deep(.el-dialog__footer) {
  padding: 12px 24px 20px;
  border-top: 1px solid #f0f0f0;
}

.dialog-content {
  padding: 0;
}
.dialog-goods-list {
  padding: 16px 24px;
}
.dialog-list-header {
  display: grid;
  grid-template-columns: 1fr 70px 70px 80px;
  gap: 8px;
  font-size: 12px;
  color: #aaa;
  font-weight: 500;
  padding-bottom: 10px;
  border-bottom: 1px solid #f0f0f0;
  margin-bottom: 8px;
}
.dialog-goods-row {
  display: grid;
  grid-template-columns: 1fr 70px 70px 80px;
  gap: 8px;
  align-items: center;
  padding: 8px 0;
  border-bottom: 1px solid #f9f9f9;
  font-size: 13px;
}
.dialog-goods-row:last-child {
  border-bottom: none;
}
.dialog-goods-main {
  display: flex;
  flex-direction: column;
  gap: 2px;
}
.dialog-goods-name {
  font-size: 14px;
  font-weight: 500;
  color: #1a1a1a;
}
.dialog-goods-qty {
  font-size: 12px;
  color: #aaa;
}
.dialog-price-origin {
  color: #bbb;
  font-size: 13px;
  text-align: center;
  text-decoration: line-through;
}
.dialog-price-now {
  color: #1D9E75;
  font-weight: 500;
  text-align: center;
}
.dialog-price-sub {
  font-weight: 600;
  color: #1a1a1a;
  text-align: right;
}

.dialog-totals {
  background: #fafafa;
  padding: 16px 24px;
  display: flex;
  flex-direction: column;
  gap: 8px;
  border-top: 1px solid #f0f0f0;
}
.dialog-total-row {
  display: flex;
  justify-content: space-between;
  font-size: 13px;
  color: #666;
}
.dialog-total-row span:last-child {
  font-weight: 500;
  color: #1a1a1a;
}
.dialog-total-row .green {
  color: #1D9E75;
}
.dialog-total-row.final {
  border-top: 1px solid #eee;
  padding-top: 12px;
  margin-top: 4px;
}
.dialog-total-row.final span:first-child {
  font-size: 15px;
  font-weight: 600;
  color: #1a1a1a;
}
.final-amount {
  font-size: 22px !important;
  font-weight: 700 !important;
  color: #1D9E75 !important;
}

.dialog-footer {
  display: flex;
  justify-content: flex-end;
  align-items: center;
  gap: 10px;
}
.dialog-confirm-btn {
  width: auto;
  height: 40px;
  padding: 0 24px;
  font-size: 14px;
  border-radius: 8px;
}
</style>