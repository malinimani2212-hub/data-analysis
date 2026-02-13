create table zepto(
   sku_id serial primary key,
   category varchar(255),
   name varchar(255) not null,
   mrp numeric,
   discount_percent NUMERIC,
   available_quantity integer,
   discount_selling_price numeric,
   weight_in_grams integer,
   out_of_stock boolean,
   quantity integer
   );
   select count(*) from zepto;

   select * 
   from zepto
   where
        category is null or
		name is null or
		mrp is null or
		discount_percent is null or
		available_quantity is null or
		discount_selling_price is null or
		weight_in_grams is null or
		out_of_stock is null or
		quantity is null ;

		select distinct category
		from zepto
		order by category;

		 select out_of_stock , count(*) as product_count
		 from zepto
		 group by out_of_stock;

		 select
		     name,
			 count(sku_id) as number_of_skus
			 from zepto
			 group by name
			 having count(sku_id)>1
			 order by number_of_skus desc;

			 
		select * from zepto
		where mrp = 0
		or discount_selling_price=0;

		delete from zepto
		where mrp = 0;

		update zepto
		set
		mrp = mrp/100.0,
		discount_selling_price = discount_selling_price/100.0;

		select distinct
		name,
		mrp,
		discount_percent
		from zepto
		order by discount_percent desc
		limit 10;

		select distinct
		  name,
		  mrp
		  out_of_stock
	    from zepto
		where out_of_stock = true
		and mrp > 20
		order by mrp desc;

		select max(mrp) from zepto
		where out_of_stock = true;

		select category,
		sum(discount_selling_price * available_quantity) as total_revenue
		from zepto
		group by category
		order by total_revenue desc;
		