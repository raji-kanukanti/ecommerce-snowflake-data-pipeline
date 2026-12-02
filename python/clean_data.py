from pathlib import Path
import pandas as pd
import numpy as np
ROOT = Path(__file__).resolve().parents[1]
raw, clean = ROOT/'data/raw', ROOT/'data/clean'
clean.mkdir(exist_ok=True)
c = pd.read_csv(raw/'customers.csv').drop_duplicates('customer_id')
p = pd.read_csv(raw/'products.csv').drop_duplicates('product_id')
o = pd.read_csv(raw/'orders.csv')
o['order_date'] = pd.to_datetime(o['order_date'], errors='coerce')
o['quantity'] = pd.to_numeric(o['quantity'], errors='coerce')
valid = (o['quantity'].gt(0) & o['order_date'].notna() & o.customer_id.isin(c.customer_id) & o.product_id.isin(p.product_id) & o.status.isin(['Delivered','Returned','Cancelled']) & o.order_id.notna() & ~o.duplicated('order_id'))
o.loc[~valid].to_csv(clean/'rejected_orders.csv', index=False)
o = o.loc[valid].copy()
for name, df in [('customers',c),('products',p),('orders',o)]:
    df.to_csv(clean/f'{name}.csv', index=False)
assert o.order_id.is_unique
print('Accepted:', len(o), 'Rejected:', int(np.sum(~valid)))
