Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839572;
	b=fvBM7istC4IeqMtwZizoQVImP3m8+oGyPl4Cag808OnujdaedYj0UTS46Vp15PcPZo7D
	 SIzzJhSXDk04HYwb7EA5kzhN2E12e+ha6hJ1zToLPl50DR3kh1EsiUiZMNCZg01XM52nn
	 zgSjcad7mvlQOJOWgWryLxPYxjuo99KtoJ7VBcteesuDNcSxmxRkqVkFiHqIdEFE11HjK
	 wJLaJrXNe34LVU0tFuYLI0gH6J83kbf/Ahs62e7wxgH7V5eZB8XIHdFQx54d9C2tFkA5H
	 WJr5wjyfOqmkD0BVXN0uNcE4gFA+CZL/6b+MqVoWgWzL4fhWHye3kE/AxU3ewW+CQPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YXQPWQ2UY8XMYFfB8qQp+T1Wy4PN5MRhsgzmeEPERMA=;
	b=HYCaCA0U/i23LSEElp4NZEjXBMR2RPtz6KfYgyO7hi9MRDlJYS8ClrUKnAkmGU/26sH7
	 TuYMPTpXNRsoOL2n1sANExWqX3icJKlFJZHRrcuClR37WM/fOh/fnNmFqLoMhs89DNrie
	 1jHzhNQu0a99z9FEgI+NGrksOYOaHg8DadZGcpRMrnHzvVmqcqGiFOfW/PmmAMuMaesO1
	 mE3R3oISs+9glE/qoYQzlhg6TbTfPrFrBDB07L6G7IaqmUcdwYMtEpip5xPrF5xdfhRw2
	 n4fFlDlDbiTYD3zfNJ4W5t4a7mtjXQ+jJlb8u+PpRuh74Vv8RotJLxQc6X1k2TquCLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=T6vutNnF;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E642606F8B0
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E642606F8B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=T6vutNnF
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so30735905e9.2
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839570; x=1798444370; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YXQPWQ2UY8XMYFfB8qQp+T1Wy4PN5MRhsgzmeEPERMA=;
        b=T6vutNnFNKWFonxXXpdZQ+CUJEXfU/pj9mEQ82pc4TYJUtKIUMJ+uizUcErA6K6qE6
         rCl4hSqb8nmxcRwldDud5o6DyHtmZne2g65FQn3aqWyddGZiAquHEAA7E8OqEINrJafK
         VlWz9ya+O9SwTkssc92A9cDB7zVUEUCfWHCjE4JSB8R16FdyFNaZZjT3b7dUEHRd0qlP
         CB0tkzA0USiupMKmnWk/u7XjAp7Zw8UWVnTP4qH7ctOHCWhX8NdMMhD5QqFt7K5iBNxz
         ez5tR59wNJieM84bY0tEBvtXIObQuLZRLv7cCzDMMWjLxaCRLPS90SBZ91cu7SehG5IV
         rklg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839570; x=1798444370;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YXQPWQ2UY8XMYFfB8qQp+T1Wy4PN5MRhsgzmeEPERMA=;
        b=1bQws5AwQGGDz9A8S+QWaQzW7+QzeQYZZtg0yBDJ0GcbDWeV87HQl1jpWETxpssbZ4
         I6igV8bLD8wtqS7p0kX0WmWE6MfK8AEmJSJ+tUGv54XowPjQO0FpDEu30bTjoEz5Qih0
         i3yPMPbuMREMR7b/7UW0IL70WafxhEjpYb+Fc6YDiIhYj6AKmAaXEf/ojrZ+0lcQoR4H
         wqyZQXu3W0n6PfXv7IOQxQjefdYV3h71pvGYPqIVKltlB3cR5andXWzdnV2gJzRgcPKq
         5KQTODOPlaLU0+hvhkHQEb2Fus0hrI9kxD5/zOW4tdm7bgUR9ZUBQOi+d4tdG8WB2i+i
         WjUA==
X-Forwarded-Encrypted: i=1; AL+hErEK6rR7dNl9YqzpHc2spHV2QRzuQaa8tBOZOdleDekeZC0bHkPlO705hZRwwXcc4R/M2Xh5cy0YC6x4@vger.kernel.org
X-Gm-Message-State: AB4q+uE991ZG+Ejvw8bb/jILP0uuo8VmBKooyA32tM/sqH3TItcrtIdO
	MuPMt3HkCmX5QVSvAF9U+nsNUUNi6VleKRaWPLn8o6ERl4x+2gtM6xx5vV9pYW3vwoc=
X-Gm-Gg: AZFdTZcfgldP8WWQO8aJSoVCGtkW82kn87IyZC9x+y7f3Ym30vY3ZWcI3JE9LqM2/dt
	T10n+EauuFHHV3hMIyAb0/Nm02VHUExm8ibDDaHMjk5yTccqjQgeWtjMHc5DIJ8wyP3BK5laOUX
	Xuaie8NfxXMlG4lsGn4CGHsBgBe6EDeJMUUJUOoQppOR2ihimQ7kSv01g8nZ7lNf+D9XiMoLbZ0
	bNdps9Tt6ytkw6vkJ+ODw/07F+WcLPEkaW0w6BdK9cymHqAuUPJmUQW+PwRUiAnl3nJyLdjEBh4
	xL8lPGKLN9tj6EAzQSTSjN/z+B1dkXuPy7xAz2tMEDN18a5IGugfX5Zd0oW1dX0vgDdcwAU4jJl
	UoqiVWOEflY9Y7wt0WnnqUq8E9/4g/XyKKJu5/4QI+MyITHuhd66aomYJSIiGPPGGMQ7VpmvA81
	pCLaq3XSdUCg1KxiidshpG+QTYOBHmZ7DM5UpjIuvQf4dBDTVBGHy1HAgB+3aJTqfvplQcQPptO
	/owHSgHGqMeWaBVpo9YJKB+bg4y6G4YmnHkQlbcLXe886E4EHLa36I4EXJda4JpGPSKuNlrztFE
	wAZPaGf6esXTdNjzaOdH7sEPmTFFuqbXc08g5rUy6B2sNe7WF5JKiS8lJfqBm0kaSQE454+aVI4
	is/eQEPI+lWxMrXIoWtd02t537TaVQx5KI16zWz7EnPd5p6mERw==
X-Received: by 2002:a05:600d:6506:10b0:4bd:a1f2:6145 with SMTP id 5b1f17b1804b1-4bdb253d2a6mr67274545e9.10.1797839570585;
        Sun, 20 Dec 2026 23:52:50 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:50 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 35/64] ceph: shut an inode down if its dirty auth cap can't be exported
Date: Mon, 21 Dec 2026 08:51:40 +0100
Message-ID: <20261221075220.308494-36-max.kellermann@ionos.com>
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

If handle_cap_export() can't move the auth cap to the target (no
target, or its session can't be opened or was rejected), it removes
the cap anyway.  Dirty caps, cap flushes and capsnaps stay behind
with nothing to flush them: ceph_remove_cap() warns, the flushes are
never acked and their waiters hang, and the session teardown may hit
BUG_ON(!list_empty(&session->s_cap_flushing)).

Shut the inode down instead and report -EIO, also if only snapshot
state is lost.  Do it in the i_ceph_lock section that finds the cap,
so a concurrent IMPORT's auth cap isn't purged, and under s_mutex,
which ceph_kick_flushing_caps() holds to walk s_cap_flushing.

If allocating the target session or the placeholder cap fails and
dirty state would be lost, retry up to five times, 100 ms apart,
looking for a cap from the target again each time.  Don't warn if the
target rank is gone.

Fixes: 11df2dfb610d ("ceph: add imported caps when handling cap export message")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/caps.c | 62 +++++++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 56 insertions(+), 6 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index c25461042b3e..a367215bb8e0 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -11,6 +11,7 @@
 #include <linux/iversion.h>
 #include <linux/filelock.h>
 #include <linux/jiffies.h>
+#include <linux/delay.h>
 
 #include "super.h"
 #include "mds_client.h"
@@ -4484,6 +4485,21 @@ static bool handle_cap_trunc(struct inode *inode,
 	return queue_trunc;
 }
 
+/*
+ * Whether removing @cap, which can't be exported, would leave dirty
+ * state behind that nothing can flush.
+ */
+static bool __ceph_cap_strands_dirty(struct ceph_inode_info *ci,
+				     struct ceph_cap *cap)
+{
+	return cap == ci->i_auth_cap &&
+	       (ci->i_dirty_caps || !list_empty(&ci->i_cap_flush_list) ||
+		!list_empty(&ci->i_cap_snaps));
+}
+
+/* allocations for an EXPORT, before failing it for good */
+#define CEPH_EXPORT_ALLOC_TRIES 5
+
 /*
  * Handle EXPORT from MDS.  Cap is being migrated _from_ this mds to a
  * different one.  If we are the most recent migration we've seen (as
@@ -4506,6 +4522,8 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 	int target, issued;
 	int mds = session->s_mds;
 	bool replaced;
+	bool shutdown = false, invalidate = false;
+	int iputs = 0, alloc_tries = 0;
 
 	if (ph) {
 		t_cap_id = le64_to_cpu(ph->cap_id);
@@ -4526,10 +4544,8 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 	if (!cap || cap->cap_id != le64_to_cpu(ex->cap_id))
 		goto out_unlock;
 
-	if (target < 0) {
-		ceph_remove_cap(mdsc, cap, ci, false);
-		goto out_unlock;
-	}
+	if (target < 0)
+		goto lost;
 
 	/*
 	 * now we know we haven't received the cap import message yet
@@ -4566,7 +4582,7 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 		}
 		ceph_remove_cap(mdsc, cap, ci, false);
 		goto out_unlock;
-	} else if (tsession) {
+	} else if (tsession && new_cap) {
 		/* add placeholder for the export target */
 		int flag = (cap == ci->i_auth_cap) ? CEPH_CAP_FLAG_AUTH : 0;
 		tcap = new_cap;
@@ -4586,11 +4602,24 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 
 		ceph_remove_cap(mdsc, cap, ci, false);
 		goto out_unlock;
+	} else if (alloc_tries == CEPH_EXPORT_ALLOC_TRIES ||
+		   (alloc_tries && !__ceph_cap_strands_dirty(ci, cap))) {
+		/* retry only to save dirty state */
+		goto lost;
 	}
 
 	spin_unlock(&ci->i_ceph_lock);
 	up_read(&mdsc->snap_rwsem);
 	mutex_unlock(&session->s_mutex);
+	if (tsession) {
+		/* allocating the placeholder failed */
+		mutex_unlock(&tsession->s_mutex);
+		ceph_put_mds_session(tsession);
+		tsession = NULL;
+		goto alloc_failed;
+	}
+	if (alloc_tries)
+		msleep(100);
 
 open_target:
 	/* open target session */
@@ -4618,14 +4647,23 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 		new_cap = ceph_get_cap(mdsc, NULL);
 	} else if (ceph_sessions_torn_down(mdsc->fsc)) {
 		return;
+	} else if (PTR_ERR(tsession) == -ENOMEM) {
+		tsession = NULL;
+		goto alloc_failed;
 	} else {
-		WARN_ON(1);
+		/* e.g. the rank is gone */
 		tsession = NULL;
 		target = -1;
 		mutex_lock(&session->s_mutex);
 	}
 	goto retry;
 
+alloc_failed:
+	alloc_tries++;
+	/* a reply from the target may have added a cap meanwhile */
+	mutex_lock(&session->s_mutex);
+	goto retry;
+
 refused:
 	spin_unlock(&ci->i_ceph_lock);
 	up_read(&mdsc->snap_rwsem);
@@ -4646,6 +4684,16 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 	mutex_lock(&session->s_mutex);
 	goto retry;
 
+lost:
+	/* nothing can flush its dirty state any more */
+	if (__ceph_cap_strands_dirty(ci, cap)) {
+		mapping_set_error(inode->i_mapping, -EIO);
+		iputs = __ceph_inode_shutdown(inode, &invalidate);
+		shutdown = true;
+	} else {
+		ceph_remove_cap(mdsc, cap, ci, false);
+	}
+
 out_unlock:
 	spin_unlock(&ci->i_ceph_lock);
 	up_read(&mdsc->snap_rwsem);
@@ -4656,6 +4704,8 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 	}
 	if (new_cap)
 		ceph_put_cap(mdsc, new_cap);
+	if (shutdown)
+		ceph_inode_shutdown_finish(inode, iputs, invalidate);
 }
 
 /*
-- 
2.53.0

