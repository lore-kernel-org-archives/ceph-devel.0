Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267910;
	b=Rqkn7uEBgshPsrfI1VGmXWiPrHNPN7fgMCHtSHPhuNIU/R6Kc+w2sMEZLjOMAsQWCvLL
	 U3WwhcJ15btfmfUAUntXOuE2k9jxQ2hinrDx4ra1J3T8KDyg5Leo0ZaPB64VL5z6RkRFM
	 8OJGZRA7svLa7Ni8IttyzDwiQn6+ruxodyZItNA8oIPcM7LY85ZEWppNHvMVR1jyib+Du
	 WxdGt87IzE/dxoKOsuR2Zc+o5YV3c9StE7sGng8yFXPqX5lzVP0qsG4eq+KdWRC6pxqcv
	 sGCOYgbeytvruI6I5T0kKUuQF5Ze6hOyueqQYQpGwwekg377Pv1uH+bbD9vpqY0aQJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267910;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-FangMail-Miltered:X-FangMail-Envelope:
	 X-FangMail-Bounce-Flag:X-FangMail-Outinfo:X-CLEAN:Message-Id:
	 X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=KxhCDk6uezBSfwM55kLeTj5Tk5UPJeNniBWyvEASghg=;
	b=IHmn1DH0KOksV1XQg6hc5a56u+DqfW+79AwiRBEItNhELHzMkuaLfdFlManVjJfQea88
	 IXrQxbsw/NLnbdRhK4D3YCAQfIfbmUqsF3Da7NPBMkGMb2qD7z0lpHHZ35jCamEdQ7rOO
	 Y5J6tJUM/rYsDZ2RgUmTLANairypBpaABPjnxbakaBuUFzDBvHKuamfSKV+dFf0S/XzGN
	 vNmsjA3MQVe3ZvHeHxp5KFS1CANWDKIu/9+YrHSfpsLChiumdntllm/ONeZ9QKDfroo5O
	 JJSxdvJGM7lHrfgMHyqgb4LeZUqqZ+y8X/ARed+eoPiT7vK8lZdJNIl7QaCSlb9/9AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5177606A685;
	Thu,  3 Dec 2026 03:18:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5177606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jg0FX4g0sz30hc6;
	Thu, 03 Dec 2026 11:18:24 +0800 (CST)
From: Daolong Zhang <dlzhangak@isoftstone.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Daolong Zhang <dlzhangak@isoftstone.com>
Subject: [PATCH v4 1/2] libceph: zero r_ops slots on request allocation
Date: Thu,  3 Dec 2026 11:18:22 +0800
X-Mailer: git-send-email 2.48.1
In-Reply-To: <20261203031823.1474870-1-dlzhangak@isoftstone.com>
References: <20261203031823.1474870-1-dlzhangak@isoftstone.com>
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
X-SOURCE-IP: 221.226.109.28 unknown Thu, 03 Dec 2026 11:18:24 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B10DF80.000 by FangMail milter!
X-FangMail-Envelope: 1796267904/4jg0FX4g0sz30hc6/6B10DF80.000/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1796267904.6B10DF80.000
X-FangMail-Outinfo: 1796267904/6B10DF80.000/4jg0FX4g0sz30hc6/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1796267904.6B10DF80.000.4jg0FX4g0sz30hc6@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B10DF80.000/4jg0FX4g0sz30hc6

ceph_osdc_alloc_request() allocates requests from req_mempool,
ceph_osd_request_cache, or kmalloc_flex() without zeroing the trailing
r_ops[] flexible array, relying on callers to initialize every op slot
via osd_req_op_init().

However, ceph_osdc_release_request() iterates over all r_num_ops slots
and calls osd_req_op_data_release() on each one. If a multi-op
ceph_osdc_new_request() fails in calc_layout() or
__ceph_osdc_alloc_messages() (or a caller drops the request before
initializing all slots), any uninitialized slot can retain stale
contents from slab reuse or uninitialized heap memory. In particular, a
slot reused from a prior sparse read can still hold
CEPH_OSD_OP_SPARSE_READ and its already-freed extent.sparse_ext pointer,
leading to a double-free.

Zero req->r_ops in ceph_osdc_alloc_request() right after setting
req->r_num_ops so every op slot starts with opcode 0 and is safe to
release on any early error path. Also clear op->extent.sparse_ext after
freeing it in osd_req_op_data_release().

Signed-off-by: Daolong Zhang <dlzhangak@isoftstone.com>
---
 net/ceph/osd_client.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 22a793a4bdc8..b01edcb72c5a 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -384,6 +384,7 @@ static void osd_req_op_data_release(struct ceph_osd_request *osd_req,
 	case CEPH_OSD_OP_WRITE:
 	case CEPH_OSD_OP_WRITEFULL:
 		kfree(op->extent.sparse_ext);
+		op->extent.sparse_ext = NULL;
 		ceph_osd_data_release(&op->extent.osd_data);
 		break;
 	case CEPH_OSD_OP_CALL:
@@ -531,7 +532,7 @@ EXPORT_SYMBOL(ceph_osdc_put_request);
 
 static void request_init(struct ceph_osd_request *req)
 {
-	/* req only, each op is zeroed in osd_req_op_init() */
+	/* fixed header only; r_ops is zeroed in ceph_osdc_alloc_request() */
 	memset(req, 0, sizeof(*req));
 
 	kref_init(&req->r_kref);
@@ -567,6 +568,7 @@ struct ceph_osd_request *ceph_osdc_alloc_request(struct ceph_osd_client *osdc,
 	req->r_osdc = osdc;
 	req->r_mempool = use_mempool;
 	req->r_num_ops = num_ops;
+	memset(req->r_ops, 0, flex_array_size(req, r_ops, num_ops));
 	req->r_snapid = CEPH_NOSNAP;
 	req->r_snapc = ceph_get_snap_context(snapc);
 
-- 
2.48.1

