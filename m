Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798096843;
	b=Mf9c91BFwJpw1EmpwLcd6JiP2j9Iaf/bF3DIZzyX2HJyWOfJuZcQPCEcDfVbfyv/nzc4
	 Wk8BVV1ACoyQV9ybcPyLa80wl/ohF/d+hsRh0thwoVvPLLzr1Wok3pgfTIfpjX09KRntS
	 WCf2Sy2aUj5cWS5vhgx41TlkfqE2I4SngA4en4W+Sn7GTgvqJ6WS6mvtt7xd2YypGGnB3
	 GW84B5sxUQyqpa+qI9uihk6d4tZd1sU3NUM9cp50S070ewbrAP/e+6YqrkUh2vkCFi6wn
	 nLStzrx0wllwMAkAq6YQG2VB8FOZAhqwlQE8j4x670KCREqUMhwBoeXlED4eTBIByzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798096843;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-FangMail-Miltered:X-FangMail-Envelope:X-FangMail-Bounce-Flag:
	 X-FangMail-Outinfo:X-CLEAN:Message-Id:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=Niite2lRSwWsTaG3j7trvcbpx7zYSnEO1uk/9Gsdj4A=;
	b=u48IRuWQkQMUqUa1Y9t/5vAmc/XqpXQh96epd0ZglMhYnp0b9U9pUD6vTUUY+DEvlsWu
	 eKP60noLoeGVuZRkYHXcMB73L3JBp01q3wBty7lFy4Mrg+pNeweelEL8GEqWoAeRDlgT5
	 TbdQD++DoPztqKPbtc3Bu4oLKEv3dLDMYXG851FAqLZKK4SvRnUWTUPyCxmZRi6QlHioH
	 W3vBsCsvWG9m300cA7N1gv8pRqiDUTyQK+RYzLXbMRd1COK10YYYYWIn7K2Fz9vidavtc
	 VtA+WhXAid+DzYPes10DIajK6/ZrazEYnAJbOMSREKkasWzfSSvlL3YRMzPHKlYKR4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D3C606A320;
	Thu, 24 Dec 2026 07:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9D3C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jw0dC023Dz3jxb;
	Thu, 24 Dec 2026 15:20:30 +0800 (CST)
From: Daolong Zhang <dlzhangak@isoftstone.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Daolong Zhang <dlzhangak@isoftstone.com>,
	stable@vger.kernel.org
Subject: [PATCH] ceph: do not clobber writeback error in ceph_fsync()
Date: Thu, 24 Dec 2026 15:20:30 +0800
X-Mailer: git-send-email 2.48.1
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TLS: YES
X-ENVELOPE-SENDER: dlzhangak@isoftstone.com
X-SOURCE-IP: 221.226.109.28 unknown Thu, 24 Dec 2026 15:20:31 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B2CC7BE.002 by FangMail milter!
X-FangMail-Envelope: 1798096831/4jw0dC023Dz3jxb/6B2CC7BE.002/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1798096831.6B2CC7BE.002
X-FangMail-Outinfo: 1798096831/6B2CC7BE.002/4jw0dC023Dz3jxb/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1798096834.6B2CC7BE.002.4jw0dC023Dz3jxb@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2CC7BE.002/4jw0dC023Dz3jxb

In ceph_fsync(), file_write_and_wait_range() writes back dirty pages,
records its return value in 'ret', and advances file->f_wb_err (consuming
any writeback error such as -ENOSPC or -EIO).

However, for non-datasync fsync(), ceph_fsync() immediately overwrites
'ret' with the return value of ceph_wait_on_async_create(inode). When
ceph_wait_on_async_create() returns 0 (the common case), the writeback
error returned by file_write_and_wait_range() is lost, and the final
file_check_and_advance_wb_err() call also returns 0 because the error
was already consumed, causing fsync() to silently return 0 (success)
despite data writeback failure.

Store the return value of ceph_wait_on_async_create() in 'err' and only
assign it to 'ret' if 'ret' is not already an error.

Fixes: 891f3f5a6a06 ("ceph: add infrastructure for waiting for async create to complete")
Cc: stable@vger.kernel.org
Link: https://tracker.ceph.com/issues/80704
Signed-off-by: Daolong Zhang <dlzhangak@isoftstone.com>
---
 fs/ceph/caps.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 83d98c6d27d5..9eebc8bc0162 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -2705,9 +2705,12 @@ int ceph_fsync(struct file *file, loff_t start, loff_t end, int datasync)
 	if (datasync)
 		goto out;
 
-	ret = ceph_wait_on_async_create(inode);
-	if (ret)
+	err = ceph_wait_on_async_create(inode);
+	if (err) {
+		if (!ret)
+			ret = err;
 		goto out;
+	}
 
 	dirty = try_flush_caps(inode, &flush_tid);
 	doutc(cl, "dirty caps are %s\n", ceph_cap_string(dirty));
-- 
2.48.1

