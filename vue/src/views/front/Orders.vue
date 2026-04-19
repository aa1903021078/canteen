<template>
  <div style="width: 75%; margin: 20px auto">
    <div class="card">
      <el-input v-model="data.orderNo" prefix-icon="Search" style="width: 240px; margin-right: 10px" placeholder="请输入订单编号查询"></el-input>
      <el-button type="info" plain @click="load">查询</el-button>
      <el-button type="warning" plain style="margin: 0 10px" @click="reset">重置</el-button>
    </div>
    <div class="card" style="margin-top: 10px">
      <el-table stripe :data="data.ordersData">
        <el-table-column prop="orderNo" label="订单号" width="150" />
        <el-table-column prop="createTime" label="下单时间" width="180" />
        <el-table-column prop="payTime" label="支付时间" width="180" />
        <el-table-column prop="payNo" label="支付单号" show-overflow-tooltip />
        <el-table-column prop="payType" label="支付方式">
          <template v-slot="scope">
            <el-tag v-if="scope.row.payType === '微信'" type="success">{{ scope.row.payType }}</el-tag>
            <el-tag v-if="scope.row.payType === '支付宝'" type="info">{{ scope.row.payType }}</el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="price" label="订单价格">
          <template v-slot="scope">
            <span style="color: red">￥{{ scope.row.price }}</span>
          </template>
        </el-table-column>
        <el-table-column prop="status" label="订单状态">
          <template v-slot="scope">
            <el-tag v-if="scope.row.status === '待支付'" type="danger">{{ scope.row.status }}</el-tag>
            <el-tag v-if="scope.row.status === '已支付'" type="success">{{ scope.row.status }}</el-tag>
            <el-tag v-if="scope.row.status === '已上餐'" type="primary">{{ scope.row.status }}</el-tag>
            <el-tag v-if="scope.row.status === '已完成'" type="info">{{ scope.row.status }}</el-tag>
          </template>
        </el-table-column>
        <el-table-column label="订单详情">
          <template v-slot="scope">
            <el-tag type="primary" style="cursor: pointer" @click="loadDetail(scope.row.id, scope.row.status)">查看详情</el-tag>
          </template>
        </el-table-column>
        <el-table-column label="操作" width="200" fixed="right">
          <template v-slot="scope">
            <el-button v-if="scope.row.status === '待支付'" type="danger" plain @click="cancel(scope.row.id)">取消订单</el-button>
            <el-button v-if="scope.row.status === '待支付'" type="primary" plain @click="payInit(scope.row)">支付</el-button>
            <el-button v-if="scope.row.status === '已上餐'" type="success" plain @click="changeStatus(scope.row, '已完成')">完成</el-button>
            <el-button v-if="scope.row.status === '已完成'" type="danger" plain @click="del(scope.row.id)">删除</el-button>
            <span v-if="scope.row.status === '已支付'">出餐中……</span>
          </template>
        </el-table-column>
      </el-table>
    </div>
    <div style="margin-top: 20px" v-if="data.total">
      <el-pagination @current-change="load" background layout="total, prev, pager, next" :page-size="data.pageSize" v-model:current-page="data.pageNum" :total="data.total" />
    </div>
    <el-dialog title="订单详情" v-model="data.itemVisible" width="40%" destroy-on-close>
      <el-table stripe :data="data.ordersItemData">
        <el-table-column prop="dish.name" label="菜品名称">
          <template v-slot="scope">
            <a :href="'/front/dishDetail?id=' + scope.row.dishId">{{ scope.row.dish.name }}</a>
          </template>
        </el-table-column>
        <el-table-column prop="dish.img" label="菜品图片">
          <template v-slot="scope">
            <el-image style="width: 60px; height: 40px; border-radius: 5px; display: block" v-if="scope.row.dish.img"
                      :src="scope.row.dish.img" :preview-src-list="[scope.row.dish.img]" preview-teleported></el-image>
          </template>
        </el-table-column>
        <el-table-column prop="dish.price" label="菜品价格">
          <template v-slot="scope">
            <span style="font-weight: bold; color: red">￥{{scope.row.dish.price}}</span>
          </template>
        </el-table-column>
        <el-table-column prop="num" label="菜品份数">
          <template v-slot="scope">
            x{{scope.row.num}}
          </template>
        </el-table-column>
        <el-table-column label="操作" width="150" fixed="right" v-if="data.status === '已完成'">
          <template v-slot="scope">
            <el-button type="success" :disabled="scope.row.comment || scope.row.score" plain @click="commentInit(scope.row)">评价</el-button>
          </template>
        </el-table-column>
      </el-table>
    </el-dialog>
    <el-dialog title="您的菜单" v-model="data.orderVisible" width="25%" destroy-on-close>
      <el-table stripe :data="data.ordersItemData">
        <el-table-column prop="dish.name" label="菜品名称" show-overflow-tooltip>
          <template v-slot="scope">
            <a :href="'/front/dishDetail?id=' + scope.row.dishId">{{ scope.row.dish.name }}</a>
          </template>
        </el-table-column>
        <el-table-column prop="dish.img" label="菜品图片">
          <template v-slot="scope">
            <el-image style="width: 60px; height: 40px; border-radius: 5px; display: block" v-if="scope.row.dish.img"
                      :src="scope.row.dish.img" :preview-src-list="[scope.row.dish.img]" preview-teleported></el-image>
          </template>
        </el-table-column>
        <el-table-column prop="dish.price" label="菜品价格">
          <template v-slot="scope">
            <span style="font-weight: bold; color: red">￥{{scope.row.dish.price}}</span>
          </template>
        </el-table-column>
        <el-table-column prop="num" label="菜品份数">
          <template v-slot="scope">
            x{{scope.row.num}}
          </template>
        </el-table-column>
      </el-table>
      <div style="margin-top: 30px; display: flex; align-items: center">
        <div style="font-size: 16px; margin-right: 20px">支付方式</div>
        <el-radio-group v-model="data.orders.payType">
          <el-radio-button label="支付宝" value="支付宝" />
          <el-radio-button label="微信" value="微信" />
        </el-radio-group>
      </div>
      <div style="margin-top: 50px; display: flex; grid-gap: 20px; align-items: center">
        <div style="flex: 1; text-align: right; font-size: 16px">订单总价：<span style="font-size: 25px; color: red">￥{{ data.orders.price }}</span></div>
        <div style="width: 120px">
          <el-button type="danger" style="padding: 20px 30px" @click="pay">确认支付</el-button>
        </div>
      </div>
    </el-dialog>

    <el-dialog title="评价信息" v-model="data.commentVisible" width="40%" destroy-on-close>
      <el-form ref="form" :model="data.ordersItem" label-width="70px" style="padding: 20px">
        <el-form-item prop="score" label="菜品评分">
          <el-rate v-model="data.ordersItem.score" show-score text-color="#ff9900" score-template="{value} 分"/>
        </el-form-item>
        <el-form-item prop="comment" label="评价内容">
          <el-input type="textarea" :rows="4" v-model="data.ordersItem.comment" placeholder="请输入评价内容"></el-input>
        </el-form-item>
      </el-form>
      <template #footer>
        <span class="dialog-footer">
          <el-button @click="data.commentVisible = false">取 消</el-button>
          <el-button type="primary" @click="comment">确 定</el-button>
        </span>
      </template>
    </el-dialog>
  </div>
</template>
<script setup>
import {reactive} from "vue";
import {ElMessage, ElMessageBox} from "element-plus";
import request from "@/utils/request.js";
import {Delete, Edit} from "@element-plus/icons-vue";

const data = reactive({
  user: JSON.parse(localStorage.getItem('xm-user') || '{}'),
  orderNo: null,
  pageNum: 1,
  pageSize: 5,
  total: 0,
  ordersData: [],
  ordersItemData: [],
  status: null,
  itemVisible: false,
  orderVisible: false,
  totalPrice: 0,
  orders: {},
  ordersItem: {},
  commentVisible: false,
})

const commentInit = (row) => {
  data.ordersItem = JSON.parse(JSON.stringify(row))
  data.commentVisible = true
}
const comment = () => {
  request.put('/ordersItem/update', data.ordersItem).then(res => {
    if (res.code === '200') {
      ElMessage.success('操作成功，感谢您的评价')
      data.commentVisible = false
      data.itemVisible = false
    } else {
      ElMessage.error(res.msg)
    }
  })
}

const changeStatus = (row, status) => {
  data.form = JSON.parse(JSON.stringify(row))
  data.form.status = status
  request.put('/orders/update', data.form).then(res => {
    if (res.code === '200') {
      ElMessage.success('操作成功')
      data.formVisible = false
      load()
    }
  })
}
const pay = () => {
  if (!data.orders.payType) {
    ElMessage.warning('请选择支付方式')
    return
  }
  request.post('/orders/pay', data.orders).then(res => {
    if (res.code === '200') {
      localStorage.setItem('xm-user', JSON.stringify(res.data))
      ElMessage.success('支付成功')
      data.orderVisible = false
      load()
    } else {
      ElMessage.error(res.msg)
    }
  })
}
const payInit = (row) => {
  data.orders = row
  payDetail(row.id,)
}
const cancel = (id) => {
  ElMessageBox.confirm('取消后您需要重新点单，您确定取消吗？', '取消确认', { type: 'warning' }).then(res => {
    request.delete('/orders/delete/' + id).then(res => {
      if (res.code === '200') {
        ElMessage.success("取消成功")
        load()
      } else {
        ElMessage.error(res.msg)
      }
    })
  }).catch(err => {
    console.error(err)
  })
}
const del = (id) => {
  ElMessageBox.confirm('删除后数据无法恢复，您确定删除吗？', '删除确认', { type: 'warning' }).then(res => {
    request.delete('/orders/delete/' + id).then(res => {
      if (res.code === '200') {
        ElMessage.success("删除成功")
        load()
      } else {
        ElMessage.error(res.msg)
      }
    })
  }).catch(err => {
    console.error(err)
  })
}
const loadDetail = (orderId, status) => {
  request.get('/ordersItem/selectAll', {
    params: {
      orderId: orderId
    }
  }).then(res => {
    if (res.code === '200') {
      data.ordersItemData = res.data
      data.status = status
      data.itemVisible = true
    } else {
      ElMessage.error(res.msg)
    }
  })
}
const payDetail = (orderId) => {
  request.get('/ordersItem/selectAll', {
    params: {
      orderId: orderId
    }
  }).then(res => {
    if (res.code === '200') {
      data.ordersItemData = res.data
      data.orderVisible = true
    } else {
      ElMessage.error(res.msg)
    }
  })
}
const load = () => {
  request.get('/orders/selectPage', {
    params: {
      pageNum: data.pageNum,
      pageSize: data.pageSize,
      studentId: data.user.id
    }
  }).then(res => {
    if (res.code === '200') {
      data.ordersData = res.data.list
      data.total = res.data.total
    } else {
      ElMessage.error(res.msg)
    }
  })
}
load()
</script>