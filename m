Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596742;
	b=r1UOEq6T7L0LgrtzMsLUDiYd5qbZTX44eZN1ex99aRJNiRNUBBBEPOVxwJ9CFtU7ZUaw
	 n9fTPSpkvlskYxs8SNRt1c1ReZJetW9VM72qhqO561R2H2TIUiGhRinBMMTH5A4G21rxq
	 1EIFdOqYcM8TfafW+Frj0oy53BgUTTuNN+cH56mZMKXWK6c+gs+DvBRRZlQ6DQSlNz5aX
	 14C3gY9jbxjZceS8Kk+LdVCF6VSJtYm5TyPhoR+zeh3Aez7T+NnJHyf5lBSKpSB2wCIaf
	 9o0fWvtgn417HuLivn/YLNb1Xj9hTHntU8zSFbBgYoYQMGhYIxdav+t9ebqRO5ewAXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6zj8J98JcogSoF+TSySoJj/yKgtXcl6S3fl90dMVVuA=;
	b=ylxbnAaD/awiEt3lTEUl8M+VrVGxTmU1owv4NKPUuCYCnQ2KlmOrtadWMCE1e9zeTfQd
	 2gnXxFR0gbNoDCwqMFtnsDPMtDQG1qp6Ns4LHXzP3tW3Pd7XwTwxBy/Sv88uUNFUyC657
	 ITq9Wxle+wbEI4UoesRAL7d7wAM2mNSjpdYmiLNXf4BiWejqbqr5BXCBQulcCIP6bUdWf
	 g5iBAGVmaWnuKeXngEYFnnABsi9WI5FSH8eryukyt1JUBSwdwefKj2NTWhiCrUKJq0r2p
	 xNAgknaD99JkD2+aNS+6O4XkQicozvTudAQqxI7nsRJYQzM+3bGYda1ba/KWnepcbKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=TCL4zp4f;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DA3660A3816
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DA3660A3816
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=TCL4zp4f
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so15538325e9.2
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596741; x=1798201541; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6zj8J98JcogSoF+TSySoJj/yKgtXcl6S3fl90dMVVuA=;
        b=TCL4zp4fsHCtvGUV6kX47tadgtfe/mB+wF2kgWCX3FeenJRUk6/vOUzj2wpc282xRp
         kCxUQZobNqDidy6s6rMSxXxQuACuri+e31VC6zpXXJNdsMn6EvoNfXECmuSLyTXDoiMf
         azlclF5lYy/Pr3Q1e3M1QTFnTFpo9fAzubUcthiUPSCZH++/YhW6Sg/dBfs+doQjqTDC
         HmtmLWumB2a+Lk+NA+dKd8i2CLpZtBRayXgURTfhyh5zQhCUwV8IuHzIkwePYGoV/Fc5
         DXh7ExRtSiXKxpJDJif1Lzno/HbftxFVp1vgwsACcrqPH96qbotSeXPYk18Dudle2XYq
         ym0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596741; x=1798201541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6zj8J98JcogSoF+TSySoJj/yKgtXcl6S3fl90dMVVuA=;
        b=R7dwCAWS4OSwUl0FkKY9FTiK9ZmcIi79U6fug8n5sAVLpoTvh0Xc/yXZg553KQnR/s
         //9KIat8VoNpsYscSbRLBUmDKfl+COIyIC61aeW2+Q+0QiyrHVkC9JoEFnH271Merk78
         ip4YNRXmZIRNbkJwhC3l/zrhRgzFR4wcSKSlmg4BGe9JzobtQM+HNZg/HzglUZEawmwc
         BVmmMegXMkk7oBlAA3aMF3avJkBmTD8F/c8I4dPU67ZaFl7p7yD3wskymNSeCxXQs1eR
         T0QX4zirEsKNAns1QXT7RORzbKkutbRpMfeSszuEpzOniqwNh/pVIEVnX+oCmrwuadrl
         Qp/Q==
X-Forwarded-Encrypted: i=1; AL+hErFlGNw3MYA/eVA/qdI82jncRnXTThuEzvw9V0b0uU+OeGEXQOBxkTNk23WN1dyCY/8Fn0zXVuAr84VG@vger.kernel.org
X-Gm-Message-State: AB4q+uHG1VIedmxRX+ibTjLUsIJ1kQqVp7QKRDFfVYOYii7e+jYns5tq
	4VSotZetlgHyHVkZyRaWoFFhj23bEyLlos+Ox0ZBcmtWf5G1r3MuRuo7f0xraRMdg+6bGagGBVD
	T3uf5lHQ=
X-Gm-Gg: AZFdTZeB41p1cao7VIkhhhJi4O6vXQYXZJYnA4MFbv1OfOA78ZpKNhEeuvEIFF5IM/m
	2CLKjWXGe930NtA9mW/znemgbC0rq/wAF7leJYXSk72RHRxPZsg7nbK8X5F670mBnoPrzJfz9x4
	3Z0XxvC7oAHxwCN6tAdTDgtk4gKkjlKieRmvyzHIkLkKbDss6uyOCLEYSBEq1LRyeZLd0P0Brif
	M6sG7oCfWpzOu/z1V/p8D0BMRHuzl/tkPWU0PyBTCEjwPHLuFpz+qZZu5GjzkXjEElx16b4vDwR
	YlciqADC8kWyOFY5r3HIA0rtJmnhZyegy6Xn8hgI6j4YdMqKe64yUHrSnMUXQ8F8lrdMwpWF4mz
	132X1+NGQAd5glO89quvG+cpga/9RKWCF42tZyDiFVHHUGeYoGyGf50jYujeGrWHNu37oIMuqiP
	Ubjxsu4yHb0khZKJlqwYU/5E8743aXeQTfPAyWiL4UwjWb/9q6z3Mj8Dx8yY4cwA0cdYaAW+keC
	wzHO+NRIM5BgJdCTDdZTn+UWwT7ZgZBCgm9otyotr/4zipf2Yml+EvhOvHgtspAfhYROnjQyqlF
	ck3HUq1A6KCa1ik16QwvmnsP4Xzk508axz1HmoSzdnwuHa8wR/zcSVkzpjgRS1lU/WF71O0fa+6
	3/k7FsH41CIdCdOb1GDzCKi+gScfIUnGSkeBDK4lqaa8ltTwaX71sX1z4QTFNYGAbhvieTcSR
X-Received: by 2002:a05:600c:a0b:b0:4bc:19d3:778a with SMTP id 5b1f17b1804b1-4bd9dee88c5mr88831195e9.0.1797596740604;
        Fri, 18 Dec 2026 04:25:40 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:40 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 10/51] ceph: don't look up a new r_parent with ceph_get_inode()
Date: Fri, 18 Dec 2026 13:24:44 +0100
Message-ID: <20261218122526.3429257-11-max.kellermann@ionos.com>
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

If r_parent became stale, create_request_message() replaces it by
looking up the base inode of the encoded path with ceph_get_inode(),
while holding mdsc->mutex.  The inode number is not pinned, so
ceph_get_inode() may create a new inode, which is returned I_NEW and
never unlocked; releasing the request later does the final iput() of
an I_NEW inode.  Or it waits for an I_NEW inode that another thread is
instantiating, which may need mdsc->mutex to finish.

Take a reference on the current parent inode of r_dentry instead, if
it is the base of the path.  It is instantiated, and igrab() under RCU
fails if it is being evicted.

Fixes: 15f519e9f883 ("ceph: fix race condition validating r_parent before applying state")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index c0fb13250ab3..1e8d8a8c7afb 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -3316,8 +3316,18 @@ static struct ceph_msg *create_request_message(struct ceph_mds_session *session,
 	if (!parent_locked && req->r_parent && path_info1.vino.ino &&
 	    ceph_ino(req->r_parent) != path_info1.vino.ino) {
 		struct inode *old_parent = req->r_parent;
-		struct inode *correct_dir = ceph_get_inode(mdsc->fsc->sb, path_info1.vino, NULL);
-		if (!IS_ERR(correct_dir)) {
+		struct inode *correct_dir = NULL;
+
+		/* no ceph_get_inode(), it may wait for I_NEW or create one */
+		rcu_read_lock();
+		if (req->r_dentry)
+			correct_dir = d_inode_rcu(READ_ONCE(req->r_dentry->d_parent));
+		if (correct_dir && ceph_ino_compare(correct_dir, &path_info1.vino))
+			correct_dir = igrab(correct_dir);
+		else
+			correct_dir = NULL;
+		rcu_read_unlock();
+		if (correct_dir) {
 			WARN_ONCE(1, "ceph: r_parent mismatch (had %llx wanted %llx) - updating\n",
 			          ceph_ino(old_parent), path_info1.vino.ino);
 			/*
-- 
2.53.0

