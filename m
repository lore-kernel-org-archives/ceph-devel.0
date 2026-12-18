Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596768;
	b=m+OdnPT3ENKRJ5cv3dluCSnSyAAZRa9LUdlif4MdOmYiDc5x5KIeFbaCXoslR/q3OD+9
	 t6nzDGX110QETgn/du9+xPLIVDVYAlH7LFXYcq8VTEfrjKuTlTEqrCzTVlLW1+aBUpUvz
	 BVlOEpc9klQC0b/gfvt4dp+zmjK+aXEJO9l5SY31M+j/fTMquID0aqLaUzhVha4B0720B
	 U8+E4EXOSs3maVYIiqZTZ90Va66gbDcQ4MwVoST5GnIRxEF/D4pCwWQfvWHL6jDlmAGRY
	 BQmMUnZGodd2FKmWQXbQhVhH+LwzFzqwUlVEm74QazuljOPwPlEp6m1P1jrhkU1t8ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BBE4LI+A7FtMYpjpXKnHtUap/fnCNTIv4G5DJosku1Q=;
	b=Gh5d/rmwPuichc9WOiufEGZzCnrf+BEDs+RIBaJDwZ393gslsNK4sGufVQ9unvY3JGy3
	 d5ttKlBxzYTLKT7HFxGw33j7XQ3sdrTeLGliYKzs118P3Yby3QKmqVgj+9l5+VmT5Mu/j
	 lY5lUtPUd6lmqPzuhzJ6ZiNudbCbhu4ifGKil3kwPtNrIxdNvQz7XXOyU5LQXl+J9ku7F
	 yiTszh7LbMvlwm3r9f6bt7ZP4GkqLJVUu1MfSCUBQBO1Sj6Ro4+kW3vNOTEtJ+Wyg7U2A
	 LQhngRRkhUm8VKtJgr8cs72kVUN6Dh/Ozf1ByStp3Ji8plz+luj5Kk+gs+Fvdsj4eSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=OcWefN26;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA45860727F5
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:26:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA45860727F5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=OcWefN26
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so14943965e9.0
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:26:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596766; x=1798201566; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BBE4LI+A7FtMYpjpXKnHtUap/fnCNTIv4G5DJosku1Q=;
        b=OcWefN26P5SsDEqjfpnD/iv/RVTHKD+k8Adzs+ZjCO0WsR4wzEGbN2XmGOZhtQTl8Z
         fjK0ACgiimEnh6KW+6+hMZJS7RDieHEWsD8Kvo0eXaJZNbwyKEZfuP3jla42J9XD5mNO
         WnlZ+8oGsLqBJ+8iU1NyXynTqf6SVe3w4BYBx3tPiIVgWrNm2aBJwdi/raLjovEZVbi/
         WSO47Q2DNI5h+edRuSwgyXvBCvAioUoo2W/OfKDV6zZarAqq0Teyij0SALf8CCT7jpSe
         BXC9a0fiVvXHmfWZDfkUZpBRtojzpBGqxzg5KmgFRl/0xHzFYqjYjgcO4gP4YGWt+2k9
         ImmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596766; x=1798201566;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BBE4LI+A7FtMYpjpXKnHtUap/fnCNTIv4G5DJosku1Q=;
        b=GYPG3PxOAivFyB7seQ76UHAtCb0guP0wXCzSNKxiN61fZMuZIT3hB8C6Vg/xQ7QsDR
         AeYf7U8rRUWXaGMOS17JxrOWD/Mwfgr40UMyncKWm/tpiXatBliT9BoPIlYvakq2vRsu
         hhbPBXKGfNnWmS1UumK6vxy9fevDIYNNjFyC0Leb27uImt4sqvUq2M/VWD9cZhzS+w95
         s46mItD8ciyX3gkEQzdYJmIoIMpEpYDyKYbxRWrEnXwPtK0lu/Z55Qz7VG6P08FGBJuP
         gH4XQD6KETGGD9ZUkwsoVIeMhcNAti8G9QcBcmYxgrafGf3jiOD5w1RYV1hkcGv/DOvV
         Axhw==
X-Forwarded-Encrypted: i=1; AL+hErGeSsg9IyhRsP6ruQdw3ioZawyKVwhlleX0+pvLXi0bjRUqbqtGK/8a2hd6GeyQ/i0GXMXevoU9EMOP@vger.kernel.org
X-Gm-Message-State: AB4q+uFtjsEyD7FPFr2WWtRJcvrjAU02THO1fTdTPKAoD2ZDrTN2iQES
	zboBq9iQQeFlJb1G+yCbIlhn6iAQQMvjxxaQMUNIgk/cjS36aImmLIINZ8uhKrnFdVA=
X-Gm-Gg: AZFdTZdop9ZuGA7Lzb1JoDpQJgezz0rUE/VaASufQDZzAm60ockM+v7HYmUIy+6eZmM
	MR0sN6vtuzo7fNjhX6yRs3go8tImO3eauaR5lxoVDjMikSL0hap0uZ7L8GXKK4+YjyI6vCN4vWQ
	QZeO/hpCpOYLVh+aIvV4XIKy8S3DTRe/EMMWcCrUDjdQA47dOkB0Qpu9FWcHEMo74cF+nfAga3I
	yyLv+zLiTUXBBG7E0heE80njH3GoXLt5Fgyv5DsIzD3OzbnV6paPWZOcda4dOmsluXzjj9sx9rs
	la0ehw5m30hQ9yQCEo8OKhkegNWZ25EV1KiOoBxjSWz+zemwKALPfmd0ClpiqQmoVsgL913ZGRF
	UQPb7f80CJsNFN71FLU5Gm3F6BZbcAoF27CaRwoRNbmM5xoo8NXXMnQvgrGeOSDcKs4tlv4M8oE
	eKm7YAxhjSriCyDRNOatYmvG8h5+krj+Hd+K7nsTBlaszGUo5kI8Kq1trGAr3s109RhL6KMVrll
	oX6nAHgwTfc3wwc6nnwMy4M/ST1XMVTiTOqMFMBhsA/3kc6EhgY/anSYpXlS+WcZtU3TL6M3Y2n
	17Wk1L6blqsEhm1ftoqSQb9X7wgmlW8wvkclpZy1CafIUk/0HSuWgtAFquH2x+zt6VBHaD9SO01
	1XzJ550DZH9HIARVfz8pcRQC4Dd6mjGTNykNFGxJB6Hf+CiUgdQEf+p/98XpEY+yaO0JXLhS6rQ
	==
X-Received: by 2002:a05:600c:384f:b0:4bb:6814:7391 with SMTP id 5b1f17b1804b1-4bd9e116e16mr90941365e9.25.1797596766488;
        Fri, 18 Dec 2026 04:26:06 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.26.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:26:06 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 47/51] ceph: fence the client if a snap message is cut short
Date: Fri, 18 Dec 2026 13:25:21 +0100
Message-ID: <20261218122526.3429257-48-max.kellermann@ionos.com>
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

ceph_handle_snap() drops a message that is too short for its header,
and a SPLIT message whose split lists are fine but which ends right
after them, without fencing the client.  A dropped SPLIT leaves the
inodes in the old realm, and data written after the snapshot shows up
in the snapshot.

Fence the client in both cases, like for a bad count.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 8f74cecd397b..6cc3806aa401 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1060,7 +1060,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 
 	/* decode */
 	if (msg->front.iov_len < sizeof(*h))
-		goto bad;
+		goto bad_lists;
 	h = p;
 	op = le32_to_cpu(h->op);
 	split = le64_to_cpu(h->split);   /* non-zero if we are splitting an
@@ -1098,7 +1098,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		 * (with caps) and child realms that belong to the new
 		 * child.
 		 */
-		ceph_decode_need(&p, e, sizeof(*ri), bad);
+		ceph_decode_need(&p, e, sizeof(*ri), bad_lists);
 		/* we will peek at realm info here, but will _not_
 		 * advance p, as the realm update will occur below in
 		 * ceph_update_snap_trace. */
-- 
2.53.0

