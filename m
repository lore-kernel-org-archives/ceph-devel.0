Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596762;
	b=oZA8T1PN7Tco1xmD6+vKVDPEij0Qa9kNT0BBHfZjcZ0Fu4RHuOaFTE2D7ENK3YoQIcej
	 o8egKQZ50iebi0y6HdIor43+wH+QbpOX5qmMQV7FlBhHm6broE0jisxTxQsDUkFD7ZTSQ
	 u8peIqZaobrZWwyMIeULrrTHa3GpY8JVnB4B4+O/H88iLroci3UoC/NJ5+RqbsHfKnnuD
	 BKYYGLksUZs5FFQ1abqkF/k219aDfLx8Tz0MOcnQlCyhQbd/HhnfpmTgvEP+VgbULW5Jn
	 Ca/16qtr65xDtSI1Upyd5/bgNzNVAu3miia2Cr3+iklReUYEZGExNDWut2GrkQ2K7CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kaSuhix2z3dWj3In38iLketHWcQCrMNLCw+cChsVX3w=;
	b=rWUSCUlY2VQ0ZcNf1GyrGqmKR3GsP8Qlufh+KK31PJZf8+sXDo7TO9FIXnnJ4cgJ9WX+
	 mIC6kS1nC7M3tgbYwUjRlTosA7RbH3zAjSVoBGXMJXWtXRWAXs/uTJKKeiD4/pq0pDsLp
	 4UFhfCzRMzhQ34eFbKnP5nY3uFRpMReIjCeqvcO1DTvCapPq5UKKgh4ENfsiYgSqzHd94
	 lNx5tyDFV7Z2XyHfAbU4Q1TK3npQchoBur56o8ePZ7WKFLBFzlviDQ5QG0GLCNGsshCQe
	 DTb4DDVtzxwqOo9ZBXjvdHB4eJpyeMtn+/erXaTlEmosbh0wuO1plalUvfEIdovhOfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=OqDHTj59;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E07F560705F8
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:26:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E07F560705F8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=OqDHTj59
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc28257948so14272385e9.3
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:26:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596760; x=1798201560; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kaSuhix2z3dWj3In38iLketHWcQCrMNLCw+cChsVX3w=;
        b=OqDHTj59Suq81JEGqs301v7noUoH93UYIMFrdcWKKTCsFE2C/4nAUEFgccHwO2xwBU
         O80XvlyxKZPsh74ViMQOon6XmUc/dA6i6KNv8kMuFGkoxH2JlQLADpr9Qo55lT0dn4V4
         Nkz7ZR3JHG3PeWOUhrkEm0yyLe8EQGa1al0P4R8lOo2MsusH+aUbjbOVacb2YUx65X5l
         tQ8Oi9F/GZd9b76W8sTntKmtdTvNpRaEBWTAbmB56qcFsPog9bKat8dNozUx5u2wB+xz
         oVCcso6GTn58qvSZeHqkZwYSN/1PgK9tR9eJgN64F9qN3++Igxs+SdtqBtecceeJt4C3
         hnZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596760; x=1798201560;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kaSuhix2z3dWj3In38iLketHWcQCrMNLCw+cChsVX3w=;
        b=OrNBuYNXKtF2Xw0VjCYo5+ApZzSD3y2PaokXSRUCTI6M+AdnRPvnpGeq7/MjKx7kn5
         M7VNyM+Ck56rdjcgnV8BOiL25JkwkWqtRQmcmwQHyIkSRr597+IinBa94kh7O6X4yvH+
         EBJXBbczCpyHEPDuA/TNlo1JbnU3aO5mKRZvPKkYyihn7EosOg7DhrPuEHgDezus2gty
         AuOFJSf0mybq53UWwSr7T/z85VD/pmfwAllqhPfcLS72Po/Y11WnUn8SLukOVuHV3nU1
         H6R5y2oYIHZFdViz7Es32OJPbyNDU8RDoGewQ3PF77+NqYs9tLOGXwIRHuANQFLAx4qy
         dwuw==
X-Forwarded-Encrypted: i=1; AL+hErFBk/sEb0jWX13n+oIrOsbmoljUQ5HjcAnnXEp5PGfzvx6lhcZJkbxaph2qxjtG6yyBKpcHRl+ZNqcO@vger.kernel.org
X-Gm-Message-State: AB4q+uE29DAVsNc4CsNUGR5nCcQam6DCqHJUBk0KUyKCb1Ey50oIZtdE
	26GmTxv3LbywFjYGqul/tsaaf0RrcFdfwVNuaPefvod4rU+6kJU6sp/MIhhnUSNSpMQ=
X-Gm-Gg: AZFdTZf+hJ/TCcQkPMPYWEY/AUPPwKVSjBuIwG8zCGf8+bJY9VPQlgoJktjWp9AyXSa
	QGdBGa8FZwYUFiu1tXLibiY7bXKwGdgB3uPu+A+9SIyiLEll424LM41tGoL70kpvTGOgWd+Nlvi
	3CiP51RG5wTW2vSFBu0x2S7pMYjsBCSETdxNJ52iGU9vbCt5DVYbAFXQTmUggovTg0Nqxmx90Z0
	pEU0I3mtg+zTbTgdDPKYAk2vR4zhF9ihdLbsoPS8NUqYnwggsJkXYJAqFwtM7xTEobqSqjyefxI
	GFGSUJQxy1UchUONJc8EUB2a9Ltb6S7R80UfZTYzMODywLTZJKPPE7bBX5mmKJzFToFzn2ezbqH
	MxCd1x92+1ljcHAieUJeCAp3pxhLzQMNZVseVuyPBYVseENeDoa2K1oeTTc5chYV+FWUch9lmfj
	Q3caYeCwmuXF6snfKGtlGZtxF1vV8KDeXPfrqqkB0btpTeaBxERNJVQRg/vb3y1wiUe1vcOSs9C
	Sz5i5TDwWbjEiLGfqfEebaYMadoPvii6grSw83Nydwyt5OPGZwZeT8ZDzFlzO8XkBYPAwHXs77B
	hqhPpXt5BYfI2uZTpWTodJ+1zrVjK/yeaEAM1l3noJWkkbIkAuHbW9+Ggt/tEASRhTeRsBpYKVe
	LdR6dHoIf7naN+PvAG7KVSABtt6nXrTfUHYvoHc8eOFMu2q/4IFbPC7/nBbIzGhUhA++Cg+tf
X-Received: by 2002:a05:600c:e41a:b0:4a2:677:ad8e with SMTP id 5b1f17b1804b1-4bda5f78081mr27033655e9.34.1797596760323;
        Fri, 18 Dec 2026 04:26:00 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:26:00 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 38/51] ceph: don't kick cap flushes of a failed async create
Date: Fri, 18 Dec 2026 13:25:12 +0100
Message-ID: <20261218122526.3429257-39-max.kellermann@ionos.com>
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

When an async create fails, ceph_async_create_cb() passes
req->r_session to wake_async_create_waiters(), which kicks the cap
flushes of the new inode through it.  But the request may have no
session: handle_forward() puts it, and __do_request() may fail the
request before it gets a new one, e.g. because the client is fenced.

The inode was just shut down, which removed its caps, so there is
nothing to kick: pass no session in this case.

Fixes: 4d9513cf6d20 ("ceph: wake waiters after failed async create")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 06a1383ba16b..4365e6ec63c8 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -608,7 +608,8 @@ static void wake_async_create_waiters(struct inode *inode,
 				      &ci->i_ceph_flags))
 			check_cap = true;
 	}
-	ceph_kick_flushing_inode_caps(session, ci);
+	if (session)
+		ceph_kick_flushing_inode_caps(session, ci);
 	spin_unlock(&ci->i_ceph_lock);
 
 	if (check_cap)
@@ -659,7 +660,8 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
 		if (dinode) {
 			mapping_set_error(dinode->i_mapping, result);
 			ceph_inode_shutdown(dinode);
-			wake_async_create_waiters(dinode, req->r_session);
+			/* no caps left to flush */
+			wake_async_create_waiters(dinode, NULL);
 		}
 	}
 
-- 
2.53.0

