Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857411;
	b=WItj9stdGlhk1YBwY2J4aRY2kRi6O/ttq5lDmBOT8goztvsM2VHjMYKvwQtmOVQNpz3B
	 VdgWnsdrQ3snVThaTBOMSIqOeLzs+lW+WFnWUcwt+wVZM5v//TdNP0cUeaYnVwRlIx73N
	 TZA/bEhkqMsdnDftmIm2aZbFTP0AcxP4ccdUQk/c+c1/Bk0NQLD0YmKDgTFlHo1f1U/4e
	 K7lPfdxiMGpUeRZjfNmXW7v8OECkyXXdCqPEZ4ptsGUuqxG9uZl37Q9eO4/++XqtYhd1/
	 69bhSK/DF+Lesqs/zd9XNX9jE21LOkAs+0ViLT3NNXqlkW+8JdC/wkWSzPuE/ez9tOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=IOd5+0coBBd1JwCkuWGRmxjCsH+T8LADtbkc3UaA7ss=;
	b=Eg9onoONTFJ7bcvhVu6exsDzBImYIlgD8Z6/ofqLuQaOv2H5JDe2X3F1UwvZ184K2853
	 PLr0yuNsCYpTtzPiNejfIoGSSCIrIqcG76ckx6sbMrbuS9199EtcdT911agVIbsE9Nvhs
	 +3vZKhFGnPkOtTCxcFqR420eLNZ84qfvyBWLNWt98stUJaS0Oe7KcDtB5eaRDRk9nGfwx
	 coRAgy7HbedbZo85FPokmJyF/+hjmEjVn3Hbf1SdFMJbtan3QsxGt2+lEjQ5SjB/rTI9Z
	 lVatk+s2m3BkkPWvhcdW7Gk7wdMfBpW6DLzk1yI9n7k37b1eh8XSZ21VSVlOSp31lFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z6Fak20P;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A473606A31A
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 12:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A473606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z6Fak20P
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so916565e9.0
        for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 04:50:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797857410; x=1798462210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IOd5+0coBBd1JwCkuWGRmxjCsH+T8LADtbkc3UaA7ss=;
        b=z6Fak20POnEiKkPW2EvlOg4J8XW2ic9pTTw19TeQTRhw66a5skNkIACAURfe5CEfu6
         ryrm0VzwOjsmha80dioCagiYoBlOIZTZ41L1NqYzfA0V/7bxLO/Gm4bjX+ZaghdUq8MA
         bC06jdF0taMO7c9UtSxkFhPKivRsU5781EaIyXDxyzM59uUXdqRkTZpo8LQ4Pg5McWp+
         ejzSXE7E31ZtpP7dZFdqKdmFsdMAFEhGDy/lffnTO/Q5O4D5zm8Fn/tiDFKYkJBORoKR
         TyCeuK14HOx9tTLCJZIo4sGJ/NSSkRcuCj0ptyLY//cYTZPGxipw03y2kbbGPDqn4D89
         Qprg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797857410; x=1798462210;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IOd5+0coBBd1JwCkuWGRmxjCsH+T8LADtbkc3UaA7ss=;
        b=h7rDS6VJYCD6zY5eoH32BTdPg6h5vZLSY7zouPUrQdO1mWDiIt3cmv4QokeK7EXYql
         gboB7cHCKJS5ZKSSvxQVt0FBAksI3wV8O1VVTy9YxJJvu3L9EbbRPGrotpQ6GjJUmbZk
         KfxLJJrIinVmIf3pdAQKeI08CU8IaIXIa6dWvwzMNPBYNZ0fWPg7v7tHySWDa9zveHNx
         5ezOOPuSU6ErQT4x+WHBIqp73fXQvSoqgdmoVVhNwqQCVZZSm8llhhlDCbG5o8mhRoUb
         FUSOGBZwXn0axMegGe/oZSknasRNtm3KktdtyxENUbbbuYPZJlfR5vnWS1esqk7MWy9q
         PZZg==
X-Gm-Message-State: AB4q+uENFnuiiZuELDNTiwLD7SEdBZd5nGBf9F8jZmuFfcB2e6YoQ3eI
	2uXpoLiqxNiX8GaGj2O1LErAvKk2HVWAm/UCRmbuVR4eHVOBLvPCdb04qCX4wKXk
X-Gm-Gg: AZFdTZduIjz3VcR74Y42lN5zJRCpNsS2mA6UAaFXy3r1K0VWaB9zfRtr15GvCGis3aV
	+sXXwchcWWmecwx4QFLdeonzZm0tZJRghE7uJPnZi2TFc5ceAqyzx2LOJmqNrJ1MD/oFQD58P+s
	0F3h5W4FrwCcncphv0QTviyOmiXaix/fFuzW3TE9XTYX2Ih0ihFVSoBdLA65NVIpXx+4p5ifdAK
	nVrCJ4ZIcO9OOi1TQMMbZNAUffTuVkBZZ2lD5ONtrKi71/nxVmSz3ec1e9rtGvkaukSj7hh98E3
	jQHu4nV7JuBqPbWJpZ4tp6hUR9r8JaKgXzUkN52Oe8LzOW4pvF4neHn5x9WEYzQczqp0vnvxqla
	d3cTNX+hDCIW7J+d843z7+nIaudMJV78ceCTQAaqye2SBKBqg81nWpDUP8A5Mu6Z1Gi9Bv34Lj9
	yQlscJGOuVDj19wOptb+lWe9pB7kLGVNQvCepjKcyg2qlRGDkwH7XpWTePCwgD6UCY2mcJVPskj
	7Y5kssIc9lUXdu+w2MtmJIOXv+lYFTcKTMRlsT8huEoAE8wtqgCn9Ag96JTjb4JnGev+QY1H7w5
	nOhombHiVIHw/GrGTXOkdEXqPcZ377RAt8O7KUFQryygNq0=
X-Received: by 2002:a05:600c:a00e:b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bdb2482340mr117880345e9.0.1797857409522;
        Mon, 21 Dec 2026 04:50:09 -0800 (PST)
Received: from zambezi ([2a02:8308:b10e:9400:faf:460b:2f23:8f6f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm174835215e9.1.2026.12.21.04.50.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:50:08 -0800 (PST)
From: Ilya Dryomov <idryomov@gmail.com>
To: ceph-devel@vger.kernel.org
Cc: Dongsheng Yang <dongsheng.yang@linux.dev>
Subject: [PATCH] rbd: don't load object map for a snapshot of a clone
Date: Mon, 21 Dec 2026 13:50:01 +0100
Message-ID: <20261221125001.2472480-1-idryomov@gmail.com>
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

Cc: stable@vger.kernel.org
Link: https://tracker.ceph.com/issues/74554
Signed-off-by: Ilya Dryomov <idryomov@gmail.com>
---
 drivers/block/rbd.c | 27 +++++++++++++++------------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/drivers/block/rbd.c b/drivers/block/rbd.c
index 54892ea50548..e8b02d625707 100644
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
@@ -6938,15 +6941,15 @@ static int rbd_dev_image_probe(struct rbd_device *rbd_dev, int depth)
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
+	if (rbd_is_snap(rbd_dev) && !rbd_dev->parent_overlap &&
+	    (rbd_dev->header.features & RBD_FEATURE_OBJECT_MAP)) {
+		ret = rbd_object_map_load(rbd_dev);
 		if (ret)
 			goto err_out_probe;
 	}
-- 
2.55.0

