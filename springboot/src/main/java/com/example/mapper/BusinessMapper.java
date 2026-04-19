package com.example.mapper;

import com.example.entity.Business;
import org.apache.ibatis.annotations.Select;

import java.util.List;

public interface BusinessMapper {

    int insert(Business business);

    void updateById(Business business);

    void deleteById(Integer id);

    @Select("select * from `business` where id = #{id}")
    Business selectById(Integer id);

    @Select("select * from `business` where username = #{username}")
    Business selectByUsername(String username);

    List<Business> selectAll(Business business);

}
