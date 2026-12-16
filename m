Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441165;
	b=X6Tf9Sz624C1W/ywF0u7js3bPQxgsK+CtewLLfNsgnr3/G+l92albPlMqz2selmkITZ/
	 zUgC7l4T05vyZhyXj3Y9TF3vxvOisZKs/CYXb86cDYyTButTHK4PHwD2EmjFsj6WFoHM4
	 RsX90KLq7dmH03/7p5Nm4PJdHOwIq5lULjW5sb2fO8GPHLRtKkCE0g5Q1q/e8jcfki/cN
	 p+2OyAzFMQzgXT3ewajmhwwtnn4hb3ZKsTVs4/lozkXoF208udfYOwxucwFgG7Nbi38Ne
	 gHNeD5KRAB/gvMcqgw6FvrloMjj50Z4H7vVJ0FPR2wYeCx3+xvAxCzveZuc0u6t6fHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AQ38LVTzQSJMKId6DsgTdFns6kUTfn0oLtq63qYculc=;
	b=GyJmHFrpgNbreuXZzbZ5tJ0phRDvZCSEpKh+RYarJjdNGsJGouFhGv7vrTBuT6CFMIPr
	 DcbLX2IGk/kQuSQOzuih2+iof6aQZ45+V4ej7igX6WYQh4meNd8/M4uq1ajWYd0X2G+ow
	 AmxLeHCzswldLOvrU33RFgwU/nYZmifn0ss50icqzbFnDV7aE4RTHqI+3Ji2EwhR4uQsR
	 SaiIJzs5DaRbx8FtFG0hJgRSmPkQQo6Sm6mHF5oQo7SFaTihQOCWptFJPhYNOvHzZk4ko
	 ueueDAXCO4T8XfVCLrQ7b/gMw+/WgZq2XtQB53dSdy7Bd8H97cs7zp2GrJ2RU55j6JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=NyY0Xwef;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA0B5606A68F
	for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 17:12:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA0B5606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=NyY0Xwef
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so16707405e9.3
        for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 09:12:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441162; x=1798045962; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AQ38LVTzQSJMKId6DsgTdFns6kUTfn0oLtq63qYculc=;
        b=NyY0XwefBJOPAO4BdKObTsKLe/3oNCfv3D1ATRXU7SsLBV+E7mHvRQkX/Pdeo3h4vS
         dF2xK2MgMjRtO4yypmJO03zrfnntdez8mXVH8DKQqZSuKm3poUSa61H3h2QgSmn8NrwG
         JaUy4co0Mv0A+hzfsaF6AqP/+cnqnrW3Pv51SC17moSlgij6DDbfeMhGwzTv5XgGaKZC
         8/oMVUK8mlBkkaQU0cnnOuujEiCVdM4225bSjel4HtX2fP/yrGXm3L8MjRs3DpwplRSy
         GdQpCXPYWo5w7FesYU6qbY10f5JGTE9yfoaHxYmVlUl3vyPOAdikysI/THZxozQSsJ71
         QqoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441162; x=1798045962;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AQ38LVTzQSJMKId6DsgTdFns6kUTfn0oLtq63qYculc=;
        b=UxPQvIfkUf99jHOPAAWJ8urUdXqI7R0aobCvx90vtesDyvhzrex00WK5SdQmWUL9em
         i0au1B+00b2rAX+RrhjWG/Wr36eXOFVKadfMHx0MuzeXoBDVd63UgznF0xNV5RGXQFYs
         Fg5yCjJw1a5cskK9C7a8qQBQFnN1wLK0AdCC771QqD7HmAsDTjkkaI+0dfHkqctM2G2s
         M3RV1+LM4OUR6/YW5uaE7iM+qTe+8uAgwIHWorcJ+yO6IJ9CXT9qzzmSbfQyjDZTvvar
         SSGaoePimQsWCfrMy/U6UkiyzQTo1tUD5AMlimexxekb52AlpT8VveQfxi9Xsp82ZHLQ
         9e9A==
X-Forwarded-Encrypted: i=1; AL+hErG9xBkL7SiX5uIXKWYkP1bntIenjzDbNpeCiCOdZLW5R6SijhNtGI+aZiEQgLtPhSrExklcyedge85M@vger.kernel.org
X-Gm-Message-State: AB4q+uGbKs9mAi1n93iumX3oxmASPZSoz/5ebcRFh5hBtYs4CmgfcK3v
	PVlM/eD53ujigtKiVODBazaDfcct6R9G6FOSR+/ckkV4oAbc95JOr+9HEfzpbK+1XFWe3wAT4jl
	LGv+lXws=
X-Gm-Gg: AZFdTZe8skwOGJOoafatpnsQvZrmy8cnISQrojs5AoRY0DQ8pe/1NAGow23q5LVzeBn
	Rb8gVTYTc8DMM7DMDIY11xNyQ0PUnER/sWloVe7elQAuQL1z7rK8k461WCqOfP8l5RGzCFGhcB8
	mDwtPIQgimAs0LMOK6wtivOH9wFkkixCSziODSsuWbSbpRKb5sDNjGTz/iYHap6Gkw0l/b7oy5F
	LCaEfr2hDqHTHt0z+BA81W7AqUuKIjikXao4zEz3uv5Az+0bY8TYu6gBJzm+v1vKa8JfYl8Arz8
	izpf83C4nqPkpYrYkSlPoX6KQdIbkq4q7fteiBao6UcbVoyG4deGEhyNc7jtnkzEWcR6ELqZXj+
	U0AP/wU2D3E//CPNV+cseOp6AVfagiov75QPuAMDKku/iCsCk379CDCL8Bjb1fRyUz5Un0S8XPZ
	jA7Wwfrnp7cU0shTooX3gJ4VGpsIh1Ci8UHDkFK7Md6CJ9i1lsrO2iwm2cn77snwC4GxCXRs0mJ
	gC1q7+RQ6bhVTtO3i2bkymeg+oS+G3TKEgsdIDpCcgUv0rQf/MK0PatLlBbYrKHPsHwFLXWgV63
	W1AF5zsDBWYojCththIVabnZ7VQ3DIsZmHMakqZVLd+/mXsmo7h5mQz4kdbLZJTdlZnydcTlFaV
	poJmXeqdGGdqNCNzZWf3zRikORet57MZfKe+fRZ10IJJJ+L7jUQ==
X-Received: by 2002:a05:600c:c171:b0:4bc:19d3:778a with SMTP id 5b1f17b1804b1-4bd92bfb86cmr54951705e9.0.1797441162332;
        Wed, 16 Dec 2026 09:12:42 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:42 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 10/16] ceph: move the snap client fencing into a helper
Date: Wed, 16 Dec 2026 18:12:18 +0100
Message-ID: <20261216171224.1546604-11-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216171224.1546604-1-max.kellermann@ionos.com>
References: <20261216171224.1546604-1-max.kellermann@ionos.com>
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
index d87b3539c342..26b3634c2cfc 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -778,6 +778,33 @@ static void queue_realm_cap_snaps(struct ceph_mds_client *mdsc,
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
+	pr_warn_ratelimited_client(client, "%s %s%sdo remount to continue%s",
+				   __func__,
+				   ret ? "" : ceph_pr_addr(&client->msgr.inst.addr),
+				   ret ? "" : " was blocklisted, ",
+				   err == -EIO ? " after corrupted snaptrace is fixed" : "");
+}
+
 /*
  * Parse and apply a snapblob "snap trace" from the MDS.  This specifies
  * the snap realm parameters from a given realm and all of its ancestors,
@@ -796,11 +823,9 @@ int ceph_update_snap_trace(struct ceph_mds_client *mdsc,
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
@@ -919,28 +944,7 @@ int ceph_update_snap_trace(struct ceph_mds_client *mdsc,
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
-	pr_warn_ratelimited_client(cl, "%s %s%sdo remount to continue%s",
-			    __func__,
-			    ret ? "" : ceph_pr_addr(&client->msgr.inst.addr),
-			    ret ? "" : " was blocklisted, ",
-			    err == -EIO ? " after corrupted snaptrace is fixed" : "");
-
+	fence_client(mdsc, err);
 	return err;
 }
 
-- 
2.53.0

