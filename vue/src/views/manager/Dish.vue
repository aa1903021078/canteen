<template>
  <div>
    <div class="card" style="margin-bottom: 5px">
      <el-select v-model="data.categoryId" placeholder="请选择菜品分类" style="width: 240px; margin-right: 10px">
        <el-option v-for="item in data.categoryData" :key="item.id" :label="item.title" :value="item.id"/>
      </el-select>
      <el-input v-model="data.name" prefix-icon="Search" style="width: 240px; margin-right: 10px" placeholder="请输入菜品名称查询"></el-input>
      <el-button type="info" plain @click="load">查询</el-button>
      <el-button type="warning" plain style="margin: 0 10px" @click="reset">重置</el-button>
    </div>
    <div class="card" style="margin-bottom: 5px">
      <el-button type="primary" plain @click="handleAdd">新增</el-button>
      <el-button type="danger" plain @click="delBatch">批量删除</el-button>
    </div>

    <div class="card" style="margin-bottom: 5px">
      <el-table stripe :data="data.tableData" @selection-change="handleSelectionChange" tooltip-effect="dark myDark">
        <el-table-column type="selection" width="55" />
        <el-table-column prop="img" label="菜品图片">
          <template v-slot="scope">
            <el-image style="width: 60px; height: 40px; border-radius: 5px; display: block" v-if="scope.row.img"
                      :src="scope.row.img" :preview-src-list="[scope.row.img]" preview-teleported></el-image>
          </template>
        </el-table-column>
        <el-table-column prop="name" label="菜品名称" />
        <el-table-column prop="content" label="菜品描述" show-overflow-tooltip />
        <el-table-column prop="categoryName" label="所属分类" />
        <el-table-column prop="price" label="价格">
          <template v-slot="scope">
            <span style="color: red">￥{{scope.row.price}}</span>
          </template>
        </el-table-column>
        <el-table-column prop="num" label="份数">
          <template v-slot="scope">
            <span style="color: green">{{scope.row.num}}份</span>
          </template>
        </el-table-column>
        <el-table-column prop="sales" label="销量" />
        <el-table-column prop="img1" label="图片1">
          <template v-slot="scope">
            <el-image style="width: 40px; height: 40px; border-radius: 5px; display: block" v-if="scope.row.img1"
                      :src="scope.row.img1" :preview-src-list="[scope.row.img1]" preview-teleported></el-image>
          </template>
        </el-table-column>
        <el-table-column prop="img2" label="图片2">
          <template v-slot="scope">
            <el-image style="width: 40px; height: 40px; border-radius: 5px; display: block" v-if="scope.row.img2"
                      :src="scope.row.img2" :preview-src-list="[scope.row.img2]" preview-teleported></el-image>
          </template>
        </el-table-column>
        <el-table-column prop="img3" label="图片3">
          <template v-slot="scope">
            <el-image style="width: 40px; height: 40px; border-radius: 5px; display: block" v-if="scope.row.img3"
                      :src="scope.row.img3" :preview-src-list="[scope.row.img3]" preview-teleported></el-image>
          </template>
        </el-table-column>
        <el-table-column prop="img4" label="图片4">
          <template v-slot="scope">
            <el-image style="width: 40px; height: 40px; border-radius: 5px; display: block" v-if="scope.row.img4"
                      :src="scope.row.img4" :preview-src-list="[scope.row.img4]" preview-teleported></el-image>
          </template>
        </el-table-column>
        <el-table-column prop="status" label="上架状态">
          <template v-slot="scope">
            <el-tag v-if="scope.row.status === '上架'" type="success">{{scope.row.status}}</el-tag>
            <el-tag v-if="scope.row.status === '下架'" type="danger">{{scope.row.status}}</el-tag>
          </template>
        </el-table-column>
        <el-table-column label="操作" width="100" fixed="right">
          <template v-slot="scope">
            <el-button type="primary" circle :icon="Edit" @click="handleEdit(scope.row)"></el-button>
            <el-button type="danger" circle :icon="Delete" @click="del(scope.row.id)"></el-button>
          </template>
        </el-table-column>
      </el-table>
    </div>
    <div class="card" v-if="data.total">
      <el-pagination @current-change="load" background layout="prev, pager, next" :page-size="data.pageSize" v-model:current-page="data.pageNum" :total="data.total" />
    </div>

    <el-dialog title="菜品信息" v-model="data.formVisible" width="40%" destroy-on-close>
      <el-form ref="formRef" :rules="data.rules" :model="data.form" label-width="80px" style="padding: 20px">
        <el-form-item prop="name" label="菜品名称">
          <el-input v-model="data.form.name" placeholder="请输入菜品名称"></el-input>
        </el-form-item>
        <el-form-item prop="categoryId" label="菜品分类">
          <el-select v-model="data.form.categoryId" placeholder="请选择菜品分类" style="width: 100%">
            <el-option v-for="item in data.categoryData" :key="item.id" :label="item.title" :value="item.id"/>
          </el-select>
        </el-form-item>
        <el-form-item prop="content" label="菜品描述">
          <el-input type="textarea" :rows="4" v-model="data.form.content" placeholder="请输入菜品描述"></el-input>
        </el-form-item>
        <el-form-item prop="price" label="菜品价格">
          <el-input v-model="data.form.price" placeholder="请输入菜品价格"></el-input>
        </el-form-item>
        <el-form-item prop="num" label="剩余份数">
          <el-input v-model="data.form.num" placeholder="请输入剩余份数"></el-input>
        </el-form-item>
        <el-form-item prop="img" label="菜品封面">
          <el-upload
              :action="baseUrl + '/files/upload'"
              :on-success="handleImgUpload"
              list-type="picture"
          >
            <el-button type="primary">点击上传</el-button>
          </el-upload>
        </el-form-item>
        <el-form-item prop="img1" label="菜品图1">
          <el-upload
              :action="baseUrl + '/files/upload'"
              :on-success="handleImg1Upload"
              list-type="picture"
          >
            <el-button type="primary">点击上传</el-button>
          </el-upload>
        </el-form-item>
        <el-form-item prop="img2" label="菜品图2">
          <el-upload
              :action="baseUrl + '/files/upload'"
              :on-success="handleImg2Upload"
              list-type="picture"
          >
            <el-button type="primary">点击上传</el-button>
          </el-upload>
        </el-form-item>
        <el-form-item prop="img3" label="菜品图3">
          <el-upload
              :action="baseUrl + '/files/upload'"
              :on-success="handleImg3Upload"
              list-type="picture"
          >
            <el-button type="primary">点击上传</el-button>
          </el-upload>
        </el-form-item>
        <el-form-item prop="img4" label="菜品图4">
          <el-upload
              :action="baseUrl + '/files/upload'"
              :on-success="handleImg4Upload"
              list-type="picture"
          >
            <el-button type="primary">点击上传</el-button>
          </el-upload>
        </el-form-item>
        <el-form-item prop="status" label="上架状态">
          <el-radio-group v-model="data.form.status">
            <el-radio-button label="上架" value="上架" />
            <el-radio-button label="下架" value="下架" />
          </el-radio-group>
        </el-form-item>
      </el-form>
      <template #footer>
        <span class="dialog-footer">
          <el-button @click="data.formVisible = false">取 消</el-button>
          <el-button type="primary" @click="save">确 定</el-button>
        </span>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>

import {reactive, ref} from "vue";
import request from "@/utils/request.js";
import {ElMessage, ElMessageBox} from "element-plus";
import {Delete, Edit} from "@element-plus/icons-vue";

const baseUrl = import.meta.env.VITE_BASE_URL
const formRef = ref()
const data = reactive({
  categoryId: null,
  categoryData: [],
  formVisible: false,
  form: {},
  tableData: [],
  pageNum: 1,
  pageSize: 5,
  total: 0,
  name: null,
  ids: [],
  rules: {
    name: [
      { required: true, message: '请输入菜品名称', trigger: 'blur' }
    ],
    categoryId: [
      { required: true, message: '请选择菜品分类', trigger: 'blur' }
    ],
    content: [
      { required: true, message: '请输入菜品描述', trigger: 'blur' }
    ],
    price: [
      { required: true, message: '请输入菜品价格', trigger: 'blur' }
    ],
    img: [
      { required: true, message: '请上传菜品主图', trigger: 'blur' }
    ],
    img1: [
      { required: true, message: '请上传菜品图1', trigger: 'blur' }
    ],
  }
})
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
const load = () => {
  request.get('/dish/selectPage', {
    params: {
      pageNum: data.pageNum,
      pageSize: data.pageSize,
      name: data.name,
      categoryId: data.categoryId,
    }
  }).then(res => {
    if (res.code === '200') {
      data.tableData = res.data?.list || []
      data.total = res.data?.total
    }
  })
}
const handleAdd = () => {
  data.form = {}
  data.formVisible = true
}
const handleEdit = (row) => {
  data.form = JSON.parse(JSON.stringify(row))
  data.formVisible = true
}
const add = () => {
  request.post('/dish/add', data.form).then(res => {
    if (res.code === '200') {
      ElMessage.success('操作成功')
      data.formVisible = false
      load()
    } else {
      ElMessage.error(res.msg)
    }
  })
}

const update = () => {
  request.put('/dish/update', data.form).then(res => {
    if (res.code === '200') {
      ElMessage.success('操作成功')
      data.formVisible = false
      load()
    }
  })
}

const save = () => {
  formRef.value.validate(valid => {
    if (valid) {
      data.form.id ? update() : add()
    }
  })
}

const del = (id) => {
  ElMessageBox.confirm('删除后数据无法恢复，您确定删除吗？', '删除确认', { type: 'warning' }).then(res => {
    request.delete('/dish/delete/' + id).then(res => {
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
const delBatch = () => {
  if (!data.ids.length) {
    ElMessage.warning("请选择数据")
    return
  }
  ElMessageBox.confirm('删除后数据无法恢复，您确定删除吗？', '删除确认', { type: 'warning' }).then(res => {
    request.delete("/dish/delete/batch", {data: data.ids}).then(res => {
      if (res.code === '200') {
        ElMessage.success('操作成功')
        load()
      } else {
        ElMessage.error(res.msg)
      }
    })
  }).catch(err => {
    console.error(err)
  })
}
const handleSelectionChange = (rows) => {
  data.ids = rows.map(v => v.id)
}

const reset = () => {
  data.name = null
  data.categoryId = null
  load()
}
const handleImgUpload = (res) => {
  data.form.img = res.data
}
const handleImg1Upload = (res) => {
  data.form.img1 = res.data
}
const handleImg2Upload = (res) => {
  data.form.img2 = res.data
}
const handleImg3Upload = (res) => {
  data.form.img3 = res.data
}
const handleImg4Upload = (res) => {
  data.form.img4 = res.data
}
load()
</script>
<style>
.myDark {
  width: 30%;
}
</style>