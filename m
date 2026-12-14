Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246369;
	b=cbjWnQNYBYHM1huV+YHat6Y5pIA+74yVjshOdukTLnj1ej/5OuHX68Ve38UgwAibqLsH
	 3hZJGlg2Dfa/r2A2xZgS5IgicN4YJKX2J4cC2JEvaprSUBuIq+frkcEHW0RBYQPlzLSvD
	 UyI/wXfEC/L2lpEdE7wm/hPOT61glG4tavEGu0oD5Icz6ruidFzCyp9CyACCtLX792nZD
	 UznxCP/vXeQfc5o9EvGsj4ZxB1Y8cUl7JcjhfSTQBUULHXTt/rQ1QtUvXgR2WLcJwf5ZP
	 HYYVRSN5/NM+TGiGfOT5zGSksJSa3kFAsRp33XoAkx2Jk1F7BaO5yXk8Ecv2lfx7UgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QR+6DR56WXE16o5yPI5yxVJ7bTTRoVn8Q39Mv0Vh6UA=;
	b=NgFpB6G8l+ZErI9akw9jx1GoopI3ELfavmQuNSj7zBLP7F0rHGP3vcY0InmhlWw8NNay
	 ggXBtOAUSQfq8NHTmQ763gq/ma8CYjIPGxE5oIEqGqlAzR1S2RZnd79y56Hkakwa1E3kY
	 HrVOJpuF1jCU02ZdZBpEq+2AcxWrw+IIEsR0ULHqyJ++eBETuemuZWhkWQ72boNpnVkYa
	 1MTvDAh3p96XvyaT7Ol6zWxiMwct9YdTS7RY9vq6J2joJg9WNjBpx66FEwugR6yYdc+BS
	 qPanka6aK5Ae85ywg/wGgiUYk9aFiuTiRv+zlix4vokkpCRVfUNzEWlKTHPXry7nx1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=dugyDiBC;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 886EB606A329
	for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 11:06:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 886EB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=dugyDiBC
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so2225757f8f.3
        for <ceph-devel@vger.kernel.org>; Mon, 14 Dec 2026 03:06:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797246367; x=1797851167; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QR+6DR56WXE16o5yPI5yxVJ7bTTRoVn8Q39Mv0Vh6UA=;
        b=dugyDiBCdeHnBIV7gAjJQtHUtnDd1/zj0dAp7nNLJBEmvWnEWyLilwlP8teYGuUSTF
         7aW9eLkZVTrbS7SJOtsPwyb3vl+uYuvQPGBfSwx/1ye+XBE/f6syd+W40zCFB2ybz1/G
         69md5MwTrSBWYIGxye/xbgJpfpW4RJGrnFirpXKCC2lVOpYrlUP7T47VGPASuDyWIk1E
         JrQO6Rc1QKMIpKisct+dlOur5cwrCBSxFGbcl3kOnV+vtJHLkOwRXkOAPlvsbR4Ob6Q8
         UdfMHbzxbX6ZR6z/AxgTCikSctwZwTZwwe7FLKvnSoDk3JDPCcUcoHYhXsUXeh8Djvpr
         Eqvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246367; x=1797851167;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QR+6DR56WXE16o5yPI5yxVJ7bTTRoVn8Q39Mv0Vh6UA=;
        b=iIVd5d3DBuxrl29Bf1rnRPz3I3Yg1Of3q9uIcI5rNEwAYOfF7l2UkqY+NZuXv+HYXo
         QTfXGYrVShArvfPcz1THPSHut4+pD6Nk0iTl2YBzJGStQTy+GZU6iacKHURExrDnu4nb
         4dgaIh/zpEjklaRfIKy8pi83QYfOWqlF2Du1LkcjqMGjVl4l/qQvi2kEgN54V9fkLG6L
         8bUkcnHyPEQmvf/Df45g/HClJ2UOQVG7qgamOYJc0+RQrBCJDYzS3biskR1mvUrN6/tH
         Ii4Cpa5uK8BgHEQH2SVCSKRIZaVRu6a574tmt1Qkv2vc2CYmzUlIH7CW50T2+pPcWqgA
         tPxQ==
X-Forwarded-Encrypted: i=1; AL+hErGIHRhWN3KaxL8DqFXY/bvvAdNM/Zb9rFFmig+2Udzm4Fj7s1B+FxYtIEf+OOcDQv3HnSApCdc4Dp6t@vger.kernel.org
X-Gm-Message-State: APuU4Z/b/mg+jg7XJC2R3oJ7dqx3xDH4zMnzSbddAGqIw2lc5rGpTa3E
	nCJu/+L3eeQ8S8HhpgUcuDs0Ni5A14ObRLTlGuEgBRgk8HNbL4UWVsduf/Kofo7F1Ek=
X-Gm-Gg: AZFdTZe2zdtAaF1Ryz80qAbxfWd36IiRtvDxuRlUUyi1Bmk4c3v8NVKJQB/zIWnTXuv
	4Z430TdJQO8xL87k0EzSpN3rXw+kVqGR9eMvNJORHrNdDyw/ByDfzyEMSMYerZV50v2M2s9yuKl
	7lKAbJNxXhcY7Vl3/e+K13vZUbU0SW4bSl7cT8/JCrqq846d1tcZPCnVcdGTq2lK8VcSKpqtM7l
	dEeBKCdHz4qeZQLAi6uCyeAbPGU7Rm2aXxSNIuTUbGXbgj0wWg8gexbWLDr74QIPkwU5uGoEFwY
	xAOd5g8Fmx3IMzYUnI6RgXOPUmFjHe2piEbA8oqrqqMqt1YOXYyNQw+emL301+KZeE4vRFqPVzH
	FUarT1FuRG516I4PxvMNxmLwzerYCJZ19ilxDyrkj8FXHDC6KShUKsSWFJfekC1xdCB5bTLOtEk
	kL6pZIDzNqzzoqQmjA0ohRFgpXZ69wq/xDppc+OgC1oK2Xj0h0kj8xJ9uQF+3s41hOkUli9NLlJ
	VczMb4uoMObbbqCQkucGzo+ep2CScpmm4RTNmHgp35wOkNelH28rZX+kdaQ1luhfUWwIO63Z5FD
	paRZ1kmwZ+r3Q62lfBg1WBMH148SUX+cA6AVivTTVLwVVereMCuiVEs9EWOtqJrRieTT91x8r/o
	cize17kOj5b80x9Yg2rQ4Q1cGWt5gQQ==
X-Received: by 2002:a05:600c:4f83:b0:4bc:1bc5:6d72 with SMTP id 5b1f17b1804b1-4bc3686d25emr96723795e9.11.1797246366738;
        Mon, 14 Dec 2026 03:06:06 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d8dacsm231559385e9.15.2026.12.14.03.06.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:06:06 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] ceph: move the snap client fencing into a helper
Date: Mon, 14 Dec 2026 12:05:58 +0100
Message-ID: <20261214110600.3744103-1-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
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

ceph_handle_snap() needs to fence the client on corrupt split lists
the same way ceph_update_snap_trace() does on a corrupt snap trace.
Move the code into fence_client().  No functional change, except for
the function name in the warning.

Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 52 +++++++++++++++++++++++++++-----------------------
 1 file changed, 28 insertions(+), 24 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 895968ab6a1f..0f905331dd16 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -769,6 +769,33 @@ static void queue_realm_cap_snaps(struct ceph_mds_client *mdsc,
 	doutc(cl, "%p %llx done\n", realm, realm->ino);
 }
 
+/*
+ * When receiving a corrupted snap trace we don't know what
+ * exactly has happened in MDS side. And we shouldn't continue
+ * writing to OSD, which may corrupt the snapshot contents.
+ *
+ * Just try to blocklist this kclient and then this kclient
+ * must be remounted to continue after the corrupted metadata
+ * fixed in the MDS side.
+ */
+static void fence_client(struct ceph_mds_client *mdsc, int err)
+{
+	struct ceph_client *client = mdsc->fsc->client;
+	int ret;
+
+	WRITE_ONCE(mdsc->fsc->mount_state, CEPH_MOUNT_FENCE_IO);
+	ret = ceph_monc_blocklist_add(&client->monc, &client->msgr.inst.addr);
+	if (ret)
+		pr_err_client(client, "failed to blocklist %s: %d\n",
+			      ceph_pr_addr(&client->msgr.inst.addr), ret);
+
+	WARN(1, "[client.%lld] %s %s%sdo remount to continue%s",
+	     client->monc.auth->global_id, __func__,
+	     ret ? "" : ceph_pr_addr(&client->msgr.inst.addr),
+	     ret ? "" : " was blocklisted, ",
+	     err == -EIO ? " after corrupted snaptrace is fixed" : "");
+}
+
 /*
  * Parse and apply a snapblob "snap trace" from the MDS.  This specifies
  * the snap realm parameters from a given realm and all of its ancestors,
@@ -787,11 +814,9 @@ int ceph_update_snap_trace(struct ceph_mds_client *mdsc,
 	struct ceph_snap_realm *realm;
 	struct ceph_snap_realm *first_realm = NULL;
 	struct ceph_snap_realm *realm_to_rebuild = NULL;
-	struct ceph_client *client = mdsc->fsc->client;
 	size_t snaps_len;
 	int rebuild_snapcs;
 	int err = -ENOMEM;
-	int ret;
 	LIST_HEAD(dirty_realms);
 
 	lockdep_assert_held_write(&mdsc->snap_rwsem);
@@ -910,28 +935,7 @@ int ceph_update_snap_trace(struct ceph_mds_client *mdsc,
 	if (first_realm)
 		ceph_put_snap_realm(mdsc, first_realm);
 	pr_err_client(cl, "error %d\n", err);
-
-	/*
-	 * When receiving a corrupted snap trace we don't know what
-	 * exactly has happened in MDS side. And we shouldn't continue
-	 * writing to OSD, which may corrupt the snapshot contents.
-	 *
-	 * Just try to blocklist this kclient and then this kclient
-	 * must be remounted to continue after the corrupted metadata
-	 * fixed in the MDS side.
-	 */
-	WRITE_ONCE(mdsc->fsc->mount_state, CEPH_MOUNT_FENCE_IO);
-	ret = ceph_monc_blocklist_add(&client->monc, &client->msgr.inst.addr);
-	if (ret)
-		pr_err_client(cl, "failed to blocklist %s: %d\n",
-			      ceph_pr_addr(&client->msgr.inst.addr), ret);
-
-	WARN(1, "[client.%lld] %s %s%sdo remount to continue%s",
-	     client->monc.auth->global_id, __func__,
-	     ret ? "" : ceph_pr_addr(&client->msgr.inst.addr),
-	     ret ? "" : " was blocklisted, ",
-	     err == -EIO ? " after corrupted snaptrace is fixed" : "");
-
+	fence_client(mdsc, err);
 	return err;
 }
 
-- 
2.53.0

