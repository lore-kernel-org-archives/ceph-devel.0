Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526836;
	b=EmeuwLoD6oUwYUyo2m1iSo1T2d8pFsos8QENV6y3qECWKsuFLIlXsHiM9MjkpCQBLuyg
	 KN00VQ7xtdvgJMelWPl+dZAl9OY2J0CPylaB0UJjcZzkQ/quvQk6DPpWasW3vZsJQDJy4
	 M6KFQ2cvgzOrsTOUa863UP0lgwEqnCKh7zvWSTVMNGtvdMUeTF5/rKd2NiaxlxSusWZTr
	 mn8Nae9NUdynkz4GqosTJ8/ClKO8TKquEO3U6rSPahSwYicDJ7RVsKitPUfgjQIx8iIHD
	 6RUt6Vox51ptlbhjN43XVqp7zfGEOU+Vs3lBYcShJAOs5aoL8YI53Q07l9QgIJlK3Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hMyiVmqQNR2jB4pXrZ/i+1xULR+lOvyb4sVErzhqzoE=;
	b=06twh2HaWsoiiYRpMKhlY0mO7mpOKA7rpsGcJBNtIsIjhlWWiOWjpR144X5sYK/XlwT4
	 iwXgQmK6kPnJ29LJUcldWFX7jkoKRKAw+vexmAEnl19WCFngbDtjsxc7+wqd8dcfzXic0
	 atN5Bdmd6zErjbQp0DiyU7x0KQpSNh6lDthZqSkDoEGtJ+ip5tkOiovbyZoHhulQpZI2a
	 9gIGp+dW31M1W+//ddyA6FBTXd8tpKvypSpxWJMsI/filKpgFpV+N4gcMD8TPUxMTvktG
	 v+0LGRlsGfHyw6yXLbxNIeHKlUjZOzskZ+jYeKfeFahylJl2l84ut0P1/WOYWzL9WxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=c3iT2csK;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16EDC606AA2B
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16EDC606AA2B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=c3iT2csK
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so930376f8f.0
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526834; x=1798131634; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hMyiVmqQNR2jB4pXrZ/i+1xULR+lOvyb4sVErzhqzoE=;
        b=c3iT2csKfJQpMIJ65ZEDcPclKpNlODt1JVHHu78hGHB/7KiQm6ek4d9MO2gDIrUAlT
         yIE/YSzicT/+7cOL8kMsCaFDD3EBQWXIqiYCDcNxqGo54essGpRl9C4ZlkuvJEMG9v2z
         xj73OPRvsliHiEtDHnK0GYnkiLyZh0alZ/ThiJAxTpr2Av8qeM3Su9oKn5/5Bn/CWXe6
         Ma61YqkD5QcsgZp30mBmQSM1sGN1LE5RwWY45NSsy8hy8yaq5MVKz0waP6ZqVIcK67h2
         sg6fNk0FkMvOQJMKmOM2fdVdiHKT5YXVDyVPLXSCgwQI4H7VLVqGngiaIT+f5wmg0Y1g
         G73w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526835; x=1798131635;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hMyiVmqQNR2jB4pXrZ/i+1xULR+lOvyb4sVErzhqzoE=;
        b=Pu+CCVqDWE8djvRRrC/PiM21zadYXlbHHRhnBFvsfTI/WIsyC8td+tg2yOXKSKVwWL
         KCWahH0iCq8eUpXCh1azhTfDYqyhxbsoRcxOC8Aly4CoGkPEjpU0P8hZ+77T8zRyd+Zn
         BGjlY0shx0gYeaUJpsemiEj3p16GbGNbXk0kDsBoikv5VBQgAwS2ohWmi5G3PsUh/wSx
         vCiuHoEsxtBh3rcpXYE18tnOC/uip9k2WfWbMkEdv8BEYUVfcJUEYzRjhkt5yzbqgNVq
         TzZb1DUYh1acz8n9Bi1HT6hmmtOlI/SWgvmrRT+DBl9aJ3CMv/6X5ADJ+fCbeQC+36jY
         XMUw==
X-Forwarded-Encrypted: i=1; AL+hErEZtlsMGXQz2DhvFBBheqgp+9/dfu1ScbZ6VhHTtEuPxfwxuDpXB999u7JRvKfu1AazhspZjeDJwzGZ@vger.kernel.org
X-Gm-Message-State: AB4q+uELPKllPervPi04KsOlOPHAoBKR12Ax9n5eOXjw1CXhKFa7toO+
	K+EMCGu3aYYsER98MNw+DdUhfi3SKChqJnIjttz5VXV/YhPpgtRCRcgo5MQgQafYn7c=
X-Gm-Gg: AZFdTZf79dmlr82xR0HqogeGjNh+sHw7Wv3gorGLlKBbies6R2JFbJMH8GEnZkHj7ZC
	MEXBGZJutUiGGIHmdKq+A1JCf4w6rF3sD/yuUS7LEKlCZblByl4ba6f1nTs8kIdmf+vFbcpmqg0
	ZltunSKIrwFgsiFnPn7SPRqRaXwEpLd5xcvT8RpmUV50bjPKMxH0S1W9UqiXM0AgNPsJFLFt9Be
	I+2Ty7K7/9yZIZR+f/nDBojOBGH8LKnJZf50ASJ1eLiy5gTZH9dUmx5G59gYg0Bu/OVQGMM6Mri
	JV7jgSvrXq9reiVKs2ex3vxrZcL0zdMoBiFDk2Wm4QrpG2rO8JLmIyEEyfpkkoP3nJZ1Mwsd1A3
	v47AYk7ZORCOqoUuSJxuVmK7WsVE8kWzK1pPZ+gb0LJz3vRyjqzOp9M5i3Zr6Vh/CLTR1qkZt0j
	VOUFN8oD4Ja1zumVj0RFy7Ln4s3lXrtNkrd15ZkU37lWL5MFHrEzh/0c9/LwujSz/4q/QoiJxDL
	0oPp/kI+pMtO//XeRgQwObTWFvDlWbAVAq6nU3hIXj/cTAgBIWG8E974GA4cVs/dNgqDpc+DC/w
	v3zgWN1RUntbWuMDlC2+jgshwqy7trvw5HPVlnSVJCe1TCaEDCRZ0xT+uVS0x3ftdKO5J4F2t5b
	Yycam6fujcI83apE12sqi0cRiI9ajT/hySvaFfYxUL/P0Apl1tCg=
X-Received: by 2002:a5d:4441:0:b0:499:527f:ce55 with SMTP id ffacd0b85a97d-4eb8598d83emr6933961f8f.27.1797526834200;
        Thu, 17 Dec 2026 09:00:34 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:33 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 38/43] ceph: fence the client if a SPLIT has bad split lists
Date: Thu, 17 Dec 2026 17:59:50 +0100
Message-ID: <20261217165956.2732454-39-max.kellermann@ionos.com>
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

Commit d43fcb0d6bac ("ceph: bound the split lists in a snap message
before skipping them") makes ceph_handle_snap() check the split lists
against the message.  If they don't fit into a non-split message, it
leaves p at the end, so ceph_update_snap_trace() fails and the client
is fenced, but a SPLIT is dropped without fencing.  Dropping it leaves
the inodes in the old realm, and writes after the snapshot end up in
the snapshot.

Skip both lists with ceph_decode_skip_n() for every op, before taking
snap_rwsem, and fence the client and close the sessions if they don't
fit, like for a corrupt snap trace.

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
---
 fs/ceph/snap.c | 52 +++++++++++++++++---------------------------------
 1 file changed, 17 insertions(+), 35 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 6821f7983013..8f74cecd397b 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1050,9 +1050,8 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	void *e = p + msg->front.iov_len;
 	struct ceph_mds_snap_head *h;
 	u32 num_split_inos, num_split_realms;
-	size_t split_len;
 	__le64 *split_inos = NULL, *split_realms = NULL;
-	int i;
+	u32 i;
 	int locked_rwsem = 0;
 	bool close_sessions = false;
 
@@ -1071,17 +1070,22 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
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
+			   bad_lists);
+	split_realms = p;
+	ceph_decode_skip_n(&p, e,
+			   array_size(num_split_realms, sizeof(*split_realms)),
+			   bad_lists);
+
 	down_write(&mdsc->snap_rwsem);
 	locked_rwsem = 1;
 
@@ -1094,11 +1098,6 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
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
@@ -1165,26 +1164,6 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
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
@@ -1210,6 +1189,9 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	ceph_dec_mds_stopping_blocker(mdsc);
 	return;
 
+bad_lists:
+	fence_client(mdsc, -EIO);
+	close_sessions = true;
 bad:
 	pr_err_client(cl, "corrupt snap message from mds%d\n", mds);
 	ceph_msg_dump(msg);
-- 
2.53.0

