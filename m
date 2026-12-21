Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839567;
	b=Fq1Diy4UvCTF7BjyIQZ9TVDEk3zUicibE1+yS+h11zYDL3oYWzj83EQ+UevYlcAULjW2
	 tWPpFc2nDpXRxcGM3Z/7GZJT1OBm2QXNJCatsquCo2OOqLSIC8xYt1Uppcs7sBA01Wv9p
	 XOtUOvG757gLI9SxZRpp+DBrMoi9X/tu2a59b3hr7T6hb2Woq0uz0/cpTYH2URyLXjb91
	 xxMSdVPSmmbGz7KEZJzpj5YI/UmDLT0lBo7wBHBorcJDeUyCPGhiwLHT1NzYkMCSY3R36
	 mBMwd2s16yG3G2TAfySKjCt2CUhH+XrPYT/JQfilEecZF2Iy1qhUsiVPOst4rYTKFEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vtkfwssNPT6rWIbsDLeUHHd7IK0AEYLXODHz0UJ4gqw=;
	b=JDKagK4Bbn9L7qDRNiITtIGuKziiV477WGSlpK4tvScsxpbccpzQG4F2ss4L+Pq2EZh8
	 wIUIEA+G23wmnMw/gJJHUiwISogg1L+uDXbfrCmuRypcwJAMrAF+cicI9Z3xPkW1s1Uen
	 19G2VA1BFmHt4My2IJ4z0hVE9Itn4oUI43CN2BLqSpGQLcn2788gCfJ2vA5Y06iX+bwfl
	 oNapa08LadQr9onLqO/1sg6sh+xxNg+2VMNmUyLKE0KyYJBIEUAjv2pkwLhR5t1n2Ql24
	 netHDJrFYzw3xxiS0S3J+rgX0/rkpvX5QAmrz3pM7cNS2xeDI0Em1D0gZS8zLyzHFWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bS6h7CQg;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5883C606DE92
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5883C606DE92
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bS6h7CQg
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso1174346f8f.1
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839566; x=1798444366; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vtkfwssNPT6rWIbsDLeUHHd7IK0AEYLXODHz0UJ4gqw=;
        b=bS6h7CQg5veKGo+1K1OCSN+1e1+VR1gQLNZuCpgkKXVs2U5WvVb6WEY9oNfgIXBbAh
         M46tqAc206qc4sGorMpW7b9Ju7p6t7lJkGiFBQiYCWpk6zhRlx6QMYttFA4KGxJt+8Ki
         KdLiMvk031O2SCbhViRNCi64fKLmTRV9CIZxYMw8HmGVnh0oWtA/E8tVL1JUQcPkF2xT
         4NT/susesc/0C206GirtulCDQREfZki4Ylq/cKTrewY0c74rAhllUbVuCGpLodU0/uvS
         UAuUf3eEalrCmBbS1ff7+iAsr5nfCKJcsOYZzI0it0/UmM3i5IGGFC3LIUGZ37P9AOuE
         zzTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839566; x=1798444366;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vtkfwssNPT6rWIbsDLeUHHd7IK0AEYLXODHz0UJ4gqw=;
        b=j4cGMKzwr32TBLmUk8aYHp5KHKiu40DDfpuU1z4YB06BrW7adQgP9aCFhxCP348wpa
         gmx4cCSsI/y1MJhI0aZJcLhVdNH2Rrg+McpChLMQyZ6f/Yw6hJYwAmia7+wzUcM5GRka
         hY6M9bYRruuQvbSV1fT603bczxf2IBEzB2f6m9mzQBxDg3JQH192Jy7uokV5xr46zo4y
         g11LZ0T6bA3nH0SsWHa9oM51uHoHiIY/dEJE+4ySWCMeVSJJ02OCw7XfZZlf6upsy2It
         Ws1xoVVeyPpKdUC/hRWXLXtPV4fNtIAXmDCzxHC1q1DTQYrtd+uJ9nvUGFR4wFoFEdgH
         DueA==
X-Forwarded-Encrypted: i=1; AL+hErHYI2kAXMLNFeYrQtbO8mnWgoK4iXOQhjuCIlPm1mECTaN9MjLt0bA7+UBwsPs95ixy+BxNuYyE4ftn@vger.kernel.org
X-Gm-Message-State: AB4q+uG96NIj2GDsqGqzUHhJQqJgf9rnx562WrKNQOphq44bAnb/kN94
	9bA20TUXdu23gLgyNhxiFIFu5S/Yq/p8KkMV1+IbWpMvvQcNS2d2GhTc0oGgyJESgUAh2FSyiLT
	nFotagb8=
X-Gm-Gg: AZFdTZcLSoZCJRdd+ZC6NZuB0NeOu/pX3/lBrkN/bY5DodcQ4ps/rS5UPs/dbROw470
	uz4O3I1kpTw4HmEE9tOoVIB3bQpnI3TnBhYT+ZZkFVRwBtSXzbrv9Qmpgx0H4/Cs7oQocCZ145Z
	95Z3r2d/+6pym5khD8tfyx8PsXVrxzWNRecxZRi7hCEiC6EtOaCrLoMmnF8wqA+RCKItyfOBIdU
	CJ45YmYvdjqyuAli6TL8dfzHRmxw+kaZbHl9bLCZo5bV9zk8TsUz6P0eN03aPhE1f1SFPIJ4g08
	4JoNCMjV+VbFU1makzvIQencXMlCaZVJCbabENisG1Msep+bQ8MgmZxW+1ZimY6V5fVg7AFAA0Z
	PrKHVCvgTWRKx5o0w4vH2GB5HVMrPQeqkKzdln0BnXCbITWjpMr5x180RNTg6G7S1pePgP5R67D
	6qViFxDU6Wo6d+3TiowYmE/fa7NwVH8AB2fwUeJP7nwQQLcS/a3A4MR2g65rBFXh641kmKmUu9f
	3DIsGtBCJ46qkY3TK/WQWXmgU/2YmnF0MQ0Ve2GLyw+i5fLdps9/5oCHky++yHpwvNaqzozGPS7
	8A2pfyUxg9CzPTf0Ud4w5RK37gDv/dqiOzydS1vv3xwO8663nge4EZdIUPD2FbiKfXTckjJZ37M
	1ZtfRA7O0bw8bYcgguVnwo58DTZnSjzyWIB06tUyKHSnhX48AIQ==
X-Received: by 2002:a05:6000:2302:b0:4ed:43d3:56df with SMTP id ffacd0b85a97d-4eee32f1af9mr9991668f8f.20.1797839565816;
        Sun, 20 Dec 2026 23:52:45 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:45 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 28/64] ceph: wake flush waiters when purging the cap flushes of an inode
Date: Mon, 21 Dec 2026 08:51:33 +0100
Message-ID: <20261221075220.308494-29-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

ceph_purge_inode_cap() removes the cap flushes of an inode from the
global flush list without passing their wake flag on to an earlier
flush, as __detach_cap_flush_from_mdsc() does.  The ack of that
earlier flush then doesn't wake cap_flushing_wq, and wait_caps_flush()
notices only when its timeout expires.  ceph_inode_shutdown() also
doesn't wake cap_flushing_wq afterwards, unlike remove_session_caps().

Detach the flushes with __detach_cap_flush_from_mdsc(), and wake
cap_flushing_wq after ceph_inode_shutdown() purged the caps.

Fixes: c8799fc4674f ("ceph: optimize cap flush waiting")
Fixes: 5d6451b1489a ("ceph: shut down access to inode when async create fails")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- add a Fixes: tag for ceph_inode_shutdown()
---
 fs/ceph/caps.c  | 3 ++-
 fs/ceph/inode.c | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 7519fdf7e2a7..452b00f99e19 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -5550,7 +5550,8 @@ int ceph_purge_inode_cap(struct inode *inode, struct ceph_cap *cap, bool *invali
 		while (!list_empty(&ci->i_cap_flush_list)) {
 			cf = list_first_entry(&ci->i_cap_flush_list,
 					      struct ceph_cap_flush, i_list);
-			list_del_init(&cf->g_list);
+			/* the callers wake cap_flushing_wq */
+			__detach_cap_flush_from_mdsc(mdsc, cf);
 			list_del_init(&cf->i_list);
 			if (!cf->is_capsnap)
 				ceph_free_cap_flush(cf);
diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index 91ea0d87f9d0..c3cc84637e8f 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -3474,6 +3474,7 @@ void ceph_inode_shutdown(struct inode *inode)
 	 * instead.  remove_session_caps_cb() does the same after purging.
 	 */
 	wake_up_all(&ci->i_cap_wq);
+	wake_up_all(&ceph_inode_to_fs_client(inode)->mdsc->cap_flushing_wq);
 
 	if (invalidate)
 		ceph_queue_invalidate(inode);
-- 
2.53.0

