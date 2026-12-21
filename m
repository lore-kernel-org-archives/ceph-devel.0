Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839588;
	b=1KMtfISMXxSzmHFGz3GfQKSFX1Ls6Y5im6Q8Tm3TRuyabTPbVpEtMqLoNgAWS/N2+y0o
	 RxJmhbXRJRdA1OIM8ul9qJrIu/n61wzuXohGJ46G0r/zFdXYvaDuwLAPbZxcWA/bcsUuY
	 OLSw5ZQaZwE4s6bIwoYsShTxNquS6HCjl1Ji5XuXmweKJy/cXD1fGt+2duL1lfUV+38sT
	 0Pht/fZLMEQBdp53tJUhO5v0vHN3x0sTit+Q8bOc4kIR6W2hiodqhMtpd+7yETICTHLzL
	 H+tyTf6hGkE1i+U7a6DyLU/fz8uP2qROveIsZQVJidRQyeGdrCjFzit2cZUwu4CpyYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OXEZQZ7E/KJ825eeXJZhLSd6ivKXo7Uzrw5cEaepLJM=;
	b=CNJR6fzkcylLvSDVPUrPFrwNXUjBvL/0p23xdYWJDdJM4snj6mvZ+jvcisX17f77s0o6
	 vpy9WpsDeZ3+175ceuIvP4XCo/WUB9auZPsuin5hnLeA5OYCJGl3nroQcoVh+2Pm2u0GW
	 wi81e5vWue6t3kervfsD44dJpZNf0tPziFS8pGdkXtH29gGkChBEiTVccB+I9UZHWVX5y
	 gFXHxbQpI6ppobbu7rK5eB3KNS9TRaox70fdLmEAGKrM1SAHsQr4dmrn25Lut/j8JvKjX
	 NYLVG3UGeLinEKzV7yamxU9TIO8oUy1ytFkrhgW0eA3PmevdLlhO4MO4p76ovOwwzhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=c1VAk0zh;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B3B606AA5B
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9B3B606AA5B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=c1VAk0zh
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso9993855e9.3
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:53:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839586; x=1798444386; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OXEZQZ7E/KJ825eeXJZhLSd6ivKXo7Uzrw5cEaepLJM=;
        b=c1VAk0zh0LaGNDZSq2TBB5xHfRv58AdgccJUXzeQnYGVPeDrnGM0TaUUOAyCPrxKLa
         zU6/3bshFa3mQELYYMh9osehEvRo669UhhtrEduJQs7A3NmcCGg7FmotSOY1RpE0ODzS
         43YBluNCC0Ozdnx7O2lZmHqFaum1yvtUz/BGT3uwsjtE+CSzCHnD0duEu+hNZXghAbED
         bXGakWcGq3cRlNODiVhjktqdd3raQjAJGRJYDz4sZUK7HoZtxK1Gu1/550R3WnGexT0b
         WhRoTrWl2j2kQXFlcoTZkdfEIzZ4O1IulwuXRtfcsz2Pm4Lb3yRDwgmoSRB7GOKxcbZE
         Y8OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839586; x=1798444386;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OXEZQZ7E/KJ825eeXJZhLSd6ivKXo7Uzrw5cEaepLJM=;
        b=l1yMcktuVD3pCdCIFbH2RJ8ux/NWjIyLta0Pb06ww96D+D4eL40OU2D/PYhwsSvghP
         93dfB4CrDx+OK50m/WTE1F/JpB0M9hEGKh11U3wwnzy/Tf7ovP1D0qh+Xfce5g+drILM
         D8U0aNAppMyXOGWdvWVV0j6GohAN4LgfW6CySq5wbRZzejgRW0P2kxMCAeHqiHEPq1/f
         jG92t1URIn/NxnK9I5AHaHxB8ikt/Z1w+ZG4S82mBcPhWNk3OYhGO6bbqEizh7ihIpsb
         Rp7czz19qJaKGNm5phqOWTLkdINkAAenMRrgR8Uz/PCr3objQagmMSxc1DQ9fclORKrb
         SPUg==
X-Forwarded-Encrypted: i=1; AL+hErGuJwY1Mn//8jB3uZNPzJd4rpUBiSFe6ciPg0DG9xCfiFMGqAJE4t59hN35WCBb5ZJM6X2o9ZNmBryB@vger.kernel.org
X-Gm-Message-State: AB4q+uEe8gI0tuTF1C7oscAGi1Ib8XYL5iKq40yr1D6t0u8iVpfIbipW
	Ushq1tJTaQWMcfRut8RO2QiMy8KHIjLOOn+Os8sNevZD7nx8O/OYIuXMtBDHiNFK2/ADcxvyyy9
	QAu4Z+IY=
X-Gm-Gg: AZFdTZckgxRIFjePAgk/KzoMw7sHBja4oFy2gVE7RXvplOiTrHqY7UoN/QFboQv4jTE
	mu1mbvWh9ZgaIR3ou0E1fhJ1zWxJGQPPH2A+5JOUFNDqirSkhk7kyLzEQc70/MBbUr6jdF3KO4X
	I2aq49eO8tQy3JB4z+OrJyngR2KKEx/Nd82oP/jXqKt8Q6czBYsORDUDZAbBgeDucccu1U5Zm7L
	PwyJBct2jrN5M+1GVOyCNTqAchIDjOITdTDEeMs8ahHu59D9LWSXuF+mUuuFFm4+m5vJxRQpSX4
	cTPJAKL3rdEkb/GhOrEqybY+W1id2UHkquY9mKvQn+JP4ynxcU5aG5OHV0lPfTqRyY5IqRqIU6d
	DxHBIS4/6pShzeVKtJhdrIEliU6hnC6x4O+QRL2g7xIy/Z9cCNL2PylXw7BUJf3rs/5Suyp5uCi
	NNF+2w924h+VWIvmyI8+1Bbm7c/OzOjdIOnk9JJ/XIYsDrLp8JSdgYvfUTeDhdHpG65VJqpw4PW
	tfFpIuVmhOvb90ax0Bt1sxxzG77DtpzFPGn+bBvAxNvUckJ5ku1luraknYLutwSy7lKq/PnZfYZ
	cBJEgpe12JZg0tLlGj7vXrTztHIc6UxU//8OWs02CBAbkMU7mzduOiZUpcx9D1ObKxKmgRXI7Kn
	wMZlCikxjVC8xpyaN8r+2vzoz+fGd9EBBLw26eTpv8VLEwi7PQA==
X-Received: by 2002:a05:600c:c16a:b0:4bd:b6f7:7adb with SMTP id 5b1f17b1804b1-4bdb6f77d0bmr77908365e9.26.1797839586114;
        Sun, 20 Dec 2026 23:53:06 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:05 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 57/64] ceph: don't free snapid maps that are still in use
Date: Mon, 21 Dec 2026 08:52:02 +0100
Message-ID: <20261221075220.308494-58-max.kellermann@ionos.com>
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
index 36dd47ab6feb..138455a5e7be 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1316,6 +1316,7 @@ void ceph_put_snapid_map(struct ceph_mds_client* mdsc,
 			/* already cleaned up by
 			 * ceph_cleanup_snapid_map() */
 			spin_unlock(&mdsc->snapid_map_lock);
+			free_anon_bdev(sm->dev);
 			kfree(sm);
 		}
 	}
@@ -1353,7 +1354,6 @@ void ceph_trim_snapid_map(struct ceph_mds_client *mdsc)
 
 void ceph_cleanup_snapid_map(struct ceph_mds_client *mdsc)
 {
-	struct ceph_client *cl = mdsc->fsc->client;
 	struct ceph_snapid_map *sm;
 	struct rb_node *p;
 	LIST_HEAD(to_free);
@@ -1363,7 +1363,9 @@ void ceph_cleanup_snapid_map(struct ceph_mds_client *mdsc)
 		sm = rb_entry(p, struct ceph_snapid_map, node);
 		rb_erase(p, &mdsc->snapid_map_tree);
 		RB_CLEAR_NODE(p);
-		list_move(&sm->lru, &to_free);
+		/* the last ceph_put_snapid_map() frees it */
+		if (!atomic_read(&sm->ref))
+			list_move(&sm->lru, &to_free);
 	}
 	spin_unlock(&mdsc->snapid_map_lock);
 
@@ -1371,10 +1373,6 @@ void ceph_cleanup_snapid_map(struct ceph_mds_client *mdsc)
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

