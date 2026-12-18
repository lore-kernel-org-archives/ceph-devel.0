Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596758;
	b=dMcUj2tHqWeRNoZDWoaTvtQ7j8hCCurmGXfMbcvBHjF3Zfk7Gac2bxa88SHDPMICITup
	 cNYRFWJ8hrw+bo8q8BT+yNF++NrJIGDbm/WKQp+o/VYLhNJsX0OqIhnEZWLHXopELScQz
	 HLsVlNCRfzzP0zz6mvrqTB/Qsp8ftUdNXb3YmhWkCtEjbyKJwWyHgPN3FrLQnRVSzWRiX
	 ko4KRbJztNuLCY4+/9BqprBzMzU0ts4+y1oN8HREBxkzbrgn/X4nGDFIQuF9//rmM9yNY
	 UGon2RZ5qgMmAYSSrLfUf2w203TDvKDpc7KUrf+coaDhxhXr256CurGZfkgFVy3Y9hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TWCs8MdTUz+Z70j37uyUNAOgIpyAMzRd3PmoExU4KH8=;
	b=tz9nvMPtgw/xDOVXS7CgCVMOP6DOjgPn0FcxYlURkwy7UvJnx08H+eIEILROVfCsEc1R
	 dp3B35KFO9LsmdZB2yrkV9b7k4HcFPQzGtPou5OYQEe5fAQgU88VDOz69v1rYCZUz95Bv
	 mJDlZu6O6COixE8Zy8YZhN3tFmy3290saLVeSZslJjJCgCACkyq+kqReQWdbObGwayUpO
	 Hoxk49PGUGOFO3kd09W9O62B8g/Yo8arpP65RcGHq7dwx3FAtfXhnmeyfuu5zFFJQcUzx
	 DzX0OM6wmHT+FTkpdDW200jS+teO8PGVR+VwzEXtjDBS38mmRAV4Vmzs/PunNQw1hOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=dom3zBD3;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3FDA606EF29
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3FDA606EF29
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=dom3zBD3
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso18022595e9.3
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596756; x=1798201556; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TWCs8MdTUz+Z70j37uyUNAOgIpyAMzRd3PmoExU4KH8=;
        b=dom3zBD3bAsVpwdHcbnZi0DftgMqFaBsX4KzZ1H/X5tqFGL7nYBhP5eBkVakrxR6ZP
         i2oEmZuM8XvBrcXQGhsHTukXu8ONFPUzimFrehl/j70X7x3qoK1WhrfKquOWJxcTX89J
         p9p8V1xfdatwrddTd50GK9SV996Dje03gszmhjchpiURPODdYMRzy1QrKSnZqJ2o0iJh
         nI+pEYh2Lo7EshLa9JSFh9JBWcf8Y2S2X18yy1Lmgvk8S2r7/EZAMTsqsFc+mUo3SdIl
         LaeffWix7mgYa5TULqFW9/rFtZop/IMvbmGqu/uBWyqk2fO15RbCsCqUrkt7OJHhL5M+
         PSZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596756; x=1798201556;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TWCs8MdTUz+Z70j37uyUNAOgIpyAMzRd3PmoExU4KH8=;
        b=zMeMbG+iMJWCF37t3sbFeeI6FUr2suG9pshloVh+QvUkCD0vKHLNp6qpqIAbblqZn6
         tfLznW1CIDGHjaq9wSyvGAtdHP9Pd5VO41Azx3NjqYFz1aaLycTtt4DJf51FqOvBqNDy
         JCX9dPeVUxu69E40/jLFAUp0DH23gjVPuDhm0qBfacFRSjy7tgmp8a90ri+PZBhWTBTW
         4/meVoPyTOMyKs7WHPeQfp2RsY6pflymxNr5XOCcMZIKjTRz+ilN8pU3p7hmvunEmuVZ
         YfuuA2HSPBk5trUGnkBZN594hMWJiJYM3b3vWxRNfOWMLB0KZIutsPLwFOmdDg83qco7
         rYZg==
X-Forwarded-Encrypted: i=1; AL+hErFPUxQvHh0X3UNr/PFzwhJDWg12Xgdjqc8B2DyEzB68ew+o4+8YQUhaxp+VylikS9voedqaup4y498a@vger.kernel.org
X-Gm-Message-State: AB4q+uEP2ijbhPo9oDPr6iROhwWggAN2sQBsIP98lXh8ZBMPBkQMx0er
	kxyhXBrzKHXYJI0bF5nvk52bcLaVraC53vpDmrQIaQiJtrVuGe1x9gHERkTCOzCsC8c=
X-Gm-Gg: AZFdTZcLrndAZ8XyiMHVHRdpY91cshIDfIPEL3rl/tcDUfIsqm0CV0N4micZqvWP6Z6
	n0BMRqFyJ7Tu5GHaQTae/DZWuuqdGpmyapk6g5ECJxOhy6EpgdC5oDnEooNnekjV93ekPP3yMAG
	WbEbnkUO8I2gHEjllTbD4J2zLOMobb+QzIhEzPDKbxl2KcDiEFnzbqOMqKPAFEiBekNbX0IJNwH
	tY5VXrs2iBIUpsxBFWHVnIdlDZQrWjLhrs31XQYuTll2W0LSBqE5Nmk5LNsWHGeRU3/Zg1VcSsB
	1AblIKiaqpzpe16fvD/8oO3KkdZRunywY52iJZbBGd5MWJK4bhOOrmSV6AHOFOYuKKgNwVRgtZH
	loUV9uWaPPC3jb2bl0LWuw5eQed7TwqtabQDGowx8aoCrpLE54MXKB1njLYQ2YBUCXYiXrQ8KCe
	zORLgk6DgiIN8B82qh5PUyJn4p/hQ/VWUzR0xYSSlCqleIs0l/+YEKOyoTBSVivq6sLBJgerS6Y
	7P0lRdlVtCHuQ9+t0li0Jq7NcDWenpCDN0Q1uXxzkXo9CHAOnIVfaxIalOzxiyhDp4EmqYWBZYL
	45dfXtHb7oEx7gZKx8Fs336YlmBfbYkZ2QKF10eudY5OZb6WOFY9ryY3YYXV3gbXsXsdcUyVwKe
	BpFa4SQYY2JRoVYMRTJQYmHTd7khnDXvwa73xWXmF+t2/OFDNEzk=
X-Received: by 2002:a05:600c:4e54:b0:4bd:8a16:c794 with SMTP id 5b1f17b1804b1-4bda5f3fe98mr30669195e9.11.1797596756335;
        Fri, 18 Dec 2026 04:25:56 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:56 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 32/51] ceph: don't dereference a cleared snap realm in async creates
Date: Fri, 18 Dec 2026 13:25:06 +0100
Message-ID: <20261218122526.3429257-33-max.kellermann@ionos.com>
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

ceph_finish_async_create() reads the snap realm of the parent without
i_ceph_lock.  If the session of the parent's caps is torn down after
the request was submitted, removing the last cap clears i_snap_realm,
which is then dereferenced as NULL.

Read it under i_ceph_lock, and fail the creation if it is gone.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index f98350741059..a02f97f8f66c 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -688,6 +688,7 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 	struct ceph_mds_client *mdsc = ceph_sb_to_mdsc(dir->i_sb);
 	struct ceph_client *cl = mdsc->fsc->client;
 	struct ceph_mds_session *session;
+	struct ceph_snap_realm *realm;
 	struct ceph_vino vino = { .ino = req->r_deleg_ino,
 				  .snap = CEPH_NOSNAP };
 
@@ -712,7 +713,11 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 	in.version = cpu_to_le64(1);	// ???
 	in.cap.caps = in.cap.wanted = cpu_to_le32(CEPH_CAP_ALL_FILE);
 	in.cap.cap_id = cpu_to_le64(1);
-	in.cap.realm = cpu_to_le64(ci->i_snap_realm->ino);
+	spin_lock(&ci->i_ceph_lock);
+	realm = ci->i_snap_realm;
+	if (realm)
+		in.cap.realm = cpu_to_le64(realm->ino);
+	spin_unlock(&ci->i_ceph_lock);
 	in.cap.flags = CEPH_CAP_FLAG_AUTH;
 	in.ctime = in.mtime = in.atime = iinfo.btime;
 	in.truncate_seq = cpu_to_le32(1);
@@ -752,8 +757,8 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 		ceph_get_mds_session(session);
 	mutex_unlock(&mdsc->mutex);
 
-	if (!session) {
-		/* the request failed meanwhile */
+	if (!session || !realm) {
+		/* the request failed or the parent lost its caps meanwhile */
 		ret = -EIO;
 	} else {
 		down_read(&mdsc->snap_rwsem);
-- 
2.53.0

