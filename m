Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839587;
	b=g7Bd/k0ucYuI3A3269StPjiQsVjhAuPSQDWEqT0mCyd/nzyJzdT/XQ1LixdiJ9QnYOI2
	 CHkjFI1E261qY91zxy1SubvgZemcX45eZ6u//taFDcbT7DQlIOZduQdluCqYO30RUeWdS
	 gUFBtE9VSruUY8K+/klrUarzJZM0z6FEzAo5C7N+cj8KNXb6S7I+DCIzQfPmsGxvFKaYy
	 ihRV7hKE+mfKfyi1knEQhQsV33+7AkIp6ugY1Q+LXKJmJoQhwpvxPQI4NKlcNxYFLnrcO
	 qcv+qKhgoOBd1l6W8MooytCrNyEbcwxGKTMRRZO+gEYZ3xlrDGlUs5cFmIhYBwIJp7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1DIm0LEjZUNmgjKzNnkHnJrWv9cuB1QtlvOhbxeMTu0=;
	b=HAZgEOwJcaM8UHk7xGA3dccWOwNIVWoeRrjiukIwx4XnUOOPKLHevnigjBhGxH2MItDo
	 XpniPwUNZfhq2iVYPFJKuPiXMmrL2OHt1LOATwKm0cTdbuWnIwweF/td//ZLuOXLieSHV
	 jiYIXu7Zl2ncSAKu+CW0hkl0UD9cB2rl/w1kj4k03FXinsjcEgCFqfmw3YVBxWRsXstrt
	 OHJImnbK8fO1i0ZNi8J9SBHIHaa8ZbLJPw8Eu1gbmurRc4QGF0gV5p9aBQL4v/DTHcV+b
	 jE7dAcN6L9hj6RaxyjeGj2SmPjBLS3+V8bb5ikpecot2EhuxylmEcHa8FWMZxFjJx+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YzL86chQ;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E0F60752CD
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8E0F60752CD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YzL86chQ
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so1707005f8f.3
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839585; x=1798444385; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1DIm0LEjZUNmgjKzNnkHnJrWv9cuB1QtlvOhbxeMTu0=;
        b=YzL86chQfFxHePFIAyxC0BIBa5Shtq52+HMvVPqO2SAx8NUau/C0JiolmPPINc+zhM
         X3u4QYtTZF6bv8RqVtH/qSJkfCwe4sNAZIU1uL8QjfifFf5LOAJwlmc5CdbLOSjhCCXE
         Ik+B7S1mAoq3MAXBouhW4UYa9q/PucnegYL5abVa8ti66r/aZbof2mOokz+kNMpE1dYz
         BnejAfQm4zY7NZMNoynLLicyJrbPLLRCwpLzatLThC0G6WnvArXk1GVdYKAuLPSJVDO6
         G2ssgM8J74oB2QgUokZwqVGnjzV5aBlyvCLNdS8tBahd6ZZlhJgl0QveCTFJ/LYu96pa
         d2FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839585; x=1798444385;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1DIm0LEjZUNmgjKzNnkHnJrWv9cuB1QtlvOhbxeMTu0=;
        b=OsnL+ejzJtM9wpJCafI1MlaeimMN4upCa01VXphxxt5Gkt4ICSt+7wTd/XyT35fcCe
         /pWDmJPwH1msItHBcnlzDgBcROqQI1gYzusYc5pN83H7JIU2lbD6QRmtVdt7c6joNxde
         CmMcSONBe0K8mc1RZsleEVogBQzb0nO7Mq9PbpdG/A1PCpSr3d0vuMaPy9YsDGC1REGO
         8AtNnZIGaMUh/LaY8P+xfoqUsONJUN+0YjToRxzv2ClSqXuIr2HUsjQ5blQY6hkJrEAR
         /5hgdV2YLWK9vdMcQfaLZaldx/RepRg5LOIuJkTo3iikS79UMsFH6f+6WG5KCQnWkUgj
         HOPw==
X-Forwarded-Encrypted: i=1; AL+hErFFmnnjlUC7T1V1LDdHdE9Q0e89TuQOkHkNHy1up+Edd6rhWh/n5DG6SnkaB3jmjjyipspstM1fyGIE@vger.kernel.org
X-Gm-Message-State: AB4q+uFz8DJrpqdxHsQGI42CcVBP4e4GWqcKCEWelT02luNqAFwG6o1K
	T+q9glvKdULuNTrPebQrBEn4RYGFHKUFx1DPtEZLcWE01EloPqKKZ19gfWWElx8T+HU=
X-Gm-Gg: AZFdTZcya/fRzzZtgQZlQmhUFolUZHc4vZkrr4tfzfc2mM/bd3wKoeOfUVRMXvZDTYr
	+N8qpAXo4F0T8QKHQg/zdearGDGjQl1Xu3hmICoNQEPGLp2djcleFIXkpt4daiX7MD/6+khpUn6
	OQ1Bx/n6cSyFi1hmZiWppM9Tbe9qvBfBEQ7jCD2+HpsYFNJmKuLCNff195SwrgB8pychT4QxEtM
	+TRIQfjy+jmeuccHlwIiPm+hKPpgBShVz5EcgqYKsjIjlotVY4BHoUcwOtnj+pc5pUdKwYl1rUd
	avg/iGBECQVQ+02F5bnCK1U2/9HLPFiOLp3YLZyVJNB8q12NgBBaDGZUR0VUvJpx4bOQa+eFtjh
	B0H3fC7f+Zm8Idtck7cZqHv/Akg4z/dGaX+bld+kjQaGYq/Udaqs+oeOxr9lzaJGxyF9s8ABrcZ
	vbgoqP/NXkH8PCEo/0t86S2N8dglS/kqk4TRcKxi/nfG4TX+jzH2uCV892yPlGcu1mPfM76G51w
	KljGET9xJ2dWRZMB5tKSWafEQIBYmDBnHajdgeUW+fdsWVidHCkxPFbsnwhBbZwfA45Fty57b8B
	oEbMJ5R3nENJdOWt7wsNzzC/yJAZwJcRMToMEuWNcnN02Wkak4kikJfJyBJLujOlmFbnw3xqiYi
	ZsE2cQmN56U3fvsjYe293iU4x918Rtz3rDTxRBz6IwgIefc/LeQ==
X-Received: by 2002:a05:6000:144b:b0:4ed:781b:658a with SMTP id ffacd0b85a97d-4eee2670928mr9548917f8f.17.1797839585369;
        Sun, 20 Dec 2026 23:53:05 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:05 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 56/64] ceph: release the global snap realm pin only once
Date: Mon, 21 Dec 2026 08:52:01 +0100
Message-ID: <20261221075220.308494-57-max.kellermann@ionos.com>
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

The global snap realm is created with an extra reference that pins it
until unmount; ceph_cleanup_global_and_empty_realms() drops it.  But
ceph_mdsc_close_sessions(), which calls it, also runs whenever the
client is fenced, and again at unmount.  Each run drops another
reference, freeing the realm while inodes and child realms still point
to it.

Remember whether the pin is held, under snap_rwsem.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.h |  2 ++
 fs/ceph/snap.c       | 14 ++++++++++----
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index 7f4f759a9ddc..af4690a197f1 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -542,6 +542,8 @@ struct ceph_mds_client {
 	struct rb_root          snap_realms;
 	struct list_head        snap_empty;
 	int			num_snap_realms;
+	/* the global snap realm holds its extra reference, under snap_rwsem */
+	bool			global_realm_pinned;
 	spinlock_t              snap_empty_lock;  /* protect snap_empty */
 
 	u64                    last_tid;      /* most recent mds request */
diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 5e406da276d3..36dd47ab6feb 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -123,10 +123,12 @@ static struct ceph_snap_realm *ceph_create_snap_realm(
 		return ERR_PTR(-ENOMEM);
 
 	/* Do not release the global dummy snaprealm until unmouting */
-	if (ino == CEPH_INO_GLOBAL_SNAPREALM)
+	if (ino == CEPH_INO_GLOBAL_SNAPREALM) {
 		atomic_set(&realm->nref, 2);
-	else
+		mdsc->global_realm_pinned = true;
+	} else {
 		atomic_set(&realm->nref, 1);
+	}
 	realm->ino = ino;
 	INIT_LIST_HEAD(&realm->children);
 	INIT_LIST_HEAD(&realm->child_item);
@@ -273,9 +275,13 @@ void ceph_cleanup_global_and_empty_realms(struct ceph_mds_client *mdsc)
 	struct ceph_snap_realm *global_realm;
 
 	down_write(&mdsc->snap_rwsem);
-	global_realm = __lookup_snap_realm(mdsc, CEPH_INO_GLOBAL_SNAPREALM);
-	if (global_realm)
+	/* ceph_mdsc_close_sessions() may run more than once */
+	if (mdsc->global_realm_pinned) {
+		mdsc->global_realm_pinned = false;
+		global_realm = __lookup_snap_realm(mdsc,
+						   CEPH_INO_GLOBAL_SNAPREALM);
 		ceph_put_snap_realm(mdsc, global_realm);
+	}
 	__cleanup_empty_realms(mdsc);
 	up_write(&mdsc->snap_rwsem);
 }
-- 
2.53.0

