Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839590;
	b=RedvsKhz0OFYAqijGCFuoyB+Nf0S/KpaiKQPNT9Dcku3pazaC3ORq3Hkj5V565zKJ290
	 jsLBJotkmnRgs94pR/4wg6gwSbUnz+Ln56LFhErhiX5ecAmdE6wahQ8rI4gn8cIbsBnHy
	 hR4ZRKNyH3PvYD4UaPydtnQmrWhOyAXN2p3yQyzoIIg8sfQocYmOkS021681TlzhR2Vmu
	 7hQbT3MW8OsKOnqjfo0IRfjkmWU6hJBpAWMTx4hm2zJ0MQdvg/eWiffCE29d6vdexkWvZ
	 EDkALSKArkKEqNtt7nIvrCwQ2eG9SMk45zPHwsrzeH/uZZ5plFr23pgLjpZmT/0rLUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lEdrEUkyCPfXV65XceOn8F6vX4MirdvhKIBMaTjEDsc=;
	b=2h5gQoGrUyUlsI0p9/0WJqtSiVKZGWhSCR0EzJTc9ubYrzZUt+KwL7Y0vzFvYz4yiDFP
	 r6WEnnfhgwZo2f43EFN2to2jN5i6AJs449s1AmFnCP1pXGiHPA6cYW1CCMa2RvCNQfgGW
	 TLV2oM6rVmzJ841l+X5WeF41POpb9/L7iM36DlAOG6WZq65f2uqX+j00wpr9D0nMotJPu
	 U4SJYq9kfuD5qEWEihuydgot84tD6rZ10WGAGkrpDgS8nSWq180KGz+exjyQ94EJ4n/uY
	 xzNXvcXuGPcdnTODhKeKo2Y46DLdas0U8dmjyTRKfVvxi6k9JXAiMZ26XUDezhOLM9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=HVRHx6Eb;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C2CA6075F1B
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C2CA6075F1B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=HVRHx6Eb
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so17880565e9.1
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:53:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839587; x=1798444387; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lEdrEUkyCPfXV65XceOn8F6vX4MirdvhKIBMaTjEDsc=;
        b=HVRHx6Eb/kfHLbvrNeyunHMVsp/up+YlHYtvSt3xI1XOacYPfExvat28KUSUb5IUHW
         OCN5TOinl1JO0TPiiLV2Pq0W9dm2bKCRlrF9XzmFoDUDvRnfjW5QE1m1H2NqzCJQI7c5
         9rknac/W7JwARNGf7WadO+WD6E7jdTPWM18Gal2cKmJNoIGbRHlowuYCQ5sNfK6Dpfr3
         VGJifPXkM/OMFjUQLc+eW1aqxSHL/1aSVSJ3yMeSlOUfSyELsngnnDtc0TPbyq710l7s
         VRlu09o6FQDd5jHAz/8iZnS2/ZsXNBrQWYNFB/Rc7w4KXybfSt8tkSJCwfxegeqzjObT
         03Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839587; x=1798444387;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lEdrEUkyCPfXV65XceOn8F6vX4MirdvhKIBMaTjEDsc=;
        b=nz3z/fqVOkseHjdEj6o5Xub1TxcHsczXDPzDDo/GUmYdPgl5jAN0IclLYnhQ5yJ/Wu
         DotAKl+T6+ZSv99SHWPVXbF4RNGgPFgiidjR6jAcJntNgQ0mDs/VgtT8jgZmANCrGP8f
         QEmJb6zdvYQmGXeV4TAsQSeQUQs0+0aHk2cOl0jGS4tLDTVxicff04/5AVh/Br7f1uSd
         hVo4kq+uiqNIJl2g52BryrxjW8lgJvyfeWJapddJdcNYs1EDvFJZbg1AVHOzQ9kDj+ko
         Hi6IAspke7+tZnxYonvK6W6ZVi3d9yuwNj2bDqgwaELTbImPW5PX5utURHZ+S8idHKBd
         5bxg==
X-Forwarded-Encrypted: i=1; AL+hErE9gEhYsWEsPWapZ08U0mcHvI124nXPu6552f6Frax0g4jOUV3LPWOnOFgu9wEJfjNKRo57xsE4KQyx@vger.kernel.org
X-Gm-Message-State: AB4q+uFDDNaSbAT9mUeFXYw+5WX5smuJ+UWXp16DkZXRhUJi9Bw8S4qV
	OGPfizbD7mqgWXMUbzF+wTaVt5pHmZ7ooXrvvfBmA4ZgdDSp12qDMKfmhbRbMzOg3Zi8nKpfdTI
	na6E7EXc=
X-Gm-Gg: AZFdTZfAm4/5Tt/zBXYZ0C/r2hm9ejN/41jWjpBs+Z6zLKMKya5uoo4YOk0vgONmKG0
	EErDgRkHtSMjwQ3howoGtksTzSQFZMdund8PhN8xorarws0JZLqAR80EXTmVeKyTuaa5Bq/xd8O
	KhBSL/X3UsVU7G4VxeQzGUg6gJwcO1rzT+255KcwaViaAtAhkm0RwdbmNCnV8EYJ4Xzkugxd4Yc
	1H9KOe2DII0QNhEwyVeJGCowelU9kHM49uPaTbhK7gImIPLfF8MEqhqXpGLZRrraMVEVESMYww2
	BjDaXk3OOE60cQvLrqsp2yDYq/jHAzB9bcquadA+GgsGYseSX2X+76IFCW+VUypdqJ3ZDsAqMFE
	40qlWlEw+MfESd/nHlTX5SXGiBUBwGJutCkZ99v2iTOUZOlJ3rY+kOoECwfla28cpwAFtbyPADe
	YqUOHLRDkn2WlMM8oISUlkBAgfEEMxdqc8lhEEpPKyv73r8VyZp15NdVZrYYYLk6T7AgXN5UJZF
	st9TrUyDtWEE8zow9iH2R/pgAGhTxy9kwyGliPbOitSOYKUtaLyzDGHO1EumTJ+ytEqwr1SD0+/
	Z/LPPQ15QNSlfP+/AlkCwr2nJramripoAV7ncI/Irxms3yphOVeBJkhgw/NFDcB+1vqtCvG8dZz
	eh3DQP0ytT8IOX2I5qpotI5zkCeKfZYJV6rcmlAeYeuN6t2uh1w==
X-Received: by 2002:a05:600c:6dd6:b0:4bd:99c8:ffbe with SMTP id 5b1f17b1804b1-4bdade4813dmr114106655e9.7.1797839587559;
        Sun, 20 Dec 2026 23:53:07 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:07 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 59/64] ceph: fence the client if a SPLIT has bad split lists
Date: Mon, 21 Dec 2026 08:52:04 +0100
Message-ID: <20261221075220.308494-60-max.kellermann@ionos.com>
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

Commit d43fcb0d6bac ("ceph: bound the split lists in a snap message
before skipping them") makes ceph_handle_snap() check the split lists
against the message.  If they don't fit into a non-split message,
ceph_update_snap_trace() fails and the client is fenced, but a SPLIT
is dropped without fencing.  The dropped SPLIT leaves the inodes in the
old realm, and writes after the snapshot end up in the snapshot.

Skip both lists for every op before taking snap_rwsem, and fence the
client and close the sessions if they don't fit.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org # d43fcb0d6bac: ceph: bound the split lists in a snap message before skipping them
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v2:
- fence the client and close the sessions on a bad count, like on a
  corrupt snap trace (new preparatory patch adds fence_client())
v3:
- rebased onto d43fcb0d6bac, which fixes the reads outside the message
  with bounds checks; this patch now only replaces those by skipping
  the lists up front and fences the client for a SPLIT, too
v6:
- keep the type of i, drop the initializers of the list pointers, and
  name the label after what it does
---
 fs/ceph/snap.c | 52 +++++++++++++++++---------------------------------
 1 file changed, 17 insertions(+), 35 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index cfe501010ebf..be4bbde3239a 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1052,8 +1052,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	void *e = p + msg->front.iov_len;
 	struct ceph_mds_snap_head *h;
 	u32 num_split_inos, num_split_realms;
-	size_t split_len;
-	__le64 *split_inos = NULL, *split_realms = NULL;
+	__le64 *split_inos, *split_realms;
 	int i;
 	int locked_rwsem = 0;
 	bool close_sessions = false;
@@ -1073,17 +1072,22 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	trace_len = le32_to_cpu(h->trace_len);
 	p += sizeof(*h);
 
-	/*
-	 * Both paths below step over the two lists. size_add() and
-	 * array_size() saturate, so bogus counts fail the room checks
-	 * instead of wrapping.
-	 */
-	split_len = size_add(array_size(num_split_inos, sizeof(u64)),
-			     array_size(num_split_realms, sizeof(u64)));
-
 	doutc(cl, "from mds%d op %s split %llx tracelen %d\n", mds,
 	      ceph_snap_op_name(op), split, trace_len);
 
+	/*
+	 * Skip both lists even for non-split messages: the MDS can include
+	 * split_realms in an UPDATE.
+	 */
+	split_inos = p;
+	ceph_decode_skip_n(&p, e,
+			   array_size(num_split_inos, sizeof(*split_inos)),
+			   fence);
+	split_realms = p;
+	ceph_decode_skip_n(&p, e,
+			   array_size(num_split_realms, sizeof(*split_realms)),
+			   fence);
+
 	down_write(&mdsc->snap_rwsem);
 	locked_rwsem = 1;
 
@@ -1096,11 +1100,6 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		 * (with caps) and child realms that belong to the new
 		 * child.
 		 */
-		ceph_decode_need(&p, e, split_len, bad);
-		split_inos = p;
-		p += sizeof(u64) * num_split_inos;
-		split_realms = p;
-		p += sizeof(u64) * num_split_realms;
 		ceph_decode_need(&p, e, sizeof(*ri), bad);
 		/* we will peek at realm info here, but will _not_
 		 * advance p, as the realm update will occur below in
@@ -1167,26 +1166,6 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 				continue;
 			adjust_snap_realm_parent(mdsc, child, realm->ino);
 		}
-	} else {
-		/*
-		 * In the non-split case both 'num_split_inos' and
-		 * 'num_split_realms' should be 0, making this a no-op.
-		 * However the MDS happens to populate 'split_realms' list
-		 * in one of the UPDATE op cases by mistake.
-		 *
-		 * Skip both lists just in case to ensure that 'p' is
-		 * positioned at the start of realm info, as expected by
-		 * ceph_update_snap_trace().
-		 *
-		 * If the lists do not fit, leave p at the end of the
-		 * message: ceph_update_snap_trace() then rejects the trace
-		 * as corrupt and fences I/O, and the MDS sessions are
-		 * closed below, as for any other corrupt trace.
-		 */
-		if (ceph_has_room(&p, e, split_len))
-			p += split_len;
-		else
-			p = e;
 	}
 
 	/*
@@ -1212,6 +1191,9 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	ceph_dec_mds_stopping_blocker(mdsc);
 	return;
 
+fence:
+	fence_client(mdsc, -EIO);
+	close_sessions = true;
 bad:
 	pr_err_client(cl, "corrupt snap message from mds%d\n", mds);
 	ceph_msg_dump(msg);
-- 
2.53.0

