Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526836;
	b=4fum7dF6BuRKSskm/xhAfcjjAiham+kHW0wV2y87cVtW/+SCt4v+V2wVUWnSQbWpaHHP
	 BwyHT2ILfoAXlzl1eA+5Lic/Qd3DeCvcxeIk/vkmXyxeFC9hNdIdHGEmx7FLH45s/0cj6
	 s/SIKH9l3aFBGz46jNwNAr7CjrxKhBfO0nAGYBfQ5KOpsyY7CQI3tQTZ9YL5B0HLk/Gdz
	 G1nlbXyU2+sv4CqisbKn9TUaqi5u/q6c5P9g8eJGKDCCWKVtDy9IN//UnXQD9X0t+aUyl
	 fM08GEZ0MNby9n38qdP8pUjYjMnb9l7BgEp9FEWwt2mk1zQ7hHfc6SmhQ+Ie3tgEabQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BBE4LI+A7FtMYpjpXKnHtUap/fnCNTIv4G5DJosku1Q=;
	b=kf+qNv81E+kOY/NDzNpGFUe6HjQY/YnZfxByJVlsJIBnDYMylpmU3/xYnEMytNBIACsc
	 YFsSH7+VMga1pg+Q2boGC3bMAmcM6896WJEdJ6JHzOg85C8qjddwUhyWJ61CoxPialT+J
	 UXq0Y9nDcbuY4hPJqNKAuFuUk/619TbgpzKDcOFuU0lE6YkcP4GPwUE7zXq6b+0OL9Aju
	 twOjALi2c6vLaCsdWgzBtHzE/k99v56b6SLjbpMsA6Y86ohi3a9YVrDRI0o4vjzD+nBfv
	 wJgybGxav4v4Mi4D9i0YeRiOYNX/wmSxt7LzEGXv/+6zwCbhmakW99MN2M9FwfWgpDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Wwx3L2rg;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57136607055F
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57136607055F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Wwx3L2rg
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso621168f8f.1
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526835; x=1798131635; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BBE4LI+A7FtMYpjpXKnHtUap/fnCNTIv4G5DJosku1Q=;
        b=Wwx3L2rg4RtUmKiWXfLx90C5Mc3EtKqCW+4dES7cHu8dOR5e2JNS7lMBBnEomYs5La
         Z8Xz193FVM+1XTBo5MHbc6d9d9L/z98bFJMXi5tv5a4KQJzI8YeuJ939liwJhvChLGMF
         8H4JSPiyJGyqHpMJwLu/Ii9szDtlz4m6W/5LSwGBRKgWqx8mwdd2Cre/k7laeiklXXi7
         NunWTP8mJZ4uYgoZ9Pv/lOCKovTxZC16CTIbVEI7VcPh1EyH4owrKx4jJhiRT31a4dD2
         kXhf2IXK72QvZezuQGfwEsGNaRRVG2EZfRNAWflXSVi4dyP4WD68P5uSwv+3iuOZ8TT+
         X1ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526835; x=1798131635;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BBE4LI+A7FtMYpjpXKnHtUap/fnCNTIv4G5DJosku1Q=;
        b=AeEr1KZOCvYDq84IFETGr57DclFPn4nG5P8WYEzL/MjEbAF4DA9k9pYG8q1UkBjUjg
         5WUnk+EF2gjYJIp2FhSSgASJMQhwRD4d8U2p+AyxACl6xOS1vmi0PXF7YNvUgo1EmWTB
         JL7hD4UvqDnCqGL6qF+s/wTwbJbeTCjxxlBKnKg8Cl7OsoOyhJTT1cHjYS8PW88WdR89
         U55P8M0MjRqKAnJmuFJG0vOuAHZbi7RYrf7Dbj8zL4tLXjWt1uYR64jbxNdavJONhYbG
         STj1ANqt8yEmARVNHWEX+ZLpxjKWJhY8Uw+lPwKwnY0rKTEdHinsiyPWkGzTpMswSAUy
         bF1w==
X-Forwarded-Encrypted: i=1; AL+hErHZHHbq9h02twxwsSQOBlLTVwRDDF63CAUjp/ePnkadP3rqNJ6ysi/xa4/mD2UN4nEYEczGCKjd47B8@vger.kernel.org
X-Gm-Message-State: AB4q+uHOKVP2QsPtz+4Ht0Gi7fkzXPVdbl1ylsnljpCd3S5b9UcCEw48
	zrCtoMSHbuHvWadjD2/buQ0ol0162TBjiHua+4Z1CNTDBnoGSoouQtFC3PbQze8A5bB6GUN4hUB
	Ox7VZJMU=
X-Gm-Gg: AZFdTZdqxqKSm4sa6vlsIrN/OODuOmlT9oxZ5rQpvRH+7w0xD0vAT4uiGKwQHaj/ibM
	fyDWJ0I8pvn6+bHOEm7+HusL6PGZutLcdCJi8o4m6B5ZPZhToqvuGxNLbNrUiZW0ocfXjcD9cS3
	yJPLjfaVVJz6Z1m/E8a2TwdcyflNkeroDTFKusg9uE7nja1emqr4JiLzyNQp51oGD3GYjvmByRK
	1pKnqMg1OkLTLF7rKuhghqCGjm+MHO2XSHNmH1KUON+BvSURJmtAmlul5WZLFyP5EHFWPUG8txM
	iym/XPYLjjK6h+0S3WHuLZZOlKhyvKuN+/0nFpKVlUSChEv3lM59ipUQTMmBSthBuTqRNKqM/Sj
	1aE8ZyQgG1Z8eeC/5kLV4+um/fR8hB1/S9SHsUHzElUKTaPH1IDxv8kG2ffapyYSdfIZFZSXBvh
	fixD6RLvhjHvXWRDgJKGuJ3G+Yjqv3ONznE3JHhl87zoMG5MyIzAlCNi3dAYGaU1+41VpndhfTM
	950JWWE6JFpfbQ4SZMIgWIx4EE74HhT0JmW1Y1jSbFVwR1ZYiZRjDA+DztP880mOztFLfJ4Ag3l
	ZFEO6KGmKX1Hs/sb8DKJgIun/zr4dU59vMtvD82AqTIlihRRrGJoJWSmS1Rk3CfB7xCo5N50AKC
	/zbXwTEte4J7/DyiygHyITWhxAWZghxKpJt4gVGLI36OtfFTsHIDh7aSIMg==
X-Received: by 2002:a05:6000:2789:b0:4e8:f317:f845 with SMTP id ffacd0b85a97d-4ec1cdfa45fmr3454149f8f.23.1797526834883;
        Thu, 17 Dec 2026 09:00:34 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:34 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 39/43] ceph: fence the client if a snap message is cut short
Date: Thu, 17 Dec 2026 17:59:51 +0100
Message-ID: <20261217165956.2732454-40-max.kellermann@ionos.com>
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

