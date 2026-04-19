<template>
  <div style="width: 60%; margin: 20px auto; min-height: 800px">
    <div style="display: flex; grid-gap: 10px">
      <div class="card" style="flex: 1">
        <img :src="data.dishData.img" alt="" style="width: 100%; height: 300px; border-radius: 5px">
        <div style="margin-top: 10px; display: flex; grid-gap: 10px">
          <el-image style="width: 80px; height: 80px; border-radius: 5px; display: block" v-if="data.dishData.img1"
                    :src="data.dishData.img1" :preview-src-list="[data.dishData.img1]" preview-teleported></el-image>
          <el-image style="width: 80px; height: 80px; border-radius: 5px; display: block" v-if="data.dishData.img2"
                    :src="data.dishData.img2" :preview-src-list="[data.dishData.img2]" preview-teleported></el-image>
          <el-image style="width: 80px; height: 80px; border-radius: 5px; display: block" v-if="data.dishData.img3"
                    :src="data.dishData.img3" :preview-src-list="[data.dishData.img3]" preview-teleported></el-image>
          <el-image style="width: 80px; height: 80px; border-radius: 5px; display: block" v-if="data.dishData.img4"
                    :src="data.dishData.img4" :preview-src-list="[data.dishData.img4]" preview-teleported></el-image>
        </div>
      </div>
      <div class="card" style="flex: 1; padding: 10px 20px">
        <div style="font-size: 24px">{{data.dishData.name}}</div>
        <div style="margin-top: 10px">
          <strong style="color: red"><span style="font-size: 25px">￥{{data.dishData.price}}</span> / 份</strong>
          <span style="margin-left: 30px">剩余：{{data.dishData.num}}份</span>
        </div>
        <div style="margin-top: 10px">
          所属分类：<el-tag type="info">{{data.dishData.categoryName}}</el-tag>
        </div>
        <div style="margin-top: 20px; line-height: 30px; height: 120px" class="line4">菜品描述：{{data.dishData.content}}</div>
        <div style="margin-top: 30px; display: flex; align-items: center; justify-content: center" v-if="data.user.role === 'STUDENT'">
          <img @click="praise" v-if="data.isPraise" src="@/assets/imgs/点赞-active.png" alt="" style="width: 25px; height: 25px; cursor: pointer">
          <img @click="praise" v-else src="@/assets/imgs/点赞.png" alt="" style="width: 25px; height: 25px; cursor: pointer">
          <div v-if="data.isPraise" style="margin-left: 5px; font-size: 24px; color: #d81e06">{{ data.praiseNum }}</div>
          <div v-else style="margin-left: 5px; font-size: 24px">{{ data.praiseNum }}</div>
          <img @click="collect" v-if="data.isCollect" src="@/assets/imgs/收藏-active.png" alt="" style="width: 25px; height: 25px; cursor: pointer; margin-left: 30px">
          <img @click="collect" v-else src="@/assets/imgs/收藏.png" alt="" style="width: 25px; height: 25px; cursor: pointer; margin-left: 30px">
          <div v-if="data.isCollect" style="margin-left: 5px; font-size: 24px; color: #d81e06">{{ data.collectNum }}</div>
          <div v-else style="margin-left: 5px; font-size: 24px">{{ data.collectNum }}</div>
        </div>
        <div style="margin-top: 30px; text-align: center">
          <el-button type="info" style="padding: 20px 50px" @click="myLike" :disabled="data.user.role === 'ADMIN'">我想吃</el-button>
        </div>
      </div>
    </div>
    <div class="card" style="margin-top: 10px">
      <div style="font-size: 18px; height: 40px; line-height: 40px; border-bottom: 1px solid #cccccc">菜品评价（{{ data.ordersItemData.length }}）</div>
      <div v-for="item in data.ordersItemData" style="margin-top: 20px; display: flex; grid-gap: 10px; align-items: center">
        <img :src="item.studentAvatar" alt="" style="width: 40px; height: 40px; border-radius: 50%">
        <div style="width: 80px">{{ item.studentName }}</div>
        <div style="flex: 1">
          <el-rate v-model="item.score" disabled="" show-score text-color="#ff9900" score-template="{value} 分"/>
          <div style="color: #666666; line-height: 25px">{{ item.comment }}</div>
        </div>
        <div style="width: 150px; color: #666666">{{ item.time }}</div>
      </div>
    </div>
    <el-dialog title="点单数量" v-model="data.formVisible" width="40%" destroy-on-close>
      <el-form ref="form" :model="data.form" label-width="70px" style="padding: 20px">
        <el-form-item prop="num" label="份数">
          <el-input-number v-model="data.form.num" :min="1" :max="data.dishData.num"/>
        </el-form-item>
      </el-form>
      <template #footer>
        <span class="dialog-footer">
          <el-button @click="data.formVisible = false">取 消</el-button>
          <el-button type="primary" @click="saveLike">确 定</el-button>
        </span>
      </template>
    </el-dialog>
  </div>
</template>
<script setup>
import {reactive} from "vue";
import {ElMessage} from "element-plus";
import request from "@/utils/request.js";
import router from "@/router/index.js";

const data = reactive({
  user: JSON.parse(localStorage.getItem('xm-user') || '{}'),
  dishId: router.currentRoute.value.query.id,
  dishData: {},
  praiseNum: 0,
  isPraise: false,
  collectNum: 0,
  isCollect: false,
  form: {},
  formVisible: false,
  ordersItemData: [],
})

const loadOrdersItem = () => {
  request.get('/ordersItem/selectAll', {
    params: {
      dishId: data.dishId
    }
  }).then(res => {
    if (res.code === '200') {
      data.ordersItemData = res.data.filter(v => v.comment && v.score)
    } else {
      ElMessage.error(res.msg)
    }
  })
}
loadOrdersItem()
const myLike = () => {
  data.form.dishId = data.dishId
  data.form.studentId = data.user.id
  data.form.num = 1
  data.formVisible = true
}
const saveLike = () => {
  request.post('/dishItem/add', data.form).then(res => {
    if (res.code === '200') {
      ElMessage.success('点单成功')
      data.formVisible = false
      loadDish()
    } else {
      ElMessage.error(res.msg)
    }
  })
}
const praise = () => {
  request.post('/praise/add', {
    dishId: data.dishId,
  }).then(res => {
    if (res.code === '200') {
      ElMessage.success('操作成功')
      // 重新获取该菜品点餐数
      loadPraiseNum()
    } else {
      ElMessage.error(res.msg)
    }
  })
}
const collect = () => {
  request.post('/collect/add', {
    dishId: data.dishId,
  }).then(res => {
    if (res.code === '200') {
      ElMessage.success('操作成功')
      // 重新获取该菜品收藏数
      loadCollectNum()
    } else {
      ElMessage.error(res.msg)
    }
  })
}
// 获取该菜品点赞数量
const loadPraiseNum = () => {
  request.get('/praise/selectAll', {
    params: {
      dishId: data.dishId
    }
  }).then(res => {
    if (res.code === '200') {
      data.praiseNum = res.data.length
      // 找出有没有当前登录用户点过的赞
      if (data.user.role === 'STUDENT') {
        let arr = res.data.filter(v => v.studentId === data.user.id)
        if (arr && arr.length) {
          data.isPraise = true
        } else {
          data.isPraise = false
        }
      }
    } else {
      ElMessage.error(res.msg)
    }
  })
}
const loadCollectNum = () => {
  request.get('/collect/selectAll', {
    params: {
      dishId: data.dishId
    }
  }).then(res => {
    if (res.code === '200') {
      data.collectNum = res.data.length
      // 找出有没有当前登录用户收藏的数据
      if (data.user.role === 'STUDENT') {
        let arr = res.data.filter(v => v.studentId === data.user.id)
        if (arr && arr.length) {
          data.isCollect = true
        } else {
          data.isCollect = false
        }
      }
    } else {
      ElMessage.error(res.msg)
    }
  })
}
loadPraiseNum()
loadCollectNum()
const loadDish = () => {
  request.get('/dish/selectById/' + data.dishId).then(res => {
    if (res.code === '200') {
      data.dishData = res.data
    } else {
      ElMessage.error(res.msg)
    }
  })
}
loadDish()
// 更新一波浏览记录
const changeHistory = () => {
  if (!data.user || !data.user.name) {
    return
  }
  request.post('/history/add', {
    dishId: data.dishId
  }).then(res => {
    if (res.code !== '200') {
      ElMessage.error(res.msg)
    }
  })
}
changeHistory()
</script>