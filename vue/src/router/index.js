import { createRouter, createWebHistory } from 'vue-router'

const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),
  routes: [
    { path: '/', redirect: '/front/home' },
    {
      path: '/manager',
      component: () => import('@/views/Manager.vue'),
      children: [
        { path: 'home', meta: { name: '系统首页' }, component: () => import('@/views/manager/Home.vue'),  },
        { path: 'admin', meta: { name: '管理员信息' }, component: () => import('@/views/manager/Admin.vue'), },
        { path: 'business', meta: { name: '商户信息' }, component: () => import('@/views/manager/Business.vue'), },
        { path: 'notice', meta: { name: '系统公告' }, component: () => import('@/views/manager/Notice.vue'), },
        { path: 'person', meta: { name: '个人资料' }, component: () => import('@/views/manager/Person.vue'), },
        { path: 'password', meta: { name: '修改密码' }, component: () => import('@/views/manager/Password.vue'), },
        { path: 'student', meta: { name: '学生信息' }, component: () => import('@/views/manager/Student.vue'), },
        { path: 'category', meta: { name: '菜品分类' }, component: () => import('@/views/manager/Category.vue'), },
        { path: 'dish', meta: { name: '菜品管理' }, component: () => import('@/views/manager/Dish.vue'), },
        { path: 'sideshow', meta: { name: '轮播图管理' }, component: () => import('@/views/manager/Sideshow.vue'), },
        { path: 'history', meta: { name: '浏览记录' }, component: () => import('@/views/manager/History.vue'), },
        { path: 'praise', meta: { name: '点赞管理' }, component: () => import('@/views/manager/Praise.vue'), },
        { path: 'collect', meta: { name: '收藏管理' }, component: () => import('@/views/manager/Collect.vue'), },
        { path: 'feedback', meta: { name: '反馈建议' }, component: () => import('@/views/manager/Feedback.vue'), },
        { path: 'information', meta: { name: '资讯管理' }, component: () => import('@/views/manager/Information.vue'), },
        { path: 'dishItem', meta: { name: '学生点单' }, component: () => import('@/views/manager/DishItem.vue'), },
        { path: 'orders', meta: { name: '订单管理' }, component: () => import('@/views/manager/Orders.vue'), },
        { path: 'comment', meta: { name: '评价管理' }, component: () => import('@/views/manager/Comment.vue'), },
        { path: 'aiService', meta: { name: 'AI客服' }, component: () => import('@/views/manager/AiCustomerService.vue'), },
      ]
    },
    {
      path: '/front',
      component: () => import('@/views/Front.vue'),
      children: [
        { path: 'home', component: () => import('@/views/front/Home.vue'),  },
        { path: 'person', component: () => import('@/views/front/Person.vue'),  },
        { path: 'password', component: () => import('@/views/front/Password.vue'),  },
        { path: 'notice', component: () => import('@/views/front/Notice.vue'),  },
        { path: 'dishDetail', component: () => import('@/views/front/DishDetail.vue'),  },
        { path: 'history', component: () => import('@/views/front/History.vue'),  },
        { path: 'praise', component: () => import('@/views/front/Praise.vue'),  },
        { path: 'collect', component: () => import('@/views/front/Collect.vue'),  },
        { path: 'feedback', component: () => import('@/views/front/Feedback.vue'),  },
        { path: 'myFeedback', component: () => import('@/views/front/MyFeedback.vue'),  },
        { path: 'information', component: () => import('@/views/front/Information.vue'),  },
        { path: 'informationDetail', component: () => import('@/views/front/InformationDetail.vue'),  },
        { path: 'dishItem', component: () => import('@/views/front/DishItem.vue'),  },
        { path: 'orders', component: () => import('@/views/front/Orders.vue'),  },
        { path: 'search', component: () => import('@/views/front/Search.vue'),  },
        { path: 'aiService', component: () => import('@/views/front/AiCustomerService.vue'),  },
      ]
    },
    { path: '/login', component: () => import('@/views/Login.vue') },
    { path: '/register', component: () => import('@/views/Register.vue') },
    { path: '/404', component: () => import('@/views/404.vue') },
    { path: '/:pathMatch(.*)', redirect: '/404' }
  ]
})

export default router
