Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596740;
	b=smmnYzx5ZuucpFTd80f6qM8DUnzRQrH3vpInKsVzG7Iw77Oaqw/9NhHvyVtj5PBzvuSk
	 bDUgptlJIOoqvIUEL/+grL2c0rFL1maPISsHK289QGReujWLzV0to6VAUyo181xeZzuKg
	 5iwWtsYWtF6ZuDyUGQQKHq4XsYWZ+NCI5D2vH0jUagVzW5bNAxMnNpKIswBmlo1zPsRiz
	 eABBBnnN1JbXPyEGvlydVmL+uggCymq+1MO+xLOOpzuET2HcOz84cK+nliyXLbfcMozpi
	 4uaXSTQpvRICb+EaKpYgozQ3bm3xWQE5uG10Us5z4wFIvhUbC6QZEkn/z002lO2V5oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mmM50vX7V2B1yzvjzicWiyP/ZGmaojis/lESikrJ09Q=;
	b=daZY1sK29eSCzbCNEg8JapYwoBP/zNzRQQjwsMR4cJXU8ypa7t159iOuDp/zV5bttgK4
	 R+8IHxo6zFgjS82IRE2KgKKHaU1PGmU+Rq+HHUfX1vuam9S1oR5Qj/nm28cMukmm7CmSb
	 R0Jk+BvFCulg7jtEBxpDX9i0G3eEhXRGkY/T4SR6ymllraPtr2WX444DaWdmyRIwc9mzy
	 u+Oj/HSsl6HJSZC0Yi+BVXxzixdXDN5OBknHZ5ne1aYspsz6grctBtqEJhOIIfLs0PlfX
	 k7rAaQrgmuyMAXMks4p09mhjNRWaBp2QIUkOuA9sd1vkMHLAjFXol3rpXW5OLBQ1GGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=FE31jGr4;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B2D606A69F
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00B2D606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=FE31jGr4
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so19005635e9.1
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596738; x=1798201538; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mmM50vX7V2B1yzvjzicWiyP/ZGmaojis/lESikrJ09Q=;
        b=FE31jGr4lqv1Gfnhr+igjBirQD0zapEuPPWG6tkEDVB7W2sAh+qwtWQA7nHIDIyahA
         7gRwyGP5QczqSXoNzvEmolHJx5buy4smM4Zae8q0lSG7hloT92WNZ2ubsEL4mbrW5zsx
         Adu8x5tuNqxY6ZqXxWmnA2Oktle/4GYAxMQcyQp2tImipWvnXloyh8gojcInMMBf4Cf+
         mhNHGSEmH/OFPKDvhwp+5l+YCZD4MZjvfu2UmAz8CpeBW5b/ZPfq6VaR9IfF5/OtaV8W
         MwF37QIXgT/L+Bkn0qY7WIkktQOchllg7gxnszrSMD6clsUk5qdB/cqmYB7r+t1zjoC5
         XN2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596738; x=1798201538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mmM50vX7V2B1yzvjzicWiyP/ZGmaojis/lESikrJ09Q=;
        b=ems7p20HTXIoVHUOaHAuvHlIsV1x6tb4JbTbnGVgXu7vfpiP2fQv22xtIE6z1+1Hs6
         TzHaL18SBVDAJhCP1DkABDIyoS3aRSr0aOYdwFShWQUplzOxS7mk6PzSnzMi/Vyc9o+c
         2jjpnuCYAlXx38l2giy0pz9x+9JUjMB9dAyoRaOpthpIRsIbnyHTKSlfB57PFoUgmzaB
         mwIhfEsUC/zaJzs/QI1aoQHTBrfd5umL3BYp4O15dbACCErv4VFtXyfTD4mpxtJhfJSC
         lGbbTA72kZD7KzD+agAb20zZ/Yhi5RG1SrWk4DvnXA7mbueif21N7nbFWm3bFxL9OSpa
         pE+w==
X-Forwarded-Encrypted: i=1; AL+hErGtf1pWxmLSAcYN8s0sMMhEPahaCxtNoUnX5wcpZAWs2hTXHHQEzn3b4u4rRONs5soPEe60bm79Mr9b@vger.kernel.org
X-Gm-Message-State: AB4q+uF1w1m7TrZBa/0NupyVtVu7MhGYE9HfTJtfTlwt3N2H9sHvVQh7
	3Mv8ttMXA7GVh0mgg274WkIYAIrw3RKdSnwgeT+GkyV8ixEAzI1+BiG2a4tlxXvOC64=
X-Gm-Gg: AZFdTZd1OSA+iJfqqcL6/ID9T4/ZVeA8y0OLhryy2dufsbXXGMO/tPoJJ7dDis6TzaT
	7eSdRgY/R8XZ7rYnI9ycUUAg9dZrYfA4cc5JN4PU4M6sJ9qXqI1hOycenBsO0w3jspNWGx6BFA2
	6k4oHvG767Lb15NYMH6TAbrwyZFxxf7SFPeqwHKAzLY28QqcHoSKH6TM7zwPJVngRu9UOgHNkFX
	hpxv4/xWdaqJUftKFzZ38T+qVoXWsnmvilqCQ06jAeQ/K7StlDjn0LQQUSIqN/DEkyFlDFmNaJC
	rtEj5MS7oVadg1z/HvyYnQEkdAYXHoFeG4fNneQvLwsmDAkTunNUcoF4eUpzLOIAIlmhJuVvQzZ
	AcKrGbJe9l2DBcpCP7h8Vgv+zn3xlTHT/BOCU7P+kCIGDX08kToPK9Ibr9MEb4543zzoJoID0+B
	eHwvwsHecsPYmVUf+jtleO3LDOlO2bgfkcM2AeZvt6zVHsxJ8Wu0MOvgOJvo2pJbHZLGMtcpm9s
	1Jyt3fYUUuSMKWyJ2cFxEhSDHlhkgWgabLUqLJFtJQeQCgu2YMk+/7OFNs9VtQVyEvaD10lcTNf
	m3RGVEmK9pR5dFkaVkix/IalflE0PP2Y4AW+GEFE9FBTy10mOzLK4IOFj+LpMryuCPkYGVTO65y
	KtLnthvjoG69rK40EHXjvSnZwf4C2AS2IvFP9BrgO+T9M9CTyjJc=
X-Received: by 2002:a05:600d:1c:b0:4bd:7f34:689d with SMTP id 5b1f17b1804b1-4bd9e0c085cmr73162665e9.25.1797596738423;
        Fri, 18 Dec 2026 04:25:38 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:38 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 07/51] ceph: don't take over an existing inode for an async create
Date: Fri, 18 Dec 2026 13:24:41 +0100
Message-ID: <20261218122526.3429257-8-max.kellermann@ionos.com>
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

ceph_atomic_open() hashes the new inode of an asynchronous create under
the delegated inode number before submitting the request.  If that
number is already in use, e.g. because the MDS delegated it twice,
ceph_get_inode() returns the existing inode and only a warning is
printed: ceph_finish_async_create() fills that inode as if it were new,
and the error paths discard it like a new inode.

Fail the create instead, and don't return the number to the pool of
delegated inode numbers.

Fixes: ec9595c080c6 ("ceph: preallocate inode for ops that may create one")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index b3e6da844762..c60e4d8a1908 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -929,7 +929,14 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 				new_inode = NULL;
 				goto out_req;
 			}
-			WARN_ON_ONCE(!(inode_state_read_once(new_inode) & I_NEW));
+			/* the number is in use? */
+			if (WARN_ON_ONCE(!(inode_state_read_once(new_inode) & I_NEW))) {
+				iput(new_inode);
+				new_inode = NULL;
+				err = -EIO;
+				ceph_put_string(rcu_dereference_raw(lo.pool_ns));
+				goto out_req;
+			}
 
 			spin_lock(&dentry->d_lock);
 			di->flags |= CEPH_DENTRY_ASYNC_CREATE;
-- 
2.53.0

