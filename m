Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839560;
	b=V6+s/IAJAveXgiv2SPKFYcQsRZd3/3g/EgZgo5DrtzAkHnywLx7zJ8I3R/wWFhODPPBJ
	 Ap50YZoDYvK2fOse9POaPI0NAkRpO5wTyD0F7FKX72ywATxrd2hD1XzCWf7Su47mccp/8
	 95S+KM0Vsb1WUv43jeq7LhYqaOtnsKR9sPLMpwB/OeFVtESEcxCtMBqXMtD3DuBbQSYyk
	 b6lzvm39eWLMNBjtm5rRL1cAGCbJ8qMiKYYZxrz9o3SFmFroMFOeqCTPdrBAPLyk90VD2
	 6+h2Cf8x1/kkkRPETTnM5h7q+4I0sptB/KKx3Puu4iiAjnGHBRaLYg4de7gV2ov4Ofg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VNfozQwhtPjQP3YM6hLar7+VtxbzyiQa5kOuDpGX62c=;
	b=mFjNotWxTS0Ec/TIrhLjevmT8PpeG+R6MLgtbgGvzQqjRQnl/09sEg3HGrIvNoepzX7I
	 KC9kKX/5VzcFg0ily+LuAOSHeSBpEhiL63qU8SjzkPRqEo8alXTMgUEhhCbA+RmCKmJbw
	 Fy/ub40ou2I6I4ZWFJXdg1eaH3Zr18nIHAMdHcyj+hqVcAkTPpvgtgIiuz04yf8oTlKLR
	 5KsNiUCpRE4EfydGJmCMI69zwkUACXtXzkaz8lY0PVPZYrUcNaYc+vBk8OTk1WxcDdq8+
	 RAkAC47D0x33/M6GNH13THXIWmeJI4pxq0ZAgpxu1TP8djGZWjk9TFN+ggMq8k1MnUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="ErA/fylN";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1110860A6F71
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1110860A6F71
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ErA/fylN
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so2597525e9.3
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839558; x=1798444358; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VNfozQwhtPjQP3YM6hLar7+VtxbzyiQa5kOuDpGX62c=;
        b=ErA/fylN92ssgjAxBS//oSofhkcFa/EFYyxa1ITkHk9RBPZWNxuwjl3wEt0n4NBL7P
         tmaUnJgbU+haP5Owlfr+uoRrZxyQqT0fAOUQHIBoyb1yQs9iSr6xV8FjMI7Jfw5Sktoq
         ySs4/ZG7x6KrM5lypuCqyLc056bFoqT2xBx5WAa5K/9FtKx2sdf8jKRLpVvbzUg9bU25
         OjQBKA2g3oc1HwRpHlknMUKvRI1+IoqtUq0LXDruC4PeglZdk7Amwzj4fm+OcNFfVXh+
         L2LT7quDx1vLTEj+tvQB8FM1JOyO3wzs7OH+NfQMj66PtZqunrAYyMcPic/G2XlBVc8e
         DGJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839558; x=1798444358;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VNfozQwhtPjQP3YM6hLar7+VtxbzyiQa5kOuDpGX62c=;
        b=En6mWP6IJ6Q5HXyMR6+FVQPuWWno1CAVrxW5Pe0XELFWvEh5Taa18Haq7zgvMgendt
         c4VRbULdCPnKdZkeHrDQCVmbKWRAEg1FM/i187GL8adbpfofFC0K/7Hac5xKA2okBBA0
         qO6jLe/UAL2JZicPBIQ4SsWdjGH2HF+4a063gcdsuCj+ZchCO+f+KV0J86CvhqEejbNJ
         m+40sXSeenH8X+kDX1PQC/4Xjj7ekypfT+Z27LgeJtmb50L9dxgXJwDJbHj9m0mqc/ew
         ZqMPHQ45g0qvWPxyvMxhXjomWIPK++o6KwhUPsjScybJ9EUEWw7uY4T+M3TK1KQsmCZ5
         kurA==
X-Forwarded-Encrypted: i=1; AL+hErFXupJYNqiODLhGBf0j52Tg8/y6XOafZyhG9kejTjhd5eHydUbi8CVo8cH+FKNxjqefs0qxBxM2J+Q8@vger.kernel.org
X-Gm-Message-State: AB4q+uG3GXKWjrTGI8c+cPnhjPPrzAVkIBj2iaQQp2qDSTApSdQnJXiF
	r6LDyiksB+FST5MpIwAPxwMTaBXALNA04CbK9r+AuUMwgw3cjpXzkzYD1lrVe3n51aY=
X-Gm-Gg: AZFdTZfP3nO9Q8rfvZ3/MySlWx/Ej5URPTSpwnx/Y+SAh2l8vo57/r8jm34IcbTI8G7
	OyS6x41fnxlPR2tuF6y5mXByd8ou2HrWzr+8SsuYph9ZoSNJAbsNSSRApG3c4yfBTkYICWJrfny
	zZJQ/xNHncnReOCdQy2iz2JKcwFgC7wN8EmyDuCYYdzU42/dQTxotIBPNIYkR18ypLdfQP8r5X+
	f/aJblbfoiwpmdgu1QvFl+jf4AtW7AIcF2qhyBadpKevSUUo7S9kTWgkXdFDekxin8YuJOgy56J
	d6wjb9mcvlrC6aazURlPM+DPSGmVac40mGIsR3AtwLMggbWbXrbFvh4s1hgRXuHV2Cqgcd71qWn
	Kv7C3+vaIZPvj9umoXlgCX+LBArMH/xHmkbvpYrfy6zaWAaGNTZniRIXuQ57Shl5OPDC3Fac6W/
	lyyHt+dfAcqcMqGc1IEk/WGiBOeF6AlODoA5EnK2X4PBDxqtHNiyg7efY/r32qvlUbssHAoYUWG
	b8t2n0RdZ0tQ2cWQQTnkV5Q5bM+q08VN9Mt/aFw21CYSmZjTtaN9tiA/AGrh4xRXdv4+WGbDERs
	eKDRjSh+zyWJf4xw11cnqxByVePhQrZKfHC4fzzFQqN3Lb2I+iER8VFvtH1+jpRnQg6aE3q5kob
	E7RbiLXQYxh3/L3EtTC3vkNGGLBbUUjFUqDJ8CkR9Wqff0w2MnA==
X-Received: by 2002:a05:600c:474c:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bdb2555f4cmr104933955e9.19.1797839558494;
        Sun, 20 Dec 2026 23:52:38 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:38 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>
Subject: [PATCH v6 18/64] ceph: count only hashed inodes in total_inodes
Date: Mon, 21 Dec 2026 08:51:23 +0100
Message-ID: <20261221075220.308494-19-max.kellermann@ionos.com>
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

ceph_set_ino_cb() counts an inode in total_inodes when it is hashed,
but ceph_evict_inode() uncounts every inode, also new inodes that
never got hashed: the inode preallocated for ceph_get_inode() when
another one was found, and unused r_new_inode.  That makes the
counter drift down, and the inode metrics reported to the MDS wrong.

Remember that the inode was counted, and uncount only such inodes.

Fixes: ec9595c080c6 ("ceph: preallocate inode for ops that may create one")
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/inode.c | 4 +++-
 fs/ceph/super.h | 2 ++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index 9992d144a814..ee7074f0b69f 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -59,6 +59,7 @@ static int ceph_set_ino_cb(struct inode *inode, void *data)
 #endif
 
 	inode_set_iversion_raw(inode, 0);
+	ci->i_ceph_flags |= CEPH_I_HASHED;
 	percpu_counter_inc(&mdsc->metric.total_inodes);
 
 	return 0;
@@ -848,7 +849,8 @@ void ceph_evict_inode(struct inode *inode)
 
 	doutc(cl, "%p ino %llx.%llx\n", inode, ceph_vinop(inode));
 
-	percpu_counter_dec(&mdsc->metric.total_inodes);
+	if (ci->i_ceph_flags & CEPH_I_HASHED)
+		percpu_counter_dec(&mdsc->metric.total_inodes);
 
 	ci->i_subvolume_id = CEPH_SUBVOLUME_ID_NONE;
 
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index fa99b0c2ff20..01ef9f778040 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -775,6 +775,7 @@ static inline u64 ceph_get_truncate_pagecache_size(const struct ceph_inode_info
 					      * the deferred work completes
 					      */
 #define CEPH_I_EVICT_ON_FINAL_IPUT_BIT	(16) /* evict at the final iput() */
+#define CEPH_I_HASHED_BIT		(17) /* counted in total_inodes */
 
 #define CEPH_I_DIR_ORDERED		(1 << CEPH_I_DIR_ORDERED_BIT)
 #define CEPH_I_FLUSH			(1 << CEPH_I_FLUSH_BIT)
@@ -788,6 +789,7 @@ static inline u64 ceph_get_truncate_pagecache_size(const struct ceph_inode_info
 #define CEPH_I_ASYNC_CREATE		(1 << CEPH_I_ASYNC_CREATE_BIT)
 #define CEPH_I_SHUTDOWN			(1 << CEPH_I_SHUTDOWN_BIT)
 #define CEPH_I_FLUSH_FORCE		(1 << CEPH_I_FLUSH_FORCE_BIT)
+#define CEPH_I_HASHED			(1 << CEPH_I_HASHED_BIT)
 
 /*
  * Masks of ceph inode work.
-- 
2.53.0

