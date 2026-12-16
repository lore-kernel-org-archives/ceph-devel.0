Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441163;
	b=MdwYs/RWCUnV/AW95FKU+jOvOZfTVXJj9hco/z1ZHO+PHNA+eabNtqQc4xalmUolgLu8
	 n9ZdQb6Kg1cRtxSDxMTvmRmDtBWMSDxqalDsAZGkz5bSbtNqqf606fS5qTvpGFMi23wYb
	 +4HxPgkP6T/K4137SsPMniW4hn+CLLRk2VznM6X7SOZJ6H02SXv/gaR0Bg8ie18bK0UcY
	 SFJKysbSgjvWp5NDzlOyNxMNa6BDfHCk9B0t9hz7UTn/w0l9i8WoXje0X/rT6uqjOO48E
	 KO9B1yj3YgLinN0670iO4yEqh4i7B7kYaGZrjYfn46Fcbn8kzlR1vWblFGdrzj99jTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Rj7soFwY2k2T8Vn/MlSmVHNo+b0rCDecXZ+c9LEMS2E=;
	b=g+AI7hnxSEJDX5eAVTZgJnnVhLynP3dboalvxreuCDpSE8Aurv8N7YMAqLBL5QCGz3gv
	 CIj3LrvF3fM33SofRxdajDQKTHYwZldPUNXIgVCwq9BzhZWWbE1QS3dbr48vQFLTtbht7
	 Geh1YJZoHhe7dAifXOXs0buwbY4TTdECA+Y8TnkpDxOb5dvwMOi/r4xyyTBnrPp2iMiVH
	 EWZasd5xwkzKW7JP/0uqvq6ioOp+aqKNq8Q5V7I3muaHLl79oFehBRxX/pRy4xu1ZRroU
	 yPfqRYMtQ60loEsx4mJvRr8S5DAm+LvKVtt9r8b+kqAWjbSSuBWvKwEVrqFAyu9DrjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=XJWptCzb;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4811E60A381C
	for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 17:12:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4811E60A381C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=XJWptCzb
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso14167945e9.1
        for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 09:12:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441162; x=1798045962; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rj7soFwY2k2T8Vn/MlSmVHNo+b0rCDecXZ+c9LEMS2E=;
        b=XJWptCzb09k+wpEhK5GCU6s7F+nfZa0uX1mNGBA7nr0ZTSDjPRauJjsLrTyeuOPb4J
         /CtY/IVIrLNU+MWKlfaHsao91jxHKQH1Mv/1mwttrfc0klUmouFV5RRKDWOcRpMEysrY
         u44xbYuUcCAensqHbXPb8oXl5C94jIra7CZyFZAYKI4UUGC26VMGJwUd2jZpDoc5jkrV
         JqRJ+GerFHPm2oSR+1VlrOvlKSWP0I3oG7hgjUYMzS61r/Do8WIPtB/z9Zft7ZkJsD8R
         2kvJQQ4Cx3wgzA4ivqwBQ8X+M1zdPt5GzoZ6SFIisb/1PhQ/8LMUpgcnCwssD7hdhF+l
         JX+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441162; x=1798045962;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rj7soFwY2k2T8Vn/MlSmVHNo+b0rCDecXZ+c9LEMS2E=;
        b=xGCnTw82UtATnpOHFDqATYlUKimQvAeJCzQEJU+DQ8cDXgqj34dTXkn1K/yOnmZ19h
         t2I6nWSJbZ3sFtC2Z/rsdlXLrE9u6FHkeoVb7zgglM7wVzx4EsyUaOWwB5Km84VyDrE9
         tOMqvMNV/BWCcg03J0AU8jQdOPHHziTmuzT6ZJoTnRfH288WrYWI24SULywjZzBegwK4
         tIP6BJ4qTIAAT6Ar5U+41Pi/kULwUXUQFnqr3IB85cBsgYdlHSDzNHvbhS80a9lKXtbl
         xlxH/bDLQjTRb3a5Fl3ZlIf6+oTtgchnQ3BmZXq9eeolSsTGqqfQ3o9tMwYLkVp9aU4J
         W8Fg==
X-Forwarded-Encrypted: i=1; AL+hErFsZ7g9ATA82qffkbJvmTsnYToQ+pIdpSnADocEysnyPgfBCJurlLCGf4qPpdz7hzz6+8M7OyOXddDi@vger.kernel.org
X-Gm-Message-State: AB4q+uEyzT1Esdalvu44kIwB8aYQoj0CTDjIo5K6/oaB8nZvWHpp+Y25
	eVDUfewHWE5kFFjFjCvPzPhKG8Z/cbPH/frh3SyPUayeXlQ/FZNw6181gdCPgioiQoM=
X-Gm-Gg: AZFdTZcylcXFCKYZFlEqpXxCk4tXi0D2+xwsGh3yvKukmQzybWz/us/db+kvrye4JG8
	1pD/+jK7uhmSl8sLDij+QDUlwhF+J/1/iF9T0lquZ67rtIt3B29bYIor9fF2yvuMV28eJVlxrkX
	/L8akMnxSmXc6euPrdb6/rDCqM0arid72MlKmtVypY/3fmWBY+oYU2Lr2Zc4B0ROgJnKoggzcQH
	CVjTbOqOHwLdmfR0N2n46gf3jHuMJ99LsZ/vj+w/J6h2IhECCD1+kqNgqVFj9Lxh5ORvc2uJOB0
	X8TBUjHUzuvrcVEpd+ohZqjJK3NWDE1WEWHU7zNyNdCpP2sCOv2E5OEELo+Tw6GRFyIGXNs55hQ
	Fn+GIKGzVwuBKWFXmGMny1+dhpeqDeqbd3WGiWioIOwA2SOxO5KI69A/nDRqO/lyLYFzIjoC4TC
	Szbw489wJbXxU6DPJqXWHT82uCkXodrXxjiI64S+XLhwtNL0Idh8K0qQMJRi8DclAFSv6Jc2F5j
	8TNJ1iQ6iZMNaTPJ/fxcADHW+Fd9Xjngneqgc5luJxCRMDpxu68IDrnygLgmalK1l3M1N6nFJ+y
	x1EGBPu67nTmg0XlrgBONpCt5T1b38wYHD7fuTHOHAQy7BoC+I9Kc3WaU3eBXHG4BtURGFwTt3t
	ZS5dsXJIHNL9PbAbSPlbma9MEPL0CWdS/MOV3Ja3tqC0xrCoBXA==
X-Received: by 2002:a05:600d:8:b0:4bd:812a:58a with SMTP id 5b1f17b1804b1-4bd92ffe3ffmr52012175e9.3.1797441161553;
        Wed, 16 Dec 2026 09:12:41 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:41 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 09/16] ceph: don't free snapid maps that are still in use
Date: Wed, 16 Dec 2026 18:12:17 +0100
Message-ID: <20261216171224.1546604-10-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216171224.1546604-1-max.kellermann@ionos.com>
References: <20261216171224.1546604-1-max.kellermann@ionos.com>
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
index e42ae922f4c2..d87b3539c342 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1308,6 +1308,7 @@ void ceph_put_snapid_map(struct ceph_mds_client* mdsc,
 			/* already cleaned up by
 			 * ceph_cleanup_snapid_map() */
 			spin_unlock(&mdsc->snapid_map_lock);
+			free_anon_bdev(sm->dev);
 			kfree(sm);
 		}
 	}
@@ -1345,7 +1346,6 @@ void ceph_trim_snapid_map(struct ceph_mds_client *mdsc)
 
 void ceph_cleanup_snapid_map(struct ceph_mds_client *mdsc)
 {
-	struct ceph_client *cl = mdsc->fsc->client;
 	struct ceph_snapid_map *sm;
 	struct rb_node *p;
 	LIST_HEAD(to_free);
@@ -1355,7 +1355,9 @@ void ceph_cleanup_snapid_map(struct ceph_mds_client *mdsc)
 		sm = rb_entry(p, struct ceph_snapid_map, node);
 		rb_erase(p, &mdsc->snapid_map_tree);
 		RB_CLEAR_NODE(p);
-		list_move(&sm->lru, &to_free);
+		/* the last ceph_put_snapid_map() frees it */
+		if (!atomic_read(&sm->ref))
+			list_move(&sm->lru, &to_free);
 	}
 	spin_unlock(&mdsc->snapid_map_lock);
 
@@ -1363,10 +1365,6 @@ void ceph_cleanup_snapid_map(struct ceph_mds_client *mdsc)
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

