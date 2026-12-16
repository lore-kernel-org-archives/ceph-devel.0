Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441159;
	b=qDPV+Yp42f5M0UVRcOVGs+f4J1vlpvUE6sWNg5T6NHEbn6wq/uRfVWPWpi3xHCIcYaSc
	 IDanAXu5I/5TwzH8znO92sN7ayBLEwmGI/p4sylgkp6WnbgrQQq8QwlxjyyPjPOeaDYsk
	 eq1qZmk4/H5tFMML1C61+NRb25+nzZqMyHObeLb9Hg9N4dTlQB/53Jh7VPbHAKOAZPyLn
	 +5k9Qs12mEGAdaKX/IgZc+SMh3ze3Do35QCjpo8kmTwbhWK2mW4qoGdXE6Mt/G901wd1J
	 4qKFnRNHu8ES5HwzCWl3Q5tK3l8AX616PWN67SvQCH/FObruLShivaoF9mzhWBXVxrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Eq871tOT8KCDknq2fP3ReUG3rNZh2Zs74XV8mUBuiOo=;
	b=1i0JPgP42njtC/yDxNxJDMKmhv1bYTlOze8gU6x2S5OMQj4i7rY7eJTv25bV+rg6Upzf
	 a1UgIVx+IBPL0LNLMyBtlSrfPRc1gX6+Ndug4Impp1bf84tlR/u1JXknUQ0FxKg8pbqjQ
	 K4NZ1o1fFS/H1Q1z7HR8NPGH4eCxXMMx1TcwoSlpNk0JbdHGpE9DNhVu1SVrGJzxr7vJi
	 9rJX1vFUa8l2MJurzemm9hbIF38ekGqtS2VM+QGDtYtsekojC3HeDT+uiv1zTfYjnD+02
	 NIUb6HaV/nAYkOGZ9/ROcQfxI6WcyyR93VspUMyTTmqWuduW/NWhXZR/Rf1fGViAlbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=LWi6YRzU;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 973B7606A32C
	for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 17:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 973B7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=LWi6YRzU
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so16284585e9.0
        for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 09:12:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441157; x=1798045957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eq871tOT8KCDknq2fP3ReUG3rNZh2Zs74XV8mUBuiOo=;
        b=LWi6YRzUoEedMVPZJVJ971TwkTG1myfxAurCc0oox2ytSt3/GyPmkJjlkdK7sR6aFl
         5/Vy9jqs1dM1OiqYqtib2YGRPUx27N6ngJ60I/DatdFxLMKwoHV+ZO/hl7hadDezpVWm
         o2bMt3yji6oq6qm1b0VMO+bmsHE7ORYD1Y6BJ7OTMo7AkKD97eqEDwDRcCmUonPUgg59
         lhVMBXRAHuKE6rFGM/fOdMsNAi09FHTbD7RYMgFaKIzDHFVkgGe77SatbNNTcvhg1BMD
         dp5kxz6wtPfXz4BjhbVG9R2sSuhnxYJYmqGfaHihV5TU3znS32XA7K3s9KYgXiB05bGS
         j7FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441157; x=1798045957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Eq871tOT8KCDknq2fP3ReUG3rNZh2Zs74XV8mUBuiOo=;
        b=uvtD5EoENMtnWfIpoHj52rpMstTOLFa+2LmbXNhK6/ts4sN7tBYZvzf6Klt5rAkv74
         OMNI6gir6lH2oFY/dXDsOesaOi8QpW4nFsCFFPpUeE/Bi/NR9j/yRaBF/uOqH1dfI9Y3
         Yv5Dd1OGMinPbyFJ80SNCw9TGNHQ8hdX6hwFTk1T0+INabwmIrePqQfE+NY6HLIOsBMr
         rHODXwQ7zZ+DBeWtPHEWYC5qxCcdDivzeDlh2UYWWAsuO5lnFpngx8yaZ5J9eySOiHvB
         KPvLWkU5sQ+fBBgMFaYcqLwFd1fONA7kS/aCMolDUkwOQIwjUNJkRxn0M7Dr+FQKY+3f
         1DuA==
X-Forwarded-Encrypted: i=1; AL+hErFJg7X7PHPOsd0JBnZW5EUBwB4DmpxpQXTrRtgN9ghuKjHH+qTga62RwyRkq3f++BxiMrao3RO/odHY@vger.kernel.org
X-Gm-Message-State: AB4q+uF0llAduy2tK25pdt2keeHiPwzaMLPKOACtfQZQeicAUbTUxVRR
	akzgPMET+lt26lrYYff75lepmNF8T2FK1vzmi0zRuE8Wb9HbhlFKLUIRBITqqIq+wFM=
X-Gm-Gg: AZFdTZf/zIfNPkVnN1KC+uS8eg3mQIk/iduUrFN4GSjVTpD5Go30ZTcfF9+MczsaMLE
	I07daU349wAek8qaqb8k5JAPB6CjMj/dgn5xSvtnRgllknN3WQbrjFLKWGoJWHW5gSkedvOX3lw
	gvIztgsZShpQWIbuB+ClgNHYsNBq0RUAncKaf0iEoeINmSs6JkatAWVXkZL4OPil4EvwVLH2uQU
	icOgPZHoP2V19V8e34dF21oYDtXoiRmvdPiqT/olzv7HzEZgqRU2rIg6ubu6APbv3RJvQyCGaR6
	mmnbykITVH75cmxxxg7PMYJcUeHj2YA7u59ItMkgotPd1VGSjvl5OjAY+pgjvrrKhJ3qrmHgOxY
	q8FyZ2WH7jmrkiT522U8jmB1raABWasjODChPSYNE5o3jrdBqosX+1c04EcbAQIjiUHiHGhipSD
	Bap/qcbQulvHYUxtAn4Hv9HPO08WvXKYGEmi+zKYe9qKYujmncW83ux6Ss4uXazX9hV+XaQrGep
	k81OUe1j4WhqFKAhSFQsuFJJemKnyEw5zycZNO+iDEvEZ2iUrVCT6IVx5y0XO55AkgMhl4ZLL/x
	DcVm9DNdoO/Q4dmZcSFo1wrnrghC5nZVj3R5mNFHDcbOb9Qbnuq5AyrJQnODt8G+TG1iqAMX7S0
	5n1PDXyPJ2P2JNcvftfo3RHXsgBOlRtJgefgz/RtOGNUhlpy60x61qWCwR93scAOxclQC4mc=
X-Received: by 2002:a05:600c:310b:b0:4bc:3b44:deab with SMTP id 5b1f17b1804b1-4bd92e699b2mr63976355e9.29.1797441157165;
        Wed, 16 Dec 2026 09:12:37 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:36 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 04/16] ceph: fail new inodes with iget_failed() if filling them fails
Date: Wed, 16 Dec 2026 18:12:12 +0100
Message-ID: <20261216171224.1546604-5-max.kellermann@ionos.com>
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

ceph_fill_trace(), ceph_readdir_prepopulate() and
ceph_finish_async_create() call discard_new_inode() when
ceph_fill_inode() fails for an inode they just instantiated.  That
wakes up lookups waiting for the inode but leaves it hashed, so they
get the unfilled inode instead of retrying.

Use iget_failed(), which unhashes the inode first.

Fixes: 893e456b2c0b ("ceph: don't clear I_NEW until inode metadata is fully populated")
Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c  | 2 +-
 fs/ceph/inode.c | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index b3e6da844762..058f53e24967 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -754,7 +754,7 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 		ceph_dir_clear_complete(dir);
 		if (!d_unhashed(dentry))
 			d_drop(dentry);
-		discard_new_inode(inode);
+		iget_failed(inode);
 	} else {
 		struct dentry *dn;
 
diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index ab5d556dc3f8..6b3df6645155 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -1832,7 +1832,7 @@ int ceph_fill_trace(struct super_block *sb, struct ceph_mds_request *req)
 				      ceph_vinop(in));
 			req->r_target_inode = NULL;
 			if (inode_state_read_once(in) & I_NEW)
-				discard_new_inode(in);
+				iget_failed(in);
 			else
 				iput(in);
 			goto done;
@@ -2053,7 +2053,7 @@ static int readdir_prepopulate_inodes_only(struct ceph_mds_request *req,
 			err = rc;
 			if (inode_state_read_once(in) & I_NEW) {
 				ihold(in);
-				discard_new_inode(in);
+				iget_failed(in);
 			}
 		} else if (inode_state_read_once(in) & I_NEW) {
 			unlock_new_inode(in);
@@ -2265,7 +2265,7 @@ int ceph_readdir_prepopulate(struct ceph_mds_request *req,
 			if (d_really_is_negative(dn)) {
 				if (inode_state_read_once(in) & I_NEW) {
 					ihold(in);
-					discard_new_inode(in);
+					iget_failed(in);
 				}
 				iput(in);
 			}
-- 
2.53.0

