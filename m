Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526834;
	b=ZASjhs4k8OTA1rQlRQePAslWs2fRjhh5t15/A90DOzeR6RHi0NiZRlTOCoqjjotJNrPF
	 xX8qpmEVAxlZRziNeeAG7uGf9eDbWcUcpiZ93WGOJXvhULGkGWvIU1YHwMULRGo8ZxvPs
	 AKEJth9zt0HTvqMqItOMUyHgPn972GwjAne7voTOWX4F7XRLoe1KUxEPhg61BN0Ho44F/
	 liJHoLu0dl8nRchIbG2qg2rjG7nLV8biPFXzZfXeX/fb7FKnPSCqthL65H+FmwoJKp9ex
	 /AoGgO4UjsDM8uuUc02r3Xnw4ehEoXiFdjAPYjiT0woLnCBLDb4kGFc2c1jlW2SJTHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pJzyIOU8rtsv+pTzDHFvXRQ8a4/e2aCz10d7WqAMqfU=;
	b=suLChN6f4zEKzlkG4wP9dS1BYQnjnt32w78KRfk8iV+eyOq95cVxV3j/J8vujuQ+WgrP
	 Hoo2ub1ms9YkA5XEpU767wDTV/t3k6Rdv81VJieoHNgpC4QYBmqeOdIMY6k76R3oj32pd
	 uQGuQhy/E6S+oExGfkWzQ0TOQangZd5CJvMij7ui9wBUWF4sgpLsr2cf2Y6Ah9IK5KG+v
	 28H+XwVE5nBm34S1oBJyv9765KmfXCSVGnk3iQV/EoH/oPzaKnmKgOTgK1jHehEV+lA00
	 NJ+rqefqAyf3hy1LmzSyZdxQmKZb+EOH130U4kvZ7IzG61tzHI5YuWLPEgTeB9dIJ3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=QmB6nMdy;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A709A607055E
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A709A607055E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=QmB6nMdy
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so563178f8f.2
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526832; x=1798131632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pJzyIOU8rtsv+pTzDHFvXRQ8a4/e2aCz10d7WqAMqfU=;
        b=QmB6nMdyqvfafhe0z4FQAk3j2FQ8ji8/zZGOP1gE4vahRT1sXX9Ymlwvx6UaARhzC8
         2JM48fB+8h4A/glRd0XzTqF5+12EJk5qX1rGmZKYX70NyFNwNqtLkBrnqv8jdpOqwE0p
         428A2xs3+WzM1vCQ8FVZKyvuQPsSr4+F+C7QHXbPOQpuu+6oXaktSl7nw6xcimuXnYvZ
         VX0wLBxDS6VXHuN/6wJfoZQ9/m78fnkFS9LU4pLrPSE8j05jEGUsF38QzHClc8i/QwC5
         krkclOhJPd/bQXAv7QmHuL1o3f6avxw1KpatNBSoAqW0YwtGVj1j5QuKmEnmWcNZuJV2
         iu4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526832; x=1798131632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pJzyIOU8rtsv+pTzDHFvXRQ8a4/e2aCz10d7WqAMqfU=;
        b=j6RD99cf2YZR00DxUa5gV+lh8vD3oAPRnW2zqj6NvnVMY8SzAjmtIcuYoshFMSgplp
         /mctlNjf4jPQ7Kk05VrJAMnBTBks/Aea6KXwbmnDZnQ/n+P0Xzlgen0qlD50bjuV4tK1
         YA+OxmhL6A2oOEI4cEAm/TsS0zHF90cENJsJrQ5XzukbFZjCwrhI7C3Qjfg20eKtIAL2
         5L0fOzO8aOIzWMWJhBi2f+48sXw62nFrTRSEsmWHhMO4sS311MEjEIUZhs1Ws92mYaRO
         bi34B4EfavG7GgkDW5B67mpE8scGKzgxgf5foDmrcH63XYAxjRF3b8wtZvYFbpDF7T1m
         IIvA==
X-Forwarded-Encrypted: i=1; AL+hErHo2Ae0pTkq0zX6ydycRLfBi/vSfmCJQukggOe3sQ2NceO29HNw38n/iqRcvFxLFnaH+LnnQ2x0FBST@vger.kernel.org
X-Gm-Message-State: AB4q+uEGP1ai+yfmyhK5fglzur/+lNMveZuJEbLsDKqIF8wSjpsecJo7
	LHwVZiA/EQJVRMc2UIFnf/fA29j9DT6FidC+D61qpHY0xaOhCaSvAZEdOYm/k125rcM=
X-Gm-Gg: AZFdTZcUrHiu4cKk5X6pk+Y5J3sXZYq8ttORrxRgaCMJHkV20dcIY21B8qgR1QaUrP0
	v5qv89JkFTReC6cWqsH8AlMecC2Xmb/qU+s/h9LmijorUi57zKcduSxcFT3O/3MatOU1eDa5Kml
	mEbzVNbEynZL0BQ5CiX8uJTJIrw3zBN3j52tZuhS3fHjLyzh23N3uGqndtaOOryNZaFfJNFIC4i
	QjdkOapIzjv0SNfydUNiJT/OVA0FXctEfbpXigxO6TYv6erah4e0S+HhFmjMt7J7e5nunxjZdcr
	UyOpkuuDG4WqKFDVa4tY+7WAL0GPo3nN9o8v7KKCkyR7RNwPLaU0+7GPt9ue1fwPXCpquqOYd/l
	APTXzqqhXytVziwx6hxxmnLmWackjLdUY9wqGNjaoS4zMLTWCpWFNVY1W2lJMBKakNV4wlzggBs
	eHLuivpCgdPjkwmEk92fREqNATeWPQ6gML/LXCnGtykUxkrJeNX4mduTHfhFElbqOBVZibHrKkN
	dQ5jxT3O2L4ayTDQ2z9P6qe3WKchVw2EW71ERS01s3zuRLqAPpQeEjFmDnQW7ylU9mP1HMJnp0U
	bv8IweCmu6FaChwpA+9kgBQdrhlhnJyvHmrAvVposf2Cs2SnZr3FZL6KqHv9mDbDqppEDET1Okp
	L1w8ZQ5wVYIGZWvO/z3Q4haQkjnxcY0GDu4lbjIOHmYYmTgnZZKA=
X-Received: by 2002:a05:6000:2dc9:b0:48e:6419:ddf2 with SMTP id ffacd0b85a97d-4ec1e61230fmr4942645f8f.17.1797526832230;
        Thu, 17 Dec 2026 09:00:32 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:32 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 35/43] ceph: release the global snap realm pin only once
Date: Thu, 17 Dec 2026 17:59:47 +0100
Message-ID: <20261217165956.2732454-36-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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
until unmount, which ceph_cleanup_global_and_empty_realms() drops.  It
is called from ceph_mdsc_close_sessions(), which no longer runs only
at unmount: every fencing of the client runs it, and so does the
unmount afterwards.  Each run drops another reference, freeing the
realm while inodes and child realms still point to it.

Remember whether the pin is held, under snap_rwsem.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.h |  2 ++
 fs/ceph/snap.c       | 14 ++++++++++----
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index 301ffb1e9cdc..d68d3f7ef84d 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -537,6 +537,8 @@ struct ceph_mds_client {
 	struct rb_root          snap_realms;
 	struct list_head        snap_empty;
 	int			num_snap_realms;
+	/* the global snap realm holds its extra reference, under snap_rwsem */
+	bool			global_realm_pinned;
 	spinlock_t              snap_empty_lock;  /* protect snap_empty */
 
 	u64                    last_tid;      /* most recent mds request */
diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index e42ae922f4c2..101d02ae77b2 100644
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

