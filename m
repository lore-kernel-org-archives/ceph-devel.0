Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798210064;
	b=EjxXAqCC7hbPXhspnvaco85S1NmZIdPV6vrQD4wlrwT7Iybn7SpgTS0jjq4xbIMxFsgQ
	 Tl0kjuAgp29mZo//hNahkNdhc32iTrINpUXlzCRH/s6hYs+oKRTJM05e3ERQvHM7Nj1k2
	 CR8OBb67Iv8Cu2ybetG0O6NQSqsTZwnxEdoPeLmE5v27mxOk20+qS47KkR9axs0QhodTK
	 8n3Ch4kni/3pznaNkcy0cNjCDJSPGA2SqW1GCnb/BL+keO8kCGl9x54Uaz2y0EpGal66p
	 QloNoNhuTN4N7Pbwye2svYDEJ2Z1m+l8HC+CoOxSXNtMwMRos/2Xv1HAb18mEytnIBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798210064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JOHpgFOed1drUe7DxB5W1lE5NqSLQKNaVnONDjmMkMs=;
	b=fusOzzhZ4Aq1Er45dGzIzpVVHOzpnYLeWBPE/bQHMFAavYRg9ihivTS+80nPxicS5/55
	 hS4VQT7gJUFh3Kwq/65C37Eg3Iha8auuOvvit5UqlNsp8jrCZ0lpZ+STO+LyX8kwK1mXs
	 61WRUVlkxdAyJinFrnlaUR455wpwp6PPsFnC0V1adzxckFRdS8dGpaDc5ruWnF9PGFaic
	 PfFvoB2qTThiRQNVEYJesi/uaJiamwXxrNvZlUF8VIB4bAvnIq4GQ9vwFFeqX+bIlk7J5
	 DEUCZUuzbfnqRqkt7qoYeT/aquqe0S8la8Q1ElxaxfAyti0LbmOhlbPVzzqUbdFCT4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PJDhfRXd;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 322E1606A31A
	for <ceph-devel@vger.kernel.org>; Fri, 25 Dec 2026 14:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 322E1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PJDhfRXd
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b9217a01f6so26235157b3.0
        for <ceph-devel@vger.kernel.org>; Fri, 25 Dec 2026 06:47:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798210063; x=1798814863; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JOHpgFOed1drUe7DxB5W1lE5NqSLQKNaVnONDjmMkMs=;
        b=PJDhfRXdW33Gem6yFEgouttMGkrQHYqVE0I8z+H9ClcQssmUybGSN+F0O8De0YpFcf
         s8kzOru+vW18a99A1h1wUyBDJLcNhiG0FF0KCMm0Af5wQmPFpkeckHuYC4iCGaUzY3YJ
         l18kt2RVFUlxVtA2LlwsaepcO1BQbki3kNkF0t9mvtLoxpMqU4LbHZxNl21StlSviyuc
         imQNUkg0v713U7vIflnMXApAbu1wjW/DjUP+K7H8PTF3F4p5IsszMGiod05VrL+AOww4
         lgPTivdusfgVsFK8dFHxoTwTGsvq/QXVX7MrFKSx8Kr+I17YPwMI/x422YB34xTWZ8fz
         3Iqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798210063; x=1798814863;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JOHpgFOed1drUe7DxB5W1lE5NqSLQKNaVnONDjmMkMs=;
        b=MKfKoI3zJTsMj+VSWGR+DEA1R5pug0fLoQin78UaFQmAcek7T4lsBVxKiBIZ0+5q1a
         s15snCWaMoA/TnECJgUP6EhuB+zmE1a15fpnmsc/iAn9OQxo2r+Hc9Giz5ibITT7ufOI
         yB8+zphIc0JaOGC0Ftq/8J1NuS0UFobiywSyYjr0Iq+UG85+Ec0nSk489TsUz1aNXhod
         X4dJTkMUjNS3r87UPXGV4q2KeWNp6m7Z5m1kfGcOAtX6vNyOxMq9Y8AbVlZmL6qTMEBJ
         3CduPPtm630LvM6TqVOEPx/QsI4B/YRiUE6ZMguxGjKIylVNLxZ9WSm5d2ZBJt8X4Lre
         KYYg==
X-Forwarded-Encrypted: i=1; AL+hErGgBe5CwXlUkXP1g/JNtHgvdqfDmLbaDrxoI3gX+sQl9g5NysK7/Pb9OnHxzcMTMfztOfI+v0R9A3Ph@vger.kernel.org
X-Gm-Message-State: AB4q+uHCdDukMa0zhzWuWAW/HCUjVN25lb0NvOw+aAgQCaFplQSCqeZ1
	mKsVCYlcqooOJB5A0yUfrQza09SNGLJAyuj+2gGCtTjznMRcx/z0Pbu4
X-Gm-Gg: AZFdTZeEjLW8yGERCMQ3Z5+bOFU2gXGum+cwN1bnNfY+5mzRdJmMnyqh6uDf2Qun7AO
	510HnTBrx0P9+FabagjJp7Dorm8l6tv6x8vuy3Hj+0KPfh5oFGVYCq9lOPAhfIHQA3PvR/oa2yf
	Y3cKgTDT2M143VO4mrE7wR+wIsDfT20kcURPeqo599gt+vOiJTHagChlriX8XhtP/yTwciIyjrE
	pprmsg/REgQgZ8iys3O2SYzzpR4CkBHYFPYsRINuDOCu3PBuYHXrgNt9a2rxWUkoMFG0S/IA5B7
	mgOY4plEPTvKpJyalYVU829o5cshiosvB+xKJ36saGkEAbpnKfhyifqBdCO1Q8gBIZeDPSXI2mI
	KhODVL48egtEA1Tb7EQkd17kIK8Yvy90mgGq9HKFFT4BuZtnw6DT0zethRyPRMC6qahyDoA7dD3
	/KY0PpMZCuC5EYfBfgmscG4nhfaVqBcH1HGd6WF5jvD4coUeLgCfm7ecdgLqdu7+lwVGHW0f5Vv
	89CMwz8gh9v5ftIwnOWm62szqV54+oUXWvx3hMheDR5ibV6jk0RK1HmpS8HoFKf0Zh6w9azdrvH
	OGLukrDm6DSBR3+MzndTj0ek5CLdWTiLjNF3ZXK3q5GMRaK/mp+q51xg
X-Received: by 2002:a05:690c:e3ec:b0:8b3:8c44:26df with SMTP id 00721157ae682-8b9192629demr47583887b3.34.1798210063164;
        Fri, 25 Dec 2026 06:47:43 -0800 (PST)
Received: from jdoh-CompSec.. ([141.223.124.60])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ecff74sm91024367b3.25.2026.12.25.06.47.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:47:41 -0800 (PST)
From: Junwoong Doh <jdoh.kernel@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Junwoong Doh <jdoh.kernel@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] ceph: fix early return in queue_realm_cap_snaps() if capsnap alloc fails
Date: Fri, 25 Dec 2026 23:47:06 +0900
Message-Id: <20261225144706.3042936-1-jdoh.kernel@gmail.com>
X-Mailer: git-send-email 2.34.1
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

queue_realm_cap_snaps() walks realm->inodes_with_caps. For each inode, it
takes a reference with igrab(), drops realm->inodes_with_caps_lock, and
calls ceph_queue_cap_snap().

Before commit 1ab36c9dfa01 ("ceph: allocate capsnap memory outside of
ceph_queue_cap_snap()"), the capsnap was allocated inside
ceph_queue_cap_snap(). An allocation failure affected only that inode, and
the loop went on to the next one. The commit moved the allocation into the
loop of queue_realm_cap_snaps() and made the function return on failure.
However, returning from inside the loop causes two problems.

First, the inode reference is leaked. The reference taken by igrab() is
kept in lastinode and dropped only on the next iteration or after the loop.
The early return skips both, so the inode stays pinned and can never be
evicted.

Second, a single allocation failure now affects every remaining inode in
the realm instead of one. ceph_queue_cap_snap() is not called for them, so
data written after the snapshot can show up in the snapshot.

Fix it by retaking the spinlock and continuing the loop instead of
returning. The reference is then dropped on the next iteration or after the
loop as usual, and only the inode with allocation failure is skipped, as
before the commit.

Cc: stable@vger.kernel.org
Fixes: 1ab36c9dfa01 ("ceph: allocate capsnap memory outside of ceph_queue_cap_snap()")
Suggested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Junwoong Doh <jdoh.kernel@gmail.com>
---
Changes in v2:
- Change the subject.
- v1 adds iput(lastinode) before return, but it only resolves the first
  problem, so remove it. Retake the lock and continue the loop instead of
  returning, in order to resolve both problems. (Xiubo Li)
- Link to v1: https://lore.kernel.org/all/20261222062729.1905662-1-jdoh.kernel@gmail.com/

 fs/ceph/snap.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 895968ab6a1f..bc7dd20fd738 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -749,7 +749,8 @@ static void queue_realm_cap_snaps(struct ceph_mds_client *mdsc,
 				pr_err_client(cl,
 					"ENOMEM allocating ceph_cap_snap on %p\n",
 					inode);
-				return;
+				spin_lock(&realm->inodes_with_caps_lock);
+				continue;
 			}
 		}
 		capsnap->cap_flush.is_capsnap = true;
-- 
2.34.1

