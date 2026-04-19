package com.example.service;

import cn.hutool.core.collection.CollectionUtil;
import cn.hutool.core.date.DateUtil;
import cn.hutool.core.util.ObjectUtil;
import com.example.entity.Dish;
import com.example.entity.DishItem;
import com.example.mapper.DishItemMapper;
import com.example.mapper.DishMapper;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 学生点单业务层方法
 */
@Service
public class DishItemService {

    @Resource
    private DishItemMapper dishItemMapper;
    @Resource
    private DishMapper dishMapper;

    public void add(DishItem dishItem) {
        // 查询一下我的点单里面有没有点过该菜
        List<DishItem> list = dishItemMapper.selectAll(dishItem);
        if (CollectionUtil.isNotEmpty(list)) {
            // 说明用户点单里面点过该菜，累加一下数量
            DishItem dbDishItem = list.get(0);
            dbDishItem.setNum(dbDishItem.getNum() + dishItem.getNum());
            dishItemMapper.updateById(dbDishItem);
        } else {
            // 说明用户点单里面没有点过该菜，创建一个点单
            dishItemMapper.insert(dishItem);
        }
        // 扣除菜品数量
        Dish dish = dishMapper.selectById(dishItem.getDishId());
        dish.setNum(dish.getNum() - dishItem.getNum());
        dishMapper.updateById(dish);
    }

    public void updateById(DishItem dishItem) {
        dishItemMapper.updateById(dishItem);
    }

    public void deleteById(Integer id) {
        DishItem dishItem = dishItemMapper.selectById(id);
        dishItemMapper.deleteById(id);
        Dish dish = dishMapper.selectById(dishItem.getDishId());
        if (ObjectUtil.isNotEmpty(dish)) {
            dish.setNum(dish.getNum() + dishItem.getNum());
            dishMapper.updateById(dish);
        }
    }

    public void deleteBatch(List<Integer> ids) {
        for (Integer id : ids) {
            dishItemMapper.deleteById(id);
        }
    }

    public DishItem selectById(Integer id) {
        return dishItemMapper.selectById(id);
    }

    public List<DishItem> selectAll(DishItem dishItem) {
        List<DishItem> list = dishItemMapper.selectAll(dishItem);
        for (DishItem item : list) {
            Dish dish = dishMapper.selectById(item.getDishId());
            if (ObjectUtil.isNotNull(dish)) {
                item.setDish(dish);
            }
        }
        return list;
    }

    public PageInfo<DishItem> selectPage(DishItem dishItem, Integer pageNum, Integer pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        List<DishItem> list = selectAll(dishItem);
        return PageInfo.of(list);
    }

}
