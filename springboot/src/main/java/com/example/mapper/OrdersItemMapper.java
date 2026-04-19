package com.example.mapper;

import com.example.entity.OrdersItem;
import org.apache.ibatis.annotations.Delete;
import org.apache.ibatis.annotations.Select;

import java.util.List;

public interface OrdersItemMapper {

    int insert(OrdersItem ordersItem);

    void updateById(OrdersItem ordersItem);

    void deleteById(Integer id);

    @Select("select * from `orders_item` where id = #{id}")
    OrdersItem selectById(Integer id);

    List<OrdersItem> selectAll(OrdersItem ordersItem);

    @Delete("delete from orders_item where order_id = #{orderId}")
    void deleteByOrderId(Integer orderId);
}
