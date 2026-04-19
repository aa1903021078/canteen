<template>
  <div style="width: 70%; margin: 20px auto">
    <div style="font-size: 20px" class="card">我的浏览记录（{{ data.dishData.length }}）</div>
    <div style="margin-top: 10px">
      <el-row :gutter="20">
        <el-col :span="6" v-for="item in data.dishData" style="margin-bottom: 10px">
          <div class="front_card">
            <img @click="navTo('/front/dishDetail?id=' + item.dish.id)" :src="item.dish.img" alt="" style="width: 100%; height: 200px; border-top-left-radius: 5px; border-top-right-radius: 5px; cursor: pointer">
            <div style="padding: 10px">
              <div style="display: flex">
                <div style="flex: 1; font-size: 18px">{{item.dish.name}}</div>
                <div style="width: 50px; text-align: right">
                  <el-button type="danger" plain size="small" @click="del(item.id)">删除</el-button>
                </div>
              </div>
              <div style="margin-top: 5px; line-height: 20px; height: 40px; color: #666666; text-align: justify" class="line2">{{item.dish.content}}</div>
            </div>
          </div>
        </el-col>
      </el-row>
    </div>
    <div style="margin-top: 10px" v-if="data.total">
      <el-pagination @current-change="loadHistory" background layout="total, prev, pager, next" :page-size="data.pageSize" v-model:current-page="data.pageNum" :total="data.total" />
    </div>
  </div>
</template>
<script setup>
import {reactive} from "vue";
import {ElMessage} from "element-plus";
import request from "@/utils/request.js";

const data = reactive({
  dishData: [],
  pageNum: 1,
  pageSize: 8,
  total: 0,
})

const del = (id) => {
  request.delete('/history/delete/' + id).then(res => {
    if (res.code === '200') {
      ElMessage.success('删除成功')
      loadHistory()
    } else {
      ElMessage.error(res.msg)
    }
  })
}
const navTo = (url) => {
  location.href = url
}
const loadHistory = () => {
  request.get('/history/selectPage', {
    params: {
      pageNum: data.pageNum,
      pageSize: data.pageSize,
    }
  }).then(res => {
    if (res.code === '200') {
      data.dishData = res.data.list
      data.total = res.data.total
    } else {
      ElMessage.error(res.msg)
    }
  })
}
loadHistory()
</script>