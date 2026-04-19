<template>
  <div style="width: 75%; margin: 20px auto">
    <div style="display: flex; grid-gap: 20px">
      <div style="flex: 1">
        <el-carousel height="300px" style="border-radius: 5px">
          <el-carousel-item v-for="item in data.sideshowData" :key="item.id">
            <img :src="item.img" alt="" style="height: 300px; width: 100%; border-radius: 5px">
          </el-carousel-item>
        </el-carousel>
      </div>

    </div>
    <!--  分类显示菜品信息区域  -->
    <div style="margin-top: 20px">
      <div style="display: flex; align-items: center; grid-gap: 20px">
        <div style="width: 100px; height: 40px; line-height: 40px; padding-left: 10px; font-size: 18px; border-left: 5px solid #006eff; background: linear-gradient(to right, #cde0f8, white);">菜品分类</div>
        <!--   详细的分类展示    -->
        <div style="flex: 1">
          <el-button :type="data.categoryId === null ? 'primary' : ''" @click="changeType(null)">全部</el-button>
          <el-button :type="item.id === data.categoryId ? 'primary' : ''"  @click="changeType(item.id)" v-for="item in data.categoryData">{{ item.title }}</el-button>
        </div>
      </div>
      <div style="margin-top: 20px; display: flex; grid-gap: 40px">
        <!--   菜品     -->
        <div style="flex: 1">
          <el-row :gutter="10">
            <el-col :span="6" v-for="item in data.dishTypeData">
              <div class="front_card">
                <img @click="navTo('/front/dishDetail?id=' + item.id)" :src="item.img" alt="" style="width: 100%; height: 150px; border-top-left-radius: 5px; border-top-right-radius: 5px; cursor: pointer">
                <div style="padding: 10px">
                  <div style="font-size: 18px">{{item.name}}</div>
                  <div style="margin-top: 5px; line-height: 20px; height: 40px; color: #666666; text-align: justify" class="line2">{{item.content}}</div>
                  <div style="margin-top: 5px; display: flex; align-items: center">
                    <div style="width: 60px; font-size: 25px; color: red">￥{{item.price}}</div>
                    <div style="flex: 1; text-align: right">剩余：{{item.num}} 份</div>
                  </div>
                </div>
              </div>
            </el-col>
          </el-row>
        </div>
        <!--   搜索记录     -->
        <div style="width: 200px">
          <div style="color: #c0ae7d; font-size: 18px; font-weight: bold; margin-bottom: 20px">看看大家最近都在搜什么</div>
          <div style="display: flex; grid-gap: 10px; margin-bottom: 10px" v-for="(item, index) in data.searchData">
            <div style="width: 20px">{{ index + 1 }}</div>
            <div style="flex: 1; cursor: pointer" class="line1" @click="navTo('/front/search?name=' + item.name)">{{ item.name }}</div>
            <img src="@/assets/imgs/up.png" alt="" style="width: 20px; height: 15px">
          </div>
        </div>
      </div>
    </div>
    <!--  分类显示菜品信息分页区域  -->
    <div style="margin-top: 20px" v-if="data.total">
      <el-pagination size="small" @current-change="loadDish" background layout="prev, pager, next" :page-size="data.pageSize" v-model:current-page="data.pageNum" :total="data.total" />
    </div>
    <div style="margin-top: 30px; width: 100px; height: 40px; line-height: 40px; padding-left: 10px; font-size: 18px; border-left: 5px solid #006eff; background: linear-gradient(to right, #cde0f8, white);">热门菜品</div>
    <div style="margin-top: 10px">
      <el-row :gutter="20">
        <el-col :span="6" v-for="item in data.dishSalesData" style="margin-bottom: 10px">
          <div class="front_card">
            <img @click="navTo('/front/dishDetail?id=' + item.id)" :src="item.img" alt="" style="width: 100%; height: 200px; border-top-left-radius: 5px; border-top-right-radius: 5px; cursor: pointer">
            <div style="padding: 10px">
              <div style="font-size: 18px">{{item.name}}</div>
              <div style="margin-top: 5px; line-height: 20px; height: 40px; color: #666666; text-align: justify" class="line2">{{item.content}}</div>
              <div style="margin-top: 5px; display: flex; align-items: center">
                <div style="width: 60px; font-size: 25px; color: red">￥{{item.price}}</div>
                <div style="flex: 1; text-align: right">剩余：{{item.num}} 份</div>
              </div>
            </div>
          </div>
        </el-col>
      </el-row>
    </div>
  </div>
</template>
<script setup>
import {reactive} from "vue";
import {ElMessage} from "element-plus";
import request from "@/utils/request.js";

const data = reactive({
  sideshowData: [],
  categoryData: [],
  categoryId: null,
  dishTypeData: [],
  dishSalesData: [],
  pageNum: 1,
  pageSize: 4,
  total: 0,
  searchData: []
})

const loadSearch = () => {
  request.get('/search/selectAll').then(res => {
    if (res.code === '200') {
      data.searchData = res.data
      if (data.searchData.length > 8) {
        data.searchData = data.searchData.slice(0, 8)
      }
    } else {
      ElMessage.error(res.msg)
    }
  })
}
loadSearch()
const loadDishSales = () => {
  request.get('/dish/selectBySalesTop8').then(res => {
    if (res.code === '200') {
      data.dishSalesData = res.data
    } else {
      ElMessage.error(res.msg)
    }
  })
}
loadDishSales()
const loadDish = () => {
  request.get('/dish/selectPage', {
    params: {
      pageNum: data.pageNum,
      pageSize: data.pageSize,
      categoryId: data.categoryId,
      status: '上架'
    }
  }).then(res => {
    if (res.code === '200') {
      data.dishTypeData = res.data.list
      data.total = res.data.total
    } else {
      ElMessage.error(res.msg)
    }
  })
}
loadDish()
const changeType = (id) => {
  data.categoryId = id
  loadDish()
}
const loadCategory = () => {
  request.get('/category/selectAll').then(res => {
    if (res.code === '200') {
      data.categoryData = res.data
    } else {
      ElMessage.error(res.msg)
    }
  })
}
loadCategory()
const loadSideshow = () => {
  request.get('/sideshow/selectAll').then(res => {
    if (res.code === '200') {
      data.sideshowData = res.data
    } else {
      ElMessage.error(res.msg)
    }
  })
}
loadSideshow()
const navTo = (url) => {
  location.href = url
}
</script>