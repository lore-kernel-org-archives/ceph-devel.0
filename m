Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596767;
	b=O5OyMOikPycYWZZJT/z0DhYiaMQzZodF2Ww8bvW5bq6d+DWpgIK7DayYMqGND+FG9LCl
	 BBXwED44IF3mD14+gDRvGAHutKg3lf4wGnVZX7cQwIJz5soQqQ7cBCQKwtTUyTkm+FCc8
	 E47pGg06E+2pT580xduYX9K9noa3yabybDXHmaUx6jyAd7KU+QRAo2MhQPG+HZnmSMd38
	 LIAuLISh9Rv2vYbsYuadMmON3aFHeAqSk0a6vKykprrTJrg0efa5+d5caOKRN/YNFFi9p
	 SFpS5M2nduLd/IrFGCdvf1tz3B+kcoyX20roy205XQOMsmheeJWBff+Hxw5wdpKLNrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jq2u73K4dsb2eYy4ZszfLphlsq71yX8gnsleeZtw8aU=;
	b=MP8YftkHKG3nljiIIo0ZrfsPqSJOezNj7JmZkmvHdUgDk80QD06FtMjt2NV6ygbvD0lR
	 O7U43yJwWalavrY0IF5SEp86AkfF7nG7DwEkABf4eSCf5S4CsAtJxd/+3OvPeLfwPstrS
	 yl0Liyptc5FIiTML8CtlxcmmcMcxZnRcYPAObeY9NuZDZx0kdf/Te6ckhYswKObDeLtJM
	 +xeEsJvJD4VZGP/d7nUZxADjR4emRuiRtsWOjDgBF7L6+ifglRU9ipehAG24FxismAQP2
	 OooDUXMs58IRkVXmnxi/TTEYkQd4H/zKLkS2tgb9SzFJxv9wiQFe7E5fRMoIqQ9kpoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=X9gRiEHm;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5606606AF71
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5606606AF71
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=X9gRiEHm
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc28257948so14272805e9.3
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:26:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596764; x=1798201564; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jq2u73K4dsb2eYy4ZszfLphlsq71yX8gnsleeZtw8aU=;
        b=X9gRiEHmTbk/BnwPahFHGSCpYoPdYyFil7upNE3XN6FDB4Zhmm/Hk5XL/vtRF4eXLD
         iF6LPdxJQL8bjHGel8FO/dnpiLyGTU2rH9EDZFLhi8avz0SH4QMbQcy6w6MlCK1hIwR8
         v8oU+iWnUgL39IIVqo8U9LqmTqDNa0DjIY8IhMaLq1CdliK+FP7bDvJeBRwq6T1b7GDx
         9KBJrG+n2dcVdbTq28Gt/UJFbdC+WHROmwERZOr8XyfFKoRVffAOy0ZjuI40M1zAP7aC
         8KyVZgVA8ROLE196PiSiuq9NBnTh0aQHLTu1UIH2KfppYJkpgM4sMQk+h+0J2/zWyaq5
         VkFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596764; x=1798201564;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jq2u73K4dsb2eYy4ZszfLphlsq71yX8gnsleeZtw8aU=;
        b=XGbfYYF0RlvdA8/rs8xoXofuhWT4KlhOUpbvSSNEBQCfDid05doAZ1oroP9VF0f10L
         FlVZp0BW7QVW+m3rXggdYlRfYmv3RE3+OWEiK2PmhRQIHYrDggSN9w/TeTkU/kfL8Uuw
         kOGU1tYfOu9aR5dU+ixOWJcf+QETD/9OD8SSGLtVaKR1u3uTNPzQCPmq6OjRBG2nHhT3
         UyW1pxEltTImueRTfHQBMOu1LbDr951nzvL9yGbaQdrckc8uMP7+uwFCxMMG91K6e8Yb
         iVIBXwMZq0POiWNtQLlxFZVIF2vzkZJhwa7lo16lPJCeQOlS/29oVD7SBqVhooI6pIza
         mA0g==
X-Forwarded-Encrypted: i=1; AL+hErH4p6Niw/dWjlmXkJAAgmdF9M6W9CHE6ZKZS+GiZUxSvoNgKXY8wSnKxeaL/lZ1QL+6dPCwPfvkjSpK@vger.kernel.org
X-Gm-Message-State: AB4q+uHbNJbiLknjQCNWyhDRB/48h54x4lAfXI9Q41V0uOkdYTqiflNK
	hDLd51YIoThvhFAr36dvatb4AKiCr7ayEewT/srzgPnpgSizTDHLdEaOBwDZVxIirLU=
X-Gm-Gg: AZFdTZdN7Y9HZ3R487+vrtV39cjh3AUPNxnQgTlQBrvgGq0Cb9BXIXc/6Aupl1oLuja
	8BzdLqlA6hNot11WacNmQnMz95uXtEjphdD3CZYtQpAQvWtC0xa9FxMNX2qCFrjVa8MqR4q2dX/
	VltnQ/ujxsQ4z/mjxRyAZlTx7cS4uRlt82Cr+Qqg12cE3difY3M93HJUTbF9Yqg30pcxsR3mDFH
	gkPpu/JfdQJwkJYh/jg+w0WPBI977tu8HWKkSF4PzJyrIky+yn4obY+OM5+R8ny1X1ig/VOvhxv
	ZJC5gL9bBvleijZJ0RJssxVvLDUzVwpFs48kH1/Wfh0zWzYZF7HpG4Ti9K7DSBiyVPncJLfGsbJ
	ZFaIIpNdeRAQRji2KBuv9rTpBcvNXoAS/q7RJ6QjSgUjH7s6Poi3RKGPWCbhMsZAg38TPnWGuOH
	0w+SkRIGhgGH4ouW0ThdLZlMs/uSxovDzPMR+NguH9E61zV5+cL7V0EE2adwebMeb1+a/gqBuW8
	MQhsz9nqmIsK6JMO+5JIrfhAkmXhCU6uF045nTm3dtXbg2EtXwnpXHDQk1YcnJVDYlu8xipCseQ
	NJT6xOCltcr03kmMIjZHIbeekOMGDjyo1n/s9tMc5R8rjMdOqVtEzMFcsFexwX+tOFPfkB+T6RD
	WhlvzkDkfa1bu4/E0FFITj+KCooax46jU30fUPyhlqxIkXFHsx+O/q9uZzuCHUiwLsrPbktZ4
X-Received: by 2002:a05:600c:a00f:b0:4bc:3399:c9a6 with SMTP id 5b1f17b1804b1-4bda5f4f632mr37499195e9.16.1797596764437;
        Fri, 18 Dec 2026 04:26:04 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.26.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:26:04 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 44/51] ceph: don't free snapid maps that are still in use
Date: Fri, 18 Dec 2026 13:25:18 +0100
Message-ID: <20261218122526.3429257-45-max.kellermann@ionos.com>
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

Since commit a68e564adcaa ("ceph: blocklist the kclient when receiving
corrupted snap trace"), a corrupt snap trace makes the client call
ceph_mdsc_close_sessions() while it is still mounted.  That calls
ceph_cleanup_snapid_map(), which frees every snapid map, including the
ones that inodes of snapshots still point to.  Evicting such an inode
later puts the freed map:

 WARNING: fs/ceph/snap.c:... at ceph_cleanup_snapid_map+0x40e/0x660 [ceph]
 ceph: [...]: snapid map 2 -> 40 still in use
 BUG: KASAN: slab-use-after-free in atomic_dec_and_lock+0x1b/0xa0
  ceph_put_snapid_map+0x36/0x2d0 [ceph]
  ceph_evict_inode+0x59c/0x9a0 [ceph]

Remove all maps from the tree, but free only those whose reference
count has reached zero.  Leave referenced maps and their anonymous
bdev IDs to the final ceph_put_snapid_map(), which already frees a map
that is no longer in the tree, and now releases its bdev ID, too.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 101d02ae77b2..f11f7443d25a 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1314,6 +1314,7 @@ void ceph_put_snapid_map(struct ceph_mds_client* mdsc,
 			/* already cleaned up by
 			 * ceph_cleanup_snapid_map() */
 			spin_unlock(&mdsc->snapid_map_lock);
+			free_anon_bdev(sm->dev);
 			kfree(sm);
 		}
 	}
@@ -1351,7 +1352,6 @@ void ceph_trim_snapid_map(struct ceph_mds_client *mdsc)
 
 void ceph_cleanup_snapid_map(struct ceph_mds_client *mdsc)
 {
-	struct ceph_client *cl = mdsc->fsc->client;
 	struct ceph_snapid_map *sm;
 	struct rb_node *p;
 	LIST_HEAD(to_free);
@@ -1361,7 +1361,9 @@ void ceph_cleanup_snapid_map(struct ceph_mds_client *mdsc)
 		sm = rb_entry(p, struct ceph_snapid_map, node);
 		rb_erase(p, &mdsc->snapid_map_tree);
 		RB_CLEAR_NODE(p);
-		list_move(&sm->lru, &to_free);
+		/* the last ceph_put_snapid_map() frees it */
+		if (!atomic_read(&sm->ref))
+			list_move(&sm->lru, &to_free);
 	}
 	spin_unlock(&mdsc->snapid_map_lock);
 
@@ -1369,10 +1371,6 @@ void ceph_cleanup_snapid_map(struct ceph_mds_client *mdsc)
 		sm = list_first_entry(&to_free, struct ceph_snapid_map, lru);
 		list_del(&sm->lru);
 		free_anon_bdev(sm->dev);
-		if (WARN_ON_ONCE(atomic_read(&sm->ref))) {
-			pr_err_client(cl, "snapid map %llx -> %x still in use\n",
-				      sm->snap, sm->dev);
-		}
 		kfree(sm);
 	}
 }
-- 
2.53.0

