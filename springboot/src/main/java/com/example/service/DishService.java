package com.example.service;

import cn.hutool.core.util.ObjectUtil;
import com.example.entity.Category;
import com.example.entity.Dish;
import com.example.mapper.CategoryMapper;
import com.example.mapper.DishMapper;
import com.example.mapper.HistoryMapper;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * 菜品信息业务层方法
 */
@Service
public class DishService {

    @Resource
    private DishMapper dishMapper;
    @Resource
    private CategoryMapper categoryMapper;
    @Resource
    private HistoryMapper historyMapper;

    public void add(Dish dish) {
        dish.setStatus("上架");
        dishMapper.insert(dish);
    }

    public void updateById(Dish dish) {
        dishMapper.updateById(dish);
    }

    @Transactional(rollbackFor = Exception.class)
    public void deleteById(Integer id) {
        dishMapper.deleteById(id);
        // 删除该菜品的所有浏览记录
        historyMapper.deleteByDishId(id);
    }

    public void deleteBatch(List<Integer> ids) {
        for (Integer id : ids) {
            dishMapper.deleteById(id);
        }
    }

    public Dish selectById(Integer id) {
        Dish dish = dishMapper.selectById(id);
        Category category = categoryMapper.selectById(dish.getCategoryId());
        if (ObjectUtil.isNotNull(category)) {
            dish.setCategoryName(category.getTitle());
        }
        return dish;
    }

    public List<Dish> selectAll(Dish dish) {
        return dishMapper.selectAll(dish);
    }

    public PageInfo<Dish> selectPage(Dish dish, Integer pageNum, Integer pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        List<Dish> list = dishMapper.selectAll(dish);
        return PageInfo.of(list);
    }

    public List<Dish> selectBySalesTop8() {
        return dishMapper.selectBySalesTop8();
    }
}
