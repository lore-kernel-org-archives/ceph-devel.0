Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596757;
	b=DIz1xut7LakIxKBr4kYt280XTP3Mf4XdQDWImn+ProDINwY+NeMgN4wPCv9riwvOKy5w
	 ebHyBirVQ4Vxe/hC9l6UBDaub4io+8jCjzV/OSED0Vd0/++3MtvDi4UWVr/BRG9emJGkF
	 r/PME+VRdFRUDeSrm37dExjxiYRs4Et9B0tb1aABnVIRNPC9bt7P5NKJNZCrhIbS/hNf/
	 in1ClS6zmrwR7xKCr8znZ8Rfy6mS5dKgyvjiV5QjFShesMk279YuDmNgzIgPAV6tWJG2T
	 7YEQYuUAeUx+6+ItBjG5JepKj817d0pOQujDJGUQKDA0yJtSZua7skTE8fCSkfKRWhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pwIcOg9HEWkCPrV9j7SMHHjp9q9FnmryOAixRL/YGXo=;
	b=vbrpPgHyrGk+HJ7cw+0vIEHKMKIvUpIj1zNVd68qHKMhjkh7KC9LAsOw6QFVeUnUVfy6
	 MHWufcu70n26YoQ9CZ5m5s9hmm1d+2MLJlNIUFv6P12Xkzdq3WLXPY2NWs10xra6A4TUR
	 UOvas9HKqgjUchivwFjBpatJACeRNuMeWdYzL7xQ6yOGjzWwuk/Wro4uqBXsij7pbuSnt
	 vHWr2Q4JJXS4jSfdgEOMhlFiVJ/zEIqRrcEQKCqKM4tTfdtQQaRZIiSjyIC9DWJyRzukp
	 eelMtzJQtRfDQduGpadElHUHXIrdbvBN80AbhbuubJGPZ7CseHd9noeHbwhjyWym19g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YaYps5D0;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31E6E606EF0F
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31E6E606EF0F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YaYps5D0
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so19008615e9.1
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596756; x=1798201556; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pwIcOg9HEWkCPrV9j7SMHHjp9q9FnmryOAixRL/YGXo=;
        b=YaYps5D0lLEmSs35rOsaxOejfeTstKdxp03fExnYF11zaLrIwQIfFKLynB31+edx0Y
         43p2KORzplsgXW9dh+XV6M5/pUNN7RkDUX+Som6CnDTErohgE5is8KUj3CcS3+aaXryz
         J7hMdZm7/NyiNGB/tXIPSTibFKYrmRzrXLz9Yc7ZQBWQ840GVTBeCdaVY2znNX5uCRbB
         20TejAiZNY9XtotdVsid+B4uQVNFwEQrScIesKNzIiPQ+iNNAY7Qd2ubvzyaR/Z4VCyH
         ghbL+tmayAv89yNBP9mKV5RDTLZjsXE0tGIOny0OaoUpmKr9k8uWahNgFKa8bVJ1dsfI
         WVGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596756; x=1798201556;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pwIcOg9HEWkCPrV9j7SMHHjp9q9FnmryOAixRL/YGXo=;
        b=fj2Hxbzobq7Dbto5L2Bv3SOSzVa4UuzLft1YTf8N/p8dtZNkVXbd/5ol9mi+EmScxr
         LVrhqEDh72QnsZcGtIvhBqcOosrsBxcODGV8wOpOBI2OCt9w2V4d85DJM3sRP1Duwclz
         dhWxwcIKa135vsRGgnJPf2MgpZAUbn+gWxYx+rqRbXL1aho0jTYDMJ2bgtKXBggHm3Hu
         7paO/1HBiiCqqt9+VEHQJLueqbSex9z86uklkqdms8ThUtNweFBUEYc/cBNQ8eqNSVFw
         cAQ8vv7uSZlNmlS5J+uncsL9AhBFr+YR34CYpEIPXSoZjWbWes2v8KFLW61/DOBgIgeQ
         SWNA==
X-Forwarded-Encrypted: i=1; AL+hErFTpSQczZpUZjWBlvUtji7rqNDcgHPt1+XM7WxWD6WhTc7a8f3I7qMraS+58ShvWqPgAyezSj6NVHMj@vger.kernel.org
X-Gm-Message-State: AB4q+uFW6RnzzzxelURCoTWh6v7VIaCEFf0C+R0ALlfFKHYNGjILCALB
	ccBwcEQvOPBPNOfxibLRO4npBzPdCRd1kS92+Lfas2mZNzci6zC1NiM95CCuMAnXpz8=
X-Gm-Gg: AZFdTZde4r9lSWjz47k8VA8bk7a4ZUk5yl7J2ME6iD/M7eFeHYoYLNeApUnaEu4I47R
	xl8XKz7NNhcHKHxNTXHakiY3mxl49zLj/tMGICf11SVR67jOwsAuLTvW3OOyMgHip4xmBbcQr9U
	dXDvl4bkDUPfhEYa4wOnlSexTzjV3ZomCY7pkLbajXN6//TUX4CMRgBaJF5vi36KO9HRmE5TsHr
	1pb+NlMUrBpp80mpQ1rO5lcVwgEcFjtjkcpAX0cbgpzL6VMtXoGCwiRTPNfkO4uyi5z2EvK6crZ
	ku5SfIsh6hes65saXpI55pOPQI7Y0zjJFpPnx4cX1dlG2BfDQcbdUcy2o9OXKp+e7oYKKe3fjZf
	Uyv8nCmThBG338b7xgRhmvB0vGfjk+uSyODpdoXef65WGClkdEx2PIPRqQlAmqsA8YafCWEt4jq
	rkuuKxwc/W5XaGUoV/CUtuth1whgn3yiHdZENUMdxU6O4Vt9NJXCRYyZkk4QKfikS5HXo6IWsy9
	tqgJr9yxP3TmLoATI+K9IP9/sK0AC+3CUvgkmmxDoQmDtVbT1SE0iJU67ICvXgnNSlcs1ja5wK8
	+chbEUfdC0IpP7Fi7DDI6RdMzBgUNmu9xNPjGpaa/V12YjAvsN1nZBFlJ9hpKvjVo9SnpWel6uf
	6Nc6zyCEs9sW1rY7KSBehc0CKhiiapra+2qxNcXeU/0L6acXVol3n
X-Received: by 2002:a05:600d:1c:b0:4bd:7f34:689d with SMTP id 5b1f17b1804b1-4bd9e0c085cmr73178345e9.25.1797596755704;
        Fri, 18 Dec 2026 04:25:55 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:55 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 31/51] ceph: take a reference to the session of an async create
Date: Fri, 18 Dec 2026 13:25:05 +0100
Message-ID: <20261218122526.3429257-32-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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

ceph_finish_async_create() passes req->r_session to ceph_fill_inode()
without holding mdsc->mutex.  If the request is forwarded meanwhile,
handle_forward() puts that session and __do_request() replaces it, so
the new cap may be added to NULL or to a session that is gone.

Take a reference to the session under mdsc->mutex.  If the request has
none, it failed already; fail the creation then.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 4212d625ef7b..f98350741059 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -687,6 +687,7 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 	struct ceph_string *pool_ns;
 	struct ceph_mds_client *mdsc = ceph_sb_to_mdsc(dir->i_sb);
 	struct ceph_client *cl = mdsc->fsc->client;
+	struct ceph_mds_session *session;
 	struct ceph_vino vino = { .ino = req->r_deleg_ino,
 				  .snap = CEPH_NOSNAP };
 
@@ -744,10 +745,22 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 		iinfo.pool_ns_data = pool_ns->str;
 	}
 
-	down_read(&mdsc->snap_rwsem);
-	ret = ceph_fill_inode(inode, NULL, &iinfo, NULL, req->r_session,
-			      req->r_fmode, NULL);
-	up_read(&mdsc->snap_rwsem);
+	/* handle_forward() may replace it */
+	mutex_lock(&mdsc->mutex);
+	session = req->r_session;
+	if (session)
+		ceph_get_mds_session(session);
+	mutex_unlock(&mdsc->mutex);
+
+	if (!session) {
+		/* the request failed meanwhile */
+		ret = -EIO;
+	} else {
+		down_read(&mdsc->snap_rwsem);
+		ret = ceph_fill_inode(inode, NULL, &iinfo, NULL, session,
+				      req->r_fmode, NULL);
+		up_read(&mdsc->snap_rwsem);
+	}
 	if (ret) {
 		doutc(cl, "failed to fill inode: %d\n", ret);
 		ceph_dir_clear_complete(dir);
@@ -783,6 +796,7 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 
 	/* forwarded meanwhile? */
 	ceph_mdsc_resend_async_create(mdsc, req);
+	ceph_put_mds_session(session);
 
 	if (!ret)
 		ret = finish_open(file, dentry, ceph_open);
-- 
2.53.0

