Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526835;
	b=4GzaZH3ha/skYVNMBgJAEP4EK/G8Q2K8dvf1tiz7YE64OAPXMYPbUoiFiaqAWPSpPGN3
	 JOTEmN6bYTngBYDBeLY8CLDX2VzDRiDWHRdBn9CmUz5T4Fsoc7VaRQ1uY1Dtpvw3TbkUr
	 81HSJEvncd/G669kLz2JhYlu0Y1yt8qZFIsn9qQT59DbMbqfiyKVfALaHt/RPcRVLk3IN
	 0RB4MtJgTzo5rkuK0ZBw2pBXoIaDXG9CNVQOCxUJJVLgbe1O+GJOoURlPTv9qx9csrMmY
	 E8m4RMdiesitZUlnfTaql+RweI9+5XNU5afklbGicVrkstVlRLCnlcfDf4KWOLC2RBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jq2u73K4dsb2eYy4ZszfLphlsq71yX8gnsleeZtw8aU=;
	b=WgmhFTfgQsh5wExj9iL7poRJjG3JkanYl5F+fYOy3pTiH+pbgIEP9VTTXnA3NEAmEBJV
	 zYHJouEsuIV3g4TS9DAvruVXZ4rkesZV8wsNwzSFtJQAJswYSCuKbnulAICs4nQuRFsOL
	 qfe7UODImjy52jOXBAQA/UgdcgWdAVViHJdTc066AtfZsQ4b+V3KqYrsyfRqHrMU0t9sV
	 olvC8SMq5xTiiuNbgvhC2QVrXjS/UmUenJ+gzOTvX6G36gIUttmBstOjjWwDSUwMLP8qn
	 4Ln3hIcku6PvUKMRI/elWLjIWaw/rwER6BB3a5wmMB6e48r6jvJybzsqPiF4hcBHM2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bhywRp7v;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 807C5606A6B7
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 807C5606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bhywRp7v
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso769287f8f.0
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526833; x=1798131633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jq2u73K4dsb2eYy4ZszfLphlsq71yX8gnsleeZtw8aU=;
        b=bhywRp7vz0WCbUUQ5iC+hyNDRigg6PXbwOauTzEZjcQfX+oGC+5VDU4vdULCUEp8kE
         gN0di40ei2SMrw1TWNm1W5VMsvm1UX1idmnXsE1bFThf5UN5zgVJauxFFGodykyTq9gM
         F5tPNT3hgk4eIsMQ+1Iq5Uo6QVS58+xCLSkX0W9xAHhU9grlm2lZUeaEYANfEjrTWTG/
         TNjNgHE1vIQeVbgNdia6Dngao5xEN4UX45KzZb94X1EeS+OZ5k+D6PRTi5NnF7ltWVn3
         WeXZ4fXrMB6th4/pQ4V3R2nJAGjh+k8RAvOBybUWVUSTrww4tQeiCfwUEbYtVUbnxIdy
         uyzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526833; x=1798131633;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jq2u73K4dsb2eYy4ZszfLphlsq71yX8gnsleeZtw8aU=;
        b=DwOIGQ0/BPgxUCIMU8buw8Ca3ylJxB3e9OJ+F5wNUZZLjJAMZuOtWPTH258oWr+RBG
         6NzL31tEa8JVJyq3v8mP1bibVuby1ySuO2wMOJbJ7ja09hedpv3x5grL73caF+QUGNu9
         O07H28n48yAKGlwjZ4XGGp4FXs5bInP79gk+TlvSCfVGBeOohEb/lIkQ2ZzNlfuWq9Ef
         Zya2mwE56xYxhaIhQL9ibHg2PfJGiRaMBTkJ6EbDrx9CC1iuo9kEat/lE2zVhuY7s//p
         /kGUJgKArFMLfUgu92xOZoJ30dWWQTKeB2YmC7HD4+JrjXrmp+2MVM+eqMH+/bgqz+K5
         gfAg==
X-Forwarded-Encrypted: i=1; AL+hErHjNbsWTrIVNCEI+vgOzf431zkrJa69YGczvdRlLbhOsZuLno39NOi6EwpRPI6QW/OG7r/QEvkvlef8@vger.kernel.org
X-Gm-Message-State: AB4q+uH7e6cKUwaVvv+umRTWvxIMXL4oiHXDo19pa+yISwKW9DuxVeI2
	4NX2AGgy0LYpqU5I9SlQprsxS93xXY2JBHGjbbBSJZG6lOmqlUXiOFCo4dQgTf9JHws=
X-Gm-Gg: AZFdTZfD2JyL4IeqDOE3yGZ9Ipgy/ZAyBNTgpb8PLm85Mhv3yj1mqJAoqR6X/5fzuDk
	KObdspJ2w2BaBgqjgcA0g7Gx2eRjAF7SFq5XihztzEyHAezcJHC5acTDmhxvzSTfTTgneUgf4YR
	xiZuB9nrVZoLDagUrqJrO46gfJE8YCeh5aiTD9wE69vUkzYTsRPTjzNm2oRp6eHzYKDsX+gZhhD
	/27+CnU1kJFuWaVmjMblKyIc2t4NaiyAAssMUrFLy0juvY8f4xBBnznorcUilKMx5k7afVDOUzZ
	/cIZAF7wFKuSq2DJpIZU3l3eNuMfCgOmIvI/ecbz1TD3UHxhj+JBT9UjY+PHVvZHppQ4mtEfps+
	C1bpmpx3fkfYrx6VPslgyNW9zjeJJwoZBTC3duTf8V3JQtYD8xKZj6iTzl8sHNfOQ+OBgjUalGe
	qgdCTf+2UGPSk+oZ3ixTTyg8/PjRCs1YOdEV4tw/jKrLZOyn/e/GNmK7PhfckyEBUWVsfSW8Icp
	R/aFlop7u80++akgfF9+LaE61nDei8ZMOlVd/hwaItDhMQqY4WCGS8oCC2C54Kajgqr49t2BV1u
	8IVtknmDCLlqOjU3wk9JuA8slZInZ0hgRvEWKRWJqMlZ6jOodYSPpJxXif7XgTdAG6g/yCSdl0N
	24aa1Rqvbto1a0jZASE2K+fzXnspDXpH6nFhQiI7uSsB2kX74SGM/uDm0gmfCYbCQTLEV9SjY
X-Received: by 2002:a05:6000:4a05:b0:4ec:a2b6:3615 with SMTP id ffacd0b85a97d-4eca2b636c3mr3236309f8f.54.1797526832855;
        Thu, 17 Dec 2026 09:00:32 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:32 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 36/43] ceph: don't free snapid maps that are still in use
Date: Thu, 17 Dec 2026 17:59:48 +0100
Message-ID: <20261217165956.2732454-37-max.kellermann@ionos.com>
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

