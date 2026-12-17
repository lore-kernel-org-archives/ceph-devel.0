Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526825;
	b=yApMiVnbST3zPQwbvet4fsnkS7iK8uEHgexiPy1Tti+EDvBgJwvWXt/XvH6mngwrWJ6I
	 /WjnjiYWU3r4+TnHJbXrVqwfDoeuYD4j1PqWZe7BeYmP8FUhWT1JaG41BkWSIyAdSuZ5U
	 PwmxAijnod343Up9i5ig9AdGDyZs9rP19cEvpoSqDGmVhNx+cNJI/dTC3u33M3qvvhJGV
	 fbLKvufDx0fi5YTh/71zZIbjs6Yqxm+jmsHeh/WTuMPhADkqSjX38xAY8ulA9pR3YbwUY
	 irOavR2hmhYJKf+9KqvtW0pN6jMj+7bNmFUbupnrg1iOzUytLxQqpvKbnsHT59+n26Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ywNkJeRn3waZhgWvZ8Z2OcVrZ/RiJXyweS4nZWNIhg8=;
	b=Ggq3wop8/vp7TM2YTL1hEj9b9UwKM+KFqo2tcOJTmiWzO9CBFLMeq2J36fWGe5OurNSC
	 /XfvmRpTubGtzl8t3JGK0sMHf4mssTX1RWSCuBjCV3/SNBXIR07bp8N6HMSfauDX+ujfT
	 BsaVyTMbENvZxnlG1C0eBOrdiITpLQ3OMXdgtCQZEWXckv76PMnhURpRzffRttU7Er24K
	 mubgQSc31y4tsa2E+PENTjb97CG5MyaqmcHTU/UVTCbmsbMCrygME5tcYzfJKFaHvM7Uu
	 FVrmdf7k6AEsoZSjB6YdEvKl3d1whckqNsiRADO2KdHYREm7erMPoE/7eL0tf98wdAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YsCgGsrn;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF6660A3814
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBF6660A3814
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YsCgGsrn
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso916137f8f.1
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526823; x=1798131623; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ywNkJeRn3waZhgWvZ8Z2OcVrZ/RiJXyweS4nZWNIhg8=;
        b=YsCgGsrn5e7YEc+febUJxgzAGSlaI7hKJ4wiuhQmvD5s5+UM3cSrKRjiqMRtz616EO
         1xHaqbgKcxTrBUaWRJW6AifuY249iHiNllIDSB3AQncGaXJmIaT63aag9u6l+HbJWZ/0
         vm0D+tEqOoT9oyeqp6jP3FTjgusc7/mMpOu3wEF5eexyRHUVC1CBF+C2+98NVsHNw4E8
         R4RyQqvw1OEMMfsFos2QeUsVNAEkswqCb1D7XFiiwSlqQYHUj5KRQhjLKT1BSFSM/Uiu
         Tu1/vNOJO6bAJz/6RwezSXNI0ScnhMBQfMag+GrlL87q/heIoSfanklTq08ayper0qhn
         E4KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526823; x=1798131623;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ywNkJeRn3waZhgWvZ8Z2OcVrZ/RiJXyweS4nZWNIhg8=;
        b=aq6iFOjeNJP/1B38b3j1qT3ShOn2PXRdF8W8X70D52EUgz+pDGZmo57Wua/Z9GMlj/
         pbSYg3+uCvdHjeBRYJOod78ckKxh6amYoThHVmr6uCnZNNu8Vq/6ob9VlFGzXQLOFIVI
         9yr/wT2HPmtiz6U4BSbnr+FuRur09m/atbHW4fVctLDIkyTWftAF6W3HhIos7ChQRfk8
         TKFi1Bf5Yb2Wo8bBI+aTOpoQ2OcgMUTaMP88ZVs0jbGIvvRQ+lx3BRV1hTXoepfTNvtr
         772dtsGW4OCxtJsnCC8gMOJpv1MRhqI9+ejzeOnflPi/TO9oKvbfH7EYL+aEIZBRVF/t
         +vxw==
X-Forwarded-Encrypted: i=1; AL+hErGgxzCsqC2yoMexcg0o7BcD+84rcJqoZbswi0jkvJYWUSiH6qEygZ7w4zkX2xzCz47UEf1HWxvc9rRg@vger.kernel.org
X-Gm-Message-State: AB4q+uF/+rN0aifkRUY7RqaJb5sks76azH5cgAbvP26/66ojbsg+Zoqd
	uiWtkr9L+k4UoaVuGdeUDuM3ko1oS+SJy7i3AcwbFUyn93qNA5J+UuLq8F5xqTYb48c=
X-Gm-Gg: AZFdTZfBQTNnvyvNS8a1A2ug5fLoRalaZFDk/l9CHgOnpzx0BHqCosE2IelMwcV2JRB
	q0Rm7p3Iz2TjpPtdOxh6rMArudrYOpYSr/bHhRqUY0Y74s9RyiBTTFaSDKKn6g3eMRt1Yzrc/L4
	rs4haLPDc/HUp+eND5ho2umWifG5EiqBRTMdvd4bnw+1yAAwXk4bgER/1eqWUguSxMrCgQLU8Ev
	uV/3rpChs6AOf7hUa1bYI1ixyyMh9/R+CDw/edKKDUGWb7jp3vp+pBtBCEfPeTNLdM2Q3LZiCdT
	yoRNIAgDBRGKp+vLfPTrVSGMBPsuUV9RVW8xeJsz8ZQ+ymazHpv5ju29uF7MoP2g+VYLebLiw5l
	+7+VZFN4Yr7VLlh4RaKUMS4IPHgEy7/WH6hVv6LrodZ4mvXkS0kMTxV/M6jCVqAJovmBBdOlUdI
	x1VJxcgIEAp1Ls754KxTE98cuW/RR0cVenhg3Bjzy0OgoKZfx08zoFtC9n5bBkdotbSM6K6/YSI
	06DuFDGtCymrmZcDCdFrj8NvPUyt8WeqwTlSwrA82/AnwilOphDhUYBH5IeDSG66D0TYgDTUGQ3
	OR3VDHLyn/0nDgLGA3YHwE0x6h3osjU9cV6QcBldamscvr5Eu9ChmX3QnrjxO3vcYJWYQNSJNoY
	kcOo9vRASqZ6cR1TW+aMKNv0TLar/xtrF1EQ3BPRMQ5ZjVT0YSVk=
X-Received: by 2002:a5d:5e8f:0:b0:4e2:b53c:87b9 with SMTP id ffacd0b85a97d-4eb857a2221mr8473141f8f.25.1797526823232;
        Thu, 17 Dec 2026 09:00:23 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:23 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 23/43] ceph: keep the position of a cap iteration when a cap is moved
Date: Thu, 17 Dec 2026 17:59:35 +0100
Message-ID: <20261217165956.2732454-24-max.kellermann@ionos.com>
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

ceph_iterate_session_caps() keeps its position in the session's cap
list through the current cap while it calls the callback without
s_cap_lock.  When a forwarded async create is sent, __do_request()
moves the auth cap of the new inode to the new session, and if that is
the current cap of an iteration over the old session, the iteration
continues in the list of the new session, or from a cap that the new
session has freed meanwhile.

Leave a cursor in the old list at the position of the moved cap, and
let the iteration continue from there.

Fixes: 0006164589ec ("ceph: update the auth cap when the async create req is forwarded")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/caps.c       |  2 +-
 fs/ceph/mds_client.c | 18 ++++++++++++++++--
 fs/ceph/mds_client.h |  1 +
 3 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index ddbd5f87ac59..ef73deb0cae2 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -930,7 +930,7 @@ static void __touch_cap(struct ceph_inode_info *ci, struct ceph_cap *cap)
 		return;
 
 	spin_lock(&s->s_cap_lock);
-	if (!s->s_cap_iterator) {
+	if (!s->s_cap_iterator && list_empty(&s->s_cap_iter_cursor)) {
 		doutc(cl, "%p %llx.%llx cap %p mds%d\n", inode,
 		      ceph_vinop(inode), cap, s->s_mds);
 		list_move_tail(&cap->session_caps, &s->s_caps);
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 839c287f9bdc..d6b3cc7ef0fd 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1170,6 +1170,7 @@ static struct ceph_mds_session *register_session(struct ceph_mds_client *mdsc,
 
 	spin_lock_init(&s->s_cap_lock);
 	INIT_LIST_HEAD(&s->s_caps);
+	INIT_LIST_HEAD(&s->s_cap_iter_cursor);
 	refcount_set(&s->s_ref, 1);
 	INIT_LIST_HEAD(&s->s_waiting);
 	INIT_LIST_HEAD(&s->s_unsafe);
@@ -2028,8 +2029,15 @@ int ceph_iterate_session_caps(struct ceph_mds_session *session,
 		last_inode = inode;
 
 		spin_lock(&session->s_cap_lock);
-		p = p->next;
-		if (ceph_cap_is_removed(cap)) {
+		if (list_empty(&session->s_cap_iter_cursor)) {
+			p = p->next;
+		} else {
+			/* moved to another session */
+			p = session->s_cap_iter_cursor.next;
+			list_del_init(&session->s_cap_iter_cursor);
+			cap = NULL;
+		}
+		if (cap && ceph_cap_is_removed(cap)) {
 			doutc(cl, "finishing cap %p removal\n", cap);
 			BUG_ON(cap->session != session);
 			cap->session = NULL;
@@ -3777,6 +3785,12 @@ static void move_async_create_auth_cap(struct inode *inode,
 		/* Remove the auth cap from old session */
 		spin_lock(&cap->session->s_cap_lock);
 		cap->session->s_nr_caps--;
+		/* keep the position of an iteration */
+		if (cap->session->s_cap_iterator == cap) {
+			list_add(&cap->session->s_cap_iter_cursor,
+				 &cap->session_caps);
+			cap->session->s_cap_iterator = NULL;
+		}
 		list_del_init(&cap->session_caps);
 		spin_unlock(&cap->session->s_cap_lock);
 
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index 9d0832f6b5b4..e21913f21eca 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -281,6 +281,7 @@ struct ceph_mds_session {
 	refcount_t        s_ref;
 	struct list_head  s_caps;     /* all caps issued by this session */
 	struct ceph_cap  *s_cap_iterator;
+	struct list_head  s_cap_iter_cursor; /* in s_caps if it moved */
 	bool              s_caps_removed; /* by a teardown: add none */
 	int               s_nr_caps;
 	int               s_num_cap_releases;
-- 
2.53.0

