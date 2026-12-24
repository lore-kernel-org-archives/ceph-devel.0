Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119110;
	b=LzT46tPseHHWJFZ81695CwfYoFUj4IaX8PJytPm0dkoW93++hA5Uzm5s2l8OhrrWYifi
	 zcnYA9Aavl3fWSwLeCtEGZqs2C/0ihBXxwmB1RCd7kgy6HNuBRE8tGrwTb256W5NbTUCn
	 NVO1XvYEKLYlzeu18Q9Hm+5MuhPGPtnWQGefNtozqx/oYRToIoAjoMboonWcpQmxtpd9h
	 +BaNal/L13RRncaGK8vSYcUSR56zgDrJSYYdu9QMk/eg0ftbgAzmis0R6PXVwmYW5VXI4
	 Dsct4wJOPXE4WZbfC5j0hv0wLAWIQAj3FMWFZaAWdi6ffb0ECtLte/1HNVInXLyaSSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=T8hwqcxUOg1uyhdUXbPf+kVLppGpGHiM7/oKy/bFTlc=;
	b=qy9bT9CMWql2Pzs8IKf1s11ISTM1VK0q+hnNAPwehTVVyufjvf+ReVdY1iYdVo+XcZJc
	 stimr7G5GB8wGY2/AY3+EWY7MRDhwCSsq1XADQSWpYA2SiYO3apQ+Nz8szkzvYq0axeOw
	 r6+yN+MP+O7aAu5KUgWJ0b8DIBt7+1Gqji1eNsrddHsY70Lc7uBxrCo8atJ21DtqnfpTC
	 lK8JG5Xc86UDsFdfye6qIrQfzbc2eKfzIvzDzND4IMErOjNjcR2+VLrScWmSRlmOZeGY4
	 2dtgQNpuXlrxF2zSAjNEJtztKbN/hUctKrasi6MZ05xHry9pdB2nqwN6Kmo7ax6+GhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ggytbHWx;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 387D6606A31F
	for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 13:31:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 387D6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ggytbHWx
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f14dee8137so554726f8f.0
        for <ceph-devel@vger.kernel.org>; Thu, 24 Dec 2026 05:31:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798119108; x=1798723908; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=T8hwqcxUOg1uyhdUXbPf+kVLppGpGHiM7/oKy/bFTlc=;
        b=ggytbHWxz02NOjLgvUn2pvn4YdAWtIG+QKP4wly0m89r2xQyj++BEhB71wY+agK23u
         7M6QEewPj3XoAjE4+zLfoipBmpSPRlEXgehp2xanGjHADF5SO/66HSgMskVh5T/c2y81
         zUFk+OINLKJH9sSeVezqLm09Ot0k4E3tR6eIH2VJ4F51WggBNqJ3VNTzo5nZfwNINRh7
         hUGXvJ+7axgjcPT+n5GJdrQbsU9BLpViHZtg3IB6IOLkkmPfDQoZI33vXLpSx3H8NL6W
         +UufhtUlDIfeCUWymf/0ARogrSw14dgISVaRBA9xxNC0MZMs1ZeHTJjD81J35rS0+og/
         DRuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798119108; x=1798723908;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T8hwqcxUOg1uyhdUXbPf+kVLppGpGHiM7/oKy/bFTlc=;
        b=AYpVF10jgf8hrRSrGygZWqzI9mjzIP2+omIt2e9mmfeVbpGMPtKbcDVCzaXqaQN+w0
         9F4vaD8tRTbX179zMznwddC1CvnZRp3fe9StIJVF1uNob/VWM9NI2GIPhoitvsJWvnyf
         N86vbkxozpZpJjcsccdRYa+0XBQqtLbHcIhaTo8+cwjV375z9BYOA0Eli4aewRMM8UBt
         mCvY6XKuGymq1QCZFXX6A3VgdTF5wNb5PApIEzt7MvdF783+6rvyXp+rmEDottArhjz5
         7Ng1wCu9bz140iHTy3EbjI+vL9cw30DfIWnC+CA/NE8V5HTAKTEeUP21fn36o22vSU2i
         YfTQ==
X-Gm-Message-State: AB4q+uFVQYXhIVpdXBL3Z3cuahjOU4+dHDWx6VnhhRxlToNfTr9qyIrz
	WbirZVeAtwcOPysMWS3qFm5AtH/rWhBEqMMhh2Vn9U31a2eL25798Oa/2uq/ekzZ
X-Gm-Gg: AZFdTZdGdIFY/8eMcxsd8FcAeaMRfMWYKfsyJJgS1+R8xCs3NRnaNLmExZgYhrX+yls
	65PkfC5haOKuHS9Js60505TYwkhfTWEgC3OTWZAknGmmPkpaxdQ9uIi3V4DT8o4xddpNUr4WBMD
	VbVXwLqB4WYkkcCYC8bGTNLiuW8AZPhaJuMv2lIoP8G7jWZm4cPM3bGUf+HtOcE2iaa5XLcQ3uD
	iv4DCEAH6jAlMRUm6ds4TkPI4I0UR8zUTuY6Gua+iqhXEImJomF/+JVAH/8EAC/cWpqTUYS7ViY
	glawhSKDWjTwZHj4esKNnPI73nZ3FHDBsurPaFLhzlDxkdEMt1MBLuRj5IQSrigGIGtPizxrOzw
	/ikdyF70FDDIQcW8JEVWLtPVTMN0zGJGTt9Ps12tHXfrWJ3mhx9TfMKvMVJD0NAPFa2ZmehVfRJ
	gRheK0Je78RneNKZ/FfEX8F5Ygs+KSw5OfA8i4krLn556YpnIOo11xpgdSAmkcUhYbx+UXv1W8t
	zbXUAJGg0tgz9kB7EcqPDQi4Os5NkVj5c9wyObdf9FOeNtAfR44mb5xSp34G7XppnwUklZ7Q54o
	kp4hUTODZ27MytIxRYl5YaP8lA+5svEgnJOnY0S7IWePNg==
X-Received: by 2002:a05:6000:250e:b0:4dd:1803:25e7 with SMTP id ffacd0b85a97d-4f00dbfdb24mr15472820f8f.19.1798119108432;
        Thu, 24 Dec 2026 05:31:48 -0800 (PST)
Received: from zambezi ([2a02:8308:b10e:9400:faf:460b:2f23:8f6f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd030asm36297105f8f.50.2026.12.24.05.31.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:31:47 -0800 (PST)
From: Ilya Dryomov <idryomov@gmail.com>
To: ceph-devel@vger.kernel.org
Cc: Dongsheng Yang <dongsheng.yang@linux.dev>,
	Xiubo Li <xiubo.lee@gmail.com>
Subject: [PATCH v2] rbd: don't load object map for a snapshot of a clone
Date: Thu, 24 Dec 2026 14:31:32 +0100
Message-ID: <20261224133142.2683667-1-idryomov@gmail.com>
X-Mailer: git-send-email 2.55.0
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

The object map for a snapshot is truly immutable only if the image
is standalone.  For a snapshot of a clone the object map is mutable:
it can be updated by a copyup (either individual as part of someone
writing to the clone or in bulk when the clone is flattened), meaning
that the object map loaded at time of mapping a snapshot goes stale.
This doesn't cause immediate harm because these updates just reflect
the fact that parent data has been physically brought into the clone.
However, if the clone gets flattened and the parent snapshot or the
entire image is later removed, reads that previously returned and are
still supposed to return parent snapshot data start returning zeroes
(in case the entire image is removed) or parent image's HEAD data (in
case only the snapshot is removed).

This affects clone snapshot mappings ("rbd map cloneimg@snap") as well
as clone mappings ("rbd map cloneimg") where the parent image is itself
a clone (i.e. the mapped clone has a grandparent, etc).  Intercepting
such object map mutations isn't really feasible because snapshots are
always opened in read-only mode, so the only remedy for these scenarios
is to treat the loaded object map as invalid or to not load it in the
first place.  This patch does the latter and adjusts use_object_map()
accordingly.

rbd_dev_unparent() call is moved out of rbd_dev_probe_parent() to make
parent_{spec,overlap} error path in rbd_dev_image_probe() more obvious.
rbd_dev_unprobe() handles it (along with the actual parent chain) only
after a successful return from rbd_dev_probe_parent().

Cc: stable@vger.kernel.org
Link: https://tracker.ceph.com/issues/74554
Signed-off-by: Ilya Dryomov <idryomov@gmail.com>
---
Changes in v2:
- fix parent_spec leak on rbd_object_map_load() failure
---
 drivers/block/rbd.c | 47 ++++++++++++++++++++++++---------------------
 1 file changed, 25 insertions(+), 22 deletions(-)

diff --git a/drivers/block/rbd.c b/drivers/block/rbd.c
index 54892ea50548..84bb21e8877b 100644
--- a/drivers/block/rbd.c
+++ b/drivers/block/rbd.c
@@ -1678,19 +1678,22 @@ static u8 rbd_object_map_get(struct rbd_device *rbd_dev, u64 objno)
 
 static bool use_object_map(struct rbd_device *rbd_dev)
 {
+	if (!(rbd_dev->header.features & RBD_FEATURE_OBJECT_MAP) ||
+	    (rbd_dev->object_map_flags & RBD_FLAG_OBJECT_MAP_INVALID))
+		return false;
+
 	/*
 	 * An image mapped read-only can't use the object map -- it isn't
 	 * loaded because the header lock isn't acquired.  Someone else can
 	 * write to the image and update the object map behind our back.
 	 *
-	 * A snapshot can't be written to, so using the object map is always
-	 * safe.
+	 * A snapshot can't be written to, so using its object map is safe
+	 * but only if the image is standalone.  For a snapshot of a clone
+	 * the object map can be updated behind our back by copyups, hence
+	 * rbd_dev_image_probe() doesn't load it either.
 	 */
-	if (!rbd_is_snap(rbd_dev) && rbd_is_ro(rbd_dev))
-		return false;
-
-	return ((rbd_dev->header.features & RBD_FEATURE_OBJECT_MAP) &&
-		!(rbd_dev->object_map_flags & RBD_FLAG_OBJECT_MAP_INVALID));
+	return !rbd_is_ro(rbd_dev) ||
+	       (rbd_is_snap(rbd_dev) && rbd_dev->object_map);
 }
 
 static bool rbd_object_map_may_exist(struct rbd_device *rbd_dev, u64 objno)
@@ -6724,7 +6727,7 @@ static int rbd_dev_v2_header_onetime(struct rbd_device *rbd_dev,
  */
 static int rbd_dev_probe_parent(struct rbd_device *rbd_dev, int depth)
 {
-	struct rbd_device *parent = NULL;
+	struct rbd_device *parent;
 	int ret;
 
 	if (!rbd_dev->parent_spec)
@@ -6732,15 +6735,12 @@ static int rbd_dev_probe_parent(struct rbd_device *rbd_dev, int depth)
 
 	if (++depth > RBD_MAX_PARENT_CHAIN_LEN) {
 		pr_info("parent chain is too long (%d)\n", depth);
-		ret = -EINVAL;
-		goto out_err;
+		return -EINVAL;
 	}
 
 	parent = __rbd_dev_create(rbd_dev->parent_spec);
-	if (!parent) {
-		ret = -ENOMEM;
-		goto out_err;
-	}
+	if (!parent)
+		return -ENOMEM;
 
 	/*
 	 * Images related by parent/child relationships always share
@@ -6760,7 +6760,6 @@ static int rbd_dev_probe_parent(struct rbd_device *rbd_dev, int depth)
 	return 0;
 
 out_err:
-	rbd_dev_unparent(rbd_dev);
 	rbd_dev_destroy(parent);
 	return ret;
 }
@@ -6938,22 +6937,26 @@ static int rbd_dev_image_probe(struct rbd_device *rbd_dev, int depth)
 	if (ret)
 		goto err_out_probe;
 
-	if (rbd_is_snap(rbd_dev) &&
-	    (rbd_dev->header.features & RBD_FEATURE_OBJECT_MAP)) {
-		ret = rbd_object_map_load(rbd_dev);
+	if (rbd_dev->header.features & RBD_FEATURE_LAYERING) {
+		ret = rbd_dev_setup_parent(rbd_dev);
 		if (ret)
 			goto err_out_probe;
 	}
 
-	if (rbd_dev->header.features & RBD_FEATURE_LAYERING) {
-		ret = rbd_dev_setup_parent(rbd_dev);
-		if (ret)
+	if (rbd_is_snap(rbd_dev) && !rbd_dev->parent_overlap &&
+	    (rbd_dev->header.features & RBD_FEATURE_OBJECT_MAP)) {
+		ret = rbd_object_map_load(rbd_dev);
+		if (ret) {
+			rbd_dev_unparent(rbd_dev);
 			goto err_out_probe;
+		}
 	}
 
 	ret = rbd_dev_probe_parent(rbd_dev, depth);
-	if (ret)
+	if (ret) {
+		rbd_dev_unparent(rbd_dev);
 		goto err_out_probe;
+	}
 
 	dout("discovered format %u image, header name is %s\n",
 		rbd_dev->image_format, rbd_dev->header_oid.name);
-- 
2.55.0

