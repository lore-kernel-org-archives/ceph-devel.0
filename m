Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596767;
	b=miJXX/+xlxeJpES6nL4Yr74vgbi+zZbCBF4x4TrNj+ItVgixj5bOn3RPPjz86myztPZh
	 xfRjaWQdlJmoUtYTOeJJBgkREtwTSZoEfUSqM/UqGXivjGs99DgJNEN/6uXc9IqCZzhNL
	 KhsdJlCxP3rFtX4MViipvyCpdz5dA/4TB18D4b011RsR3L5HKbP5Rs/DAWdS80u8hR+2/
	 HAIuf+0F6Z3db92CDZp/3DEhVEHtYL8Gc0ygPKaImz+dIfksVCCUcDV+Tu6eHqijIe1NI
	 1AJ5AGt7esT1a9MKICjHbfdqxDNqfn8iKeFTZwAyiVJ+PcBzbNDS0FpxGKqLVFS/2nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hMyiVmqQNR2jB4pXrZ/i+1xULR+lOvyb4sVErzhqzoE=;
	b=lDh0uOJ2XrN7s+SqpTSjbFwIx2SK9HrHQd1mGjAKu2/P9FGJydeKvDHP4C9pXEdDkv1K
	 kSf53T1aFy4yT65mZ9h6Kuu3gTxYmeCSdhhmZ01YOsOdMsl/AYhCHIOKlaSnjSOck+dq+
	 yPOD2vvADny7WSjQmZhbnjsv8V6vHkBZi6rMBXqF7WBsJPG/zu/rbDM/4c6twU2bZj7MX
	 HNRFcGjqFPRE1CqHa6p9+i/3OeAb8zuA7zFebBdAiY9/+puJaAQdjSZly4bvIj5qSVaAh
	 Cj1vpoM4aCjUwQAPrJ/Rs5HMXDLQBK4Y8x8EyaUu8GdJRDuMn0nnv4v+9Dhv1EcLD4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=i9tRFvra;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7323760727DA
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:26:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7323760727DA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=i9tRFvra
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so14943835e9.0
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:26:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596766; x=1798201566; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hMyiVmqQNR2jB4pXrZ/i+1xULR+lOvyb4sVErzhqzoE=;
        b=i9tRFvra9I1mrFMefud6jcTaZOeTCDjCxBLpBvILtyoSwpj3igPsL8Nuxs7qhMqZUu
         nD5M4EMqqLkxnkLBBzIBn0GLDQ/Y9IF05e8ZnaICGrVCo3xgLBn1jprYYbPQafCghNRu
         yjqKl0nZMVV/HpwrIWBDUbCzp2boybmCGCRsYP6Hd7zU61qUykNPCsvXQ7Q5BiS/blDN
         6fA9JHz+OorjHK/KOoq/da9RjCJvIDjx29mjy+NkutaTi4RE35jK2zTTL+C95uVTrBtC
         vhNT1Zbv4FdVDQ8/oz29/TQNJ7KQb0hrfdBMXUEF4wwsp22N+sJO46G93DR7V9yooG2A
         QClg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596766; x=1798201566;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hMyiVmqQNR2jB4pXrZ/i+1xULR+lOvyb4sVErzhqzoE=;
        b=hWWDRr8EM7eCCJgbLfBribvD1a20XuBtUVyPtH9Jscs1kir1Cv9PplZtyEldps0r7U
         J8iKEsjIm8lK4HT4RrE5X2FcWZHUYj3WuvcngRpidejPXPdXtosU5JNV9pN+zKcKkqmp
         puIdofX6cBbJ9vT00kjALnWld8BSGC5GrGqKq0UfNCSAUmDu3Mb69liyLwtk6wmi828T
         0ujirLbVXRfa/mTf6TXL4Zei8yW4Wb3RX4DBHxzDVvwtwyRsXybzxAGg2CbK88phnAhs
         pKjx/5wjkz/4mFA0ZJHkwgkMy16Hb9mGtCFrUDy3/7Xje3MhA43VtC8/9fQZ4001bzFb
         lNYw==
X-Forwarded-Encrypted: i=1; AL+hErFpKsxMEtIHdsQFT7Eoxw4hE9soRRIX/ZgRmiDelepSNKniKKIimTL6ltjNgZNSATXktP62c6QZ1Lhg@vger.kernel.org
X-Gm-Message-State: AB4q+uHyd7hIUo8tOY742p8ODmLfcD7BbwRcCY15Zl4GRd+61jCUw1Id
	E5pOhZJWTFn9YtEF/6MwbbTx4aLi87TLyUpBH36BrZxWv8I4iGYjw5PjThAbMMGf7S0=
X-Gm-Gg: AZFdTZepP7kTs3lASEcT+zmuJH9oXobSiQOdXRxzhLa+v5Ew7xkWZDtZJmp3mzlakKB
	iMy/yQdw/7HR3Wpyzygvdv3sCDP2JotSc0FjPBN49UYxZwXM6wLR++Ondj79jgyTlU/BCZmJ13H
	SyJwhZhezrhbKjSwz+ZfyQgBrkGBaZber7Nt3Dz/Yd4uJkdV5xJ/XK4GLN0p/RXlQNY0C0/1wwi
	KOJIUsqKH154b5iEfguO3THBbV6Nz5BkGlUPwnI+IQEHwBjEYoVCrWXgV/ZWITPtTuH0Dxmy7l/
	J2/ef0FaM3bC1LkLQ5KGUkjCNcQK8KQko3KLRfowUnIyUYtl1o6mw0Lf5NjQp3868yTLP2p0l0A
	EHZSHDwFIR6dfkD05s7oGe7ruci0L2zF73z6Bis/cqGHOdk8oafRbuXKHv+/GpyhlRcCH1pu0jN
	5iUZEpx+kOnm5UB8lInmmlFXsDM6syi3XZLT9czhKuoG/Jn6wSp6VclAxB+y7HLVIQmGVbBHPcE
	wd+hGauhzlceJ41jyDhS4Ae8BFTfTjRi9zWZV2ybXAH8hE73n0giKBGeXzzNJf0wbd6kGNp03uV
	gbB8WsZPU7NncfbSXvJxmjNaV9XBncbJu1mCKdTOreEUnzMrYEAg1mGL+70ekV66GVj8drP8VC6
	ff5jCQMOsT8XACQuvsjXRXBOKhR36r8kKQe1jAc6aXWNIaOFg9YA=
X-Received: by 2002:a05:600c:3f1a:b0:4bd:a1a5:451e with SMTP id 5b1f17b1804b1-4bda1a54939mr71336465e9.0.1797596765846;
        Fri, 18 Dec 2026 04:26:05 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.26.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:26:05 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 46/51] ceph: fence the client if a SPLIT has bad split lists
Date: Fri, 18 Dec 2026 13:25:20 +0100
Message-ID: <20261218122526.3429257-47-max.kellermann@ionos.com>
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

