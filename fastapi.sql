create table user
(
    user_id     int auto_increment                 not null comment '用户ID'
        primary key
        unique,
    user_name   varchar(50)                        not null comment '用户名',
    sex         int                                null comment '性别',
    avatar      varchar(255)                       null comment '头像',
    password    varchar(255)                       not null comment '密码',
    create_time datetime default current_timestamp not null comment '创建时间'
) comment '用户';

insert into user (user_id, user_name, sex, avatar, password)
values (1, 'admin', 0, null, '$2b$12$29ZpaIFPTAkU.hiORz4N8uLWtGmVrx5yYMfBuzPdS3k2q494o3DSS');

create table if not exists role
(
    role_id     int auto_increment                 not null comment '角色ID'
        primary key
        unique,
    role_name   varchar(255)                       not null comment '角色名称',
    role_sort   int                                not null comment '显示排序',
    create_time datetime default current_timestamp null comment '创建时间'
) comment '角色';

create table if not exists user_role
(
    user_id int not null comment '用户ID',
    role_id int not null comment '角色ID'
) comment '用户和角色关联';

-- 初始角色数据
insert into role (role_id, role_name, role_sort)
values (1, '超级管理员', 1),
       (2, '普通用户', 2);

-- 初始关联数据: admin用户(ID=1) 关联 超级管理员角色(ID=1)
-- (admin是"用户功能初始化"章节直接用SQL插入的, 没走注册流程, 所以手动补一条关联)
insert into user_role (user_id, role_id)
values (1, 1);

create table if not exists role_menu
(
    role_id int not null comment '角色ID',
    menu_id int not null comment '菜单ID'
) comment '角色菜单关联';

insert into role_menu (role_id, menu_id)
values  (1, 1),
        (1, 2),
        (1, 3),
        (1, 4);

create table if not exists menu
(
    menu_id     int auto_increment                 not null comment '菜单ID'
        primary key
        unique,
    menu_name   varchar(100)                       not null comment '菜单名称',
    parent_id   int      default 0                 null comment '父菜单ID',
    menu_sort   int                                not null comment '菜单排序',
    path        varchar(255)                       null comment '路由地址',
    component   varchar(255)                       null comment '组件路径',
    menu_type   varchar(10)                        not null comment '菜单类型(M目录 C菜单)',
    icon        varchar(100)                       null comment '菜单图标',
    create_time datetime default current_timestamp null comment '创建时间'
) comment '菜单';

insert into menu (menu_id, menu_name, parent_id, menu_sort, path, component, menu_type, icon)
values (1, '系统管理', 0, 1, 'system', null, 'M', '系统管理'),
       (2, '用户管理', 1, 2, 'user', 'system/user/index', 'C', '用户管理'),
       (3, '角色管理', 1, 3, 'role', 'system/role/index', 'C', '角色管理'),
       (4, '菜单管理', 1, 4, 'menu', 'system/menu/index', 'C', '菜单管理');