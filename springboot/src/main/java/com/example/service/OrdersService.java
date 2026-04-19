package com.example.service;

import cn.hutool.core.date.DateUtil;
import cn.hutool.core.util.RandomUtil;
import com.example.entity.*;
import com.example.exception.CustomException;
import com.example.mapper.DishItemMapper;
import com.example.mapper.OrdersItemMapper;
import com.example.mapper.OrdersMapper;
import com.example.mapper.StudentMapper;
import com.example.utils.TokenUtils;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Date;
import java.util.List;

/**
 * 订单信息业务层方法
 */
@Service
public class OrdersService {

    @Resource
    private OrdersMapper ordersMapper;
    @Resource
    private OrdersItemMapper ordersItemMapper;
    @Resource
    private DishItemMapper dishItemMapper;
    @Resource
    private StudentMapper studentMapper;

    public void add(Orders orders) {
        ordersMapper.insert(orders);
    }

    public void updateById(Orders orders) {
        ordersMapper.updateById(orders);
    }

    public void deleteById(Integer id) {
        ordersMapper.deleteById(id);
        // 同时把订单明细表里的关联数据也删掉
        ordersItemMapper.deleteByOrderId(id);
    }

    public void deleteBatch(List<Integer> ids) {
        for (Integer id : ids) {
            ordersMapper.deleteById(id);
        }
    }

    public Orders selectById(Integer id) {
        return ordersMapper.selectById(id);
    }

    public List<Orders> selectAll(Orders orders) {
        return ordersMapper.selectAll(orders);
    }

    public PageInfo<Orders> selectPage(Orders orders, Integer pageNum, Integer pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        List<Orders> list = ordersMapper.selectAll(orders);
        return PageInfo.of(list);
    }

    @Transactional(rollbackFor = Exception.class)
    public void create(List<DishItem> dishes) {
        Account currentUser = TokenUtils.getCurrentUser();
        // 往订单信息表里初始化数据
        Orders orders = new Orders();
        Double total = 0D;
        for (DishItem dishItem : dishes) {
            Dish dish = dishItem.getDish();
            total += dish.getPrice() * dishItem.getNum();
        }
        orders.setPrice(total);
        // 判断学生账号余额够不够
        Student student = studentMapper.selectById(currentUser.getId());
        if (student.getAccount() < total) {
            throw new CustomException("500", "您的余额不足，请到个人中心充值");
        }
        orders.setStudentId(currentUser.getId());
        orders.setOrderNo(DateUtil.format(new Date(), "yyyyMMddHHmmss"));
        orders.setCreateTime(DateUtil.now());
        orders.setStatus("待支付");
        ordersMapper.insert(orders);

        // 往订单明细表里初始化数据
        for (DishItem dishItem : dishes) {
            OrdersItem ordersItem = new OrdersItem();
            ordersItem.setOrderId(orders.getId());
            ordersItem.setNum(dishItem.getNum());
            ordersItem.setStudentId(dishItem.getStudentId());
            ordersItem.setDishId(dishItem.getDishId());
            ordersItemMapper.insert(ordersItem);
        }

        // 清空我的点单里的数据
        for (DishItem dishItem : dishes) {
            dishItemMapper.deleteById(dishItem.getId());
        }
    }

    @Transactional(rollbackFor = Exception.class)
    public Student pay(Orders orders) {
        Account currentUser = TokenUtils.getCurrentUser();
        // 判断学生账号余额够不够
        Student student = studentMapper.selectById(currentUser.getId());
        if (student.getAccount() < orders.getPrice()) {
            throw new CustomException("500", "您的余额不足，请到个人中心充值");
        }
        // 扣除学生账号里的余额
        student.setAccount(student.getAccount() - orders.getPrice());
        studentMapper.updateById(student);
        // 更新一下订单的支付数据和状态
        orders.setPayTime(DateUtil.now());
        orders.setPayNo(RandomUtil.randomNumbers(30));
        orders.setStatus("已支付");
        ordersMapper.updateById(orders);

        // 生成token
        String token = TokenUtils.createToken(student.getId() + "-" + student.getRole(), student.getPassword());
        student.setToken(token);
        return student;
    }
}
