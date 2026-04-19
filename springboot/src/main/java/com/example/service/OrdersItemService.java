package com.example.service;

import cn.hutool.core.date.DateUtil;
import cn.hutool.core.util.ObjectUtil;
import com.example.entity.Dish;
import com.example.entity.OrdersItem;
import com.example.mapper.DishMapper;
import com.example.mapper.OrdersItemMapper;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 订单明细业务层方法
 */
@Service
public class OrdersItemService {

    @Resource
    private OrdersItemMapper ordersItemMapper;
    @Resource
    private DishMapper dishMapper;

    public void add(OrdersItem ordersItem) {
        ordersItemMapper.insert(ordersItem);
    }

    public void updateById(OrdersItem ordersItem) {
        ordersItem.setTime(DateUtil.now());
        ordersItemMapper.updateById(ordersItem);
    }

    public void deleteById(Integer id) {
        ordersItemMapper.deleteById(id);
    }

    public void deleteBatch(List<Integer> ids) {
        for (Integer id : ids) {
            ordersItemMapper.deleteById(id);
        }
    }

    public OrdersItem selectById(Integer id) {
        return ordersItemMapper.selectById(id);
    }

    public List<OrdersItem> selectAll(OrdersItem ordersItem) {
        List<OrdersItem> list = ordersItemMapper.selectAll(ordersItem);
        for (OrdersItem item : list) {
            Dish dish = dishMapper.selectById(item.getDishId());
            if (ObjectUtil.isNotNull(dish)) {
                item.setDish(dish);
            }
        }
        return list;
    }

    public PageInfo<OrdersItem> selectPage(OrdersItem ordersItem, Integer pageNum, Integer pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        List<OrdersItem> list = selectAll(ordersItem);
        return PageInfo.of(list);
    }

}
