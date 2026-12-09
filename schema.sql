-- 해피해피 펫샵 | Supabase SQL Editor에 전체를 붙여 넣고 실행하세요.
-- 이 파일은 새 연습용 프로젝트를 기준으로 합니다.
-- 같은 파일을 다시 실행해도 표·주문을 삭제하지 않고, 예시 상품도 중복되지 않습니다.
begin;

-- 1. 상품: 가격은 원 단위 정수입니다. image_url은 비워도 됩니다.
create table if not exists public.products (
  id text primary key,
  name text not null check (char_length(btrim(name)) between 1 and 100),
  price integer not null check (price between 0 and 100000000),
  description text not null default '',
  image_url text default '',
  is_active boolean not null default true
);

-- 2. 주문: items에는 [{id, name, price, quantity}, ...] 형태로 저장합니다.
-- id와 주문 시각은 생략하면 데이터베이스에서 자동으로 만듭니다.
-- phone은 하이픈 없이 숫자만 저장합니다. 예: 01012345678
create table if not exists public.orders (
  id uuid primary key default gen_random_uuid(),
  customer_name text not null
    check (char_length(btrim(customer_name)) between 1 and 50),
  phone text not null check (phone ~ '^[0-9]{8,15}$'),
  items jsonb not null check (
    case when jsonb_typeof(items) = 'array'
      then jsonb_array_length(items) between 1 and 50
      else false
    end
  ),
  total integer not null check (total between 0 and 1000000000),
  created_at timestamptz not null default now()
);

-- 3. 두 표 모두 RLS를 켭니다.
alter table public.products enable row level security;
alter table public.orders enable row level security;

-- 이번 연습용 두 표의 기존 정책을 정리한 뒤, 아래 두 정책만 만듭니다.
-- 재실행할 때 같은 이름의 정책이 있다는 오류도 방지합니다.
do $$
declare
  policy_row record;
begin
  for policy_row in
    select tablename, policyname
    from pg_policies
    where schemaname = 'public' and tablename in ('products', 'orders')
  loop
    execute format('drop policy %I on public.%I',
      policy_row.policyname, policy_row.tablename);
  end loop;
end $$;

-- RLS 정책과 별도로 표 자체의 접근 권한도 최소화합니다.
-- anon = 로그인하지 않은 손님, authenticated = 로그인한 손님입니다.
revoke all on table public.products, public.orders
  from public, anon, authenticated;
grant usage on schema public to anon, authenticated;
grant select on table public.products to anon, authenticated;
grant insert on table public.orders to anon, authenticated;

-- 상품: 누구나 조회만 가능합니다. 화면에서는 is_active=true만 보여줍니다.
create policy products_read_only
  on public.products for select
  to anon, authenticated
  using (true);

-- 주문: 누구나 추가만 가능합니다.
-- 주문 조회·수정·삭제 정책은 만들지 않습니다.
create policy orders_insert_only
  on public.orders for insert
  to anon, authenticated
  with check (true);

-- 4. 예시 상품 6개. 이미 있는 id는 건너뛰므로 가격·설명 수정도 보존됩니다.
-- 이미지는 index.html과 나란히 놓인 img 폴더의 상대 주소입니다.
-- image_url을 '' 또는 null로 바꾸면 화면에 색 배경과 상품명이 나옵니다.
insert into public.products
  (id, name, price, description, image_url, is_active)
values
  ('dog-bowl', '초록 세라믹 식기', 18000,
   '밥 먹는 시간도 기분 좋게. 초록빛으로 포인트를 준 반려동물 식기입니다.',
   './img/product-dog-bowl.svg', true),
  ('dog-toy', '말랑 삑삑이 장난감', 8500,
   '강아지와 함께 놀 때 꺼내는 귀여운 장난감입니다. 보호자와 함께 사용해 주세요.',
   './img/product-dog-toy.svg', true),
  ('dog-harness', '산책 하네스', 27000,
   '매일의 산책에 초록색을 더해 보세요. 연습용 예시 상품으로 사이즈 선택은 없습니다.',
   './img/product-dog-harness.svg', true),
  ('cat-scratcher', '동글 스크래처', 24000,
   '고양이의 공간에 놓아 주는 둥근 모양 스크래처입니다.',
   './img/product-cat-scratcher.svg', true),
  ('cat-teaser', '깃털 낚싯대', 6500,
   '살랑살랑 움직이며 고양이와 함께 놀이 시간을 보내는 낚싯대입니다.',
   './img/product-cat-teaser.svg', true),
  ('pet-blanket', '포근 체크 담요', 22000,
   '강아지와 고양이의 쉬는 자리에 어울리는 부드러운 느낌의 체크 담요입니다.',
   './img/product-pet-blanket.svg', true)
on conflict (id) do nothing;

commit;
