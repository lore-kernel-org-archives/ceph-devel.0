Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596765;
	b=TgNnYWSJxNRZFvuQIjSUhdrLSNZd3iFAvFH79ovBZ5CIHicAYILHOZtaedU8rsBl052m
	 KjVpgQ4o6bzwEhPWpaLLLwbAYGXtimRmgHfNv7dPcqNRW/G0S+QfYg+yTseuux9E51fxW
	 93zIBaJAXsAmMAlhhLOCA6jMp0r48hPlbVNd4/SMfsNdG7XvSashRO5iu01HeX2INkBmW
	 boOeBLeOj0sh6yd31T1tKj2RaVf9Je8bBbrYVJLw5FqR87nyp9Mx80k136Bxw+o98XWek
	 sOOAuNVTs4AHcJnA1bm0fbLvvfcylHfK6VJgFiEIrZfLbeK82gei++pdvpk58r+jeeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4M98kJsyMhzRxuJOsHdplRd+rrlP1SkkiZeQqJT3Nl0=;
	b=S92lJVDY/ukch0rnVFxSfD+PolJNbQhqEHboklIH8hzJMkca9NoB8q4NmcP2t7sP1gma
	 5uBBgVZs7+ZjSYtNzO6jRsc7C2kPd4CY2g42GZd5UMBMNXViQZ2Onv2Jntmw6/uKCqsf3
	 HFIc7c0T/eU5YMJ2+wa9thkZ91gGCbHJqzahSDxRKDYhNyV83NySq2A18bnfhgD6b69Mj
	 AEdXiBi6ePr1qCsd/uAzSQci4HsRhgEwF7h27TS2MJMdtwXieQmg/lePqoTymLd5Qf2dp
	 JjjSuUp6/efZDxAVo5x41evtr4f4PN7Xm9IsgSsPwt55b/3CEYbLMZNRFjUvYMjeHDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MR0pEeV6;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47CD66071A87
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47CD66071A87
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MR0pEeV6
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so15389995e9.3
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:26:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596764; x=1798201564; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4M98kJsyMhzRxuJOsHdplRd+rrlP1SkkiZeQqJT3Nl0=;
        b=MR0pEeV6LnWvOwQKhoqX/+nCgrS5oPUxFzjUhTHTKYZ5CMyvGYxT2qOLnwDvwbSbZa
         OpF8bsmpsD/NcQuN2LEw9xaWBAWoC+0d7MFRpiNDsTJS1E8vx75oyM6D7R0QE3UI2X1h
         rYyEJzra5FZ35N4UEBGv252phtZ3KiFN8JvfIOyxxJUXTtj60+NBZ+LECEbBCHAZDBlQ
         h7XCO2oXSSsHBa0KSonfYebJ9m7FKvsnHK3qB4e8vsWFOzcZjD4pmJf/c/jBkZOioZMS
         /GGQkQ8+UeL+aFzuD7nXbBsDM8HaQoZrnZ+RUUqGyRYczSxR2MwShMqytOtxEzR8XzRF
         p+KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596764; x=1798201564;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4M98kJsyMhzRxuJOsHdplRd+rrlP1SkkiZeQqJT3Nl0=;
        b=X9ksVtgQzsPmEkyXd4DbdZuaqULKtIct2nzBbiMGM8Z6njcqroapPvjWo86dJ5Kruz
         +poYLVsR9r/aZQCvuDppczUmS+/Xi2NF4boWeMSwNTN+V2mWKSJSw3sLG+LeLbAon+Og
         i1hCCP0ufMXb3lZy9ICqDFk4zdXO+zcYDEPu84I/I5TTBMqIL6k/Y7Uk4zOQE4qV+fHS
         82mc+ZOduRx4Lt2bvJDbt3+e1g0uTcz+RkO9eIwpaf9kdaPIxJqiyjRvk0/GZLDDveVN
         vrahmtWXCT0lCw41/Sho2rsa6HwIjeGNydSkR7bQhiiwHQlUkhmyWvJu1T6n4cE0wl1g
         wy5Q==
X-Forwarded-Encrypted: i=1; AL+hErG6OUm/d8eK0HHLue/WZyd7zO462DX0nptvOOfcSoimiUZZQrW+ALtqvqb19IXaTV8BIzTrBhF7KtDu@vger.kernel.org
X-Gm-Message-State: AB4q+uHy7LHVVVj9q6p/SV8lYZxYPzuZCtpVgQa8lOrtr3xmLf/hPpQm
	IYeR8cnAvE9M5W56OpvXdr6IUYDn/935VHwK+KJOESN99UwKlDWwlWsv0zUWsrlxX84=
X-Gm-Gg: AZFdTZfxI+xVR5SkCW90+8TpzXD5zNzzVz3z6jkv2YXg4CuXReTlhsA46OG5kHv1is/
	X096epCJrNzg6JdaRQ/naJIGYNNvfNXWZc/kNjOvCpxC+xIiuiMhCXxGseERwWz3yacCw1o5xLH
	xPGIfJ4/wyqoLNG+oKMm8ntR1wt3bW52Mavlj3lyMocUSWkoijEQ/IsOh35+mpabEzcZiOqmNB6
	N3l27JmFkczC1DCYmvoJvNGgXveM2ARfQc4v0TGn9Qo9VjzURrbhLwSzx9qxROURRTXK1gYaf6t
	FDtNotOgAJZmSRHYV1jTlV0CY6JTqB5Kg5v49T07/4OA59wS2AuhrIJFM9xtK6+f1fLUbzLOZJm
	u3BgE57/kektgbWbJ/i721VLJkQVZ0lw40VKRlFmgZmSNtXyxOmecn4OmhhhSOe2+iC3sUGL7A7
	EOsRLcWeda0tGsKqFcIQgwKb0vpmjD19OBe+f+UgrXx+k0dnf1ADjPbVl/5buS3IWgp5NK+Kotr
	DVcUv4r1BjIP5Iz4DATcdrCbHbTetkAuOAL6TPeZiQuiGvSPSuiNYGAIgCGG+OJa9su0pPU0OVz
	DHKcGlZRcI83Z6eW+lg1oLU1wMl62piQY0xBJmQwzF/07qq5chKMDXcZBJBiFMGk58zp4GLJnGn
	elcIIp4+SMIHZ95Q5rZdID3lTOcanKzb3GqhT24OTTSK5adblE3pedup0FjZB23C/jfDUN20X
X-Received: by 2002:a05:600c:3e1b:b0:4bc:c059:a349 with SMTP id 5b1f17b1804b1-4bd9e0aede9mr87922195e9.7.1797596763725;
        Fri, 18 Dec 2026 04:26:03 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.26.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:26:03 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 43/51] ceph: release the global snap realm pin only once
Date: Fri, 18 Dec 2026 13:25:17 +0100
Message-ID: <20261218122526.3429257-44-max.kellermann@ionos.com>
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
index 239c8d6f3558..14ea94609335 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -538,6 +538,8 @@ struct ceph_mds_client {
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

