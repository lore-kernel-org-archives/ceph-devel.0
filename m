Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839588;
	b=0IY23GMydl7YpNdasnJsGsPFtgvGku6OjUl/rZ5uTSOTp3zzgkxCPVc+YAak7J5+lOa8
	 GSiWFW2uYgSYfvPTFG2qwZjrVCeTIOd43i0pSKN0tKEia0HiGMmZF/NqrAmW2jcmHnrrd
	 TgB2PjSY9wXaBUEQl/3w72NdSg5Pguw8FfA1i0Vr+0TXBtFh6CVthHJx6oFqkTo1oD4a5
	 AUJtYwNdHh00rtLfSCnvxAF5U8sNaoAvE+3TRi4lAmsoC+uiiTMNksuIfK6Z0ozyGDqjy
	 mrgDvCDNvs3bFs84dyupQsss3ULVgX71ExJj3kZIQOg0/85qpjFZF0riLT/tJ1SKZxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G6c9P5XqBi4m6P2eifCAcPvMgWhc7JUxaPIe+vBx3gM=;
	b=PhScwKZtCvdE+uXJC585wGw9rphFj6EQysQZHebC/KgvSPoOhxJfDTq4FDTIqWoU8tVH
	 kB8YVbaB7JTqEWPAGx38cN+b7sIQCpUI5zBtMRlyc45qr86TFLpOf/R1kMwoNzScviEfO
	 KzVFW2/lkJOkE7vTqUOK34/NmQ8zAH1EKbZLEvAIUgeY7EUQ6y/XOt3ge7mYVXopYCmU5
	 v09CQMLag2p7T6t08e5budhJWPDhsjaVU8cWl2QcQYy1Fy0/jM8yB612Td47rIwEB96hQ
	 eJQ/lztf8jjsLC+375F1t/gpAZYYL4wWzb6+DEHRiNw/gBWCM21hg5wYxhicbUcIGiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=TyVzHiUl;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC6A60752FC
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AC6A60752FC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=TyVzHiUl
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso62021f8f.2
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:53:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839587; x=1798444387; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G6c9P5XqBi4m6P2eifCAcPvMgWhc7JUxaPIe+vBx3gM=;
        b=TyVzHiUl//T3BjE72sWh/bkb8HoVpwU1M6ItJjnCKZp+sSNowzzvM1WxJ4PwDEGgA+
         kn53TucDPNxJdF2mlBQOsB6lpxGJZs6+2VuAx3j9IwVUR9scfr3/s1TwNnArk9okRjNn
         XKPV6dF6R+Qqf0xLwEE1ocBIQ8ETOxaxapH9HAUQYYm7DwvMlmkn0F0upd47F78QieCH
         /QYxQrOSxg/YEcfxPFs6AvkAD8gBkAmW9md4WT6z0Pir85SgUooyivqE1c2D08YGQyg1
         PcZShUl0P+tlXm1+y1p5w7b4V2XJHFICv2w29Rg/BkfS2km47nKCDL1sjDTPqdeU3kdD
         hNbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839587; x=1798444387;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G6c9P5XqBi4m6P2eifCAcPvMgWhc7JUxaPIe+vBx3gM=;
        b=I+Pi2LgFeEm6RRwkanjlxrUNHPwtdH2vKhcVik+T3pIioFJIFnyhU6QwCgmfp/jWsB
         ZWtCIAZM1YkuQCDgKMa1QT6Z/2Q+dSukuHIllia/LmqrBXVYrwoMIV9s96lG4TcMiAqg
         ePdDb3a/L15hY8XXJ6YJDPdh7E/o2habuk87bRt1IJY/TsBGgCWSn6Y82UCrcD9/+Dn0
         jGQrg4cibalEjnk239N29f2paBmty1e2lNU4J3fapXDqBnAIP9mejZBeVguSv3SwT5ca
         UJG8TfCGilDK+GO5/vznwBsWNW7YGkyqOplFpNz2TILH3mxJWwqwek8jdqHE/QfXqQou
         +2tQ==
X-Forwarded-Encrypted: i=1; AL+hErGyk9VUERHtVGfL1gPhkwIs7d7slCGDdzXLCWc7JFm3SWcIRmj2+iEu6xdYAkz7/SLQ+MN8qkZLczIf@vger.kernel.org
X-Gm-Message-State: AB4q+uHT8qV2HvhhnNA5cMQviI/HskzZhyqKW2xwlg4F7QgmgGfhmwjn
	BA5RkI0hDFfL+bAmX/O9nBaQUDBUrWDpZyazqOrI9n5gM1ETqoWYRjUyNFFzLmAilX0va/1QkWZ
	b+UF1o3E=
X-Gm-Gg: AZFdTZcsyKdjJ5pzAWyefFqZuvHdlLbxBGdZA2SqebnIthuMB7yaisUP1guRl8pg+pB
	uDZRRmksZ9fQNvM6qd1CnRJCYnMm6S7Y7tBRY6nQ7XwI7A6SfmJNOxTaU5WJwhUmSdXmcn5BpAd
	G5JjYRF5Vq/61UEFINnsp5Ni4z1LNAV+TOg9PIqgVPDAh9mGEUlKFyz9XKcvze1PGFhrAbdGNUC
	uInW7quYnRVyAZF1V8mz5fno4+NcvQlonxr19xxx07+UtwpOwNvZfgtLFR3WijpuEFv2e3E/ETG
	IspuU/RUbE9G4hamehpR4igSkkTQEpj9H0R8SBkCowecuWwndlrE/3NZeg5TsgP7kfC+/11duhN
	L6od1ywhlPPceG8jH9FR9JZLCPRkt4sMu37SJSiJitQT7peJejW75LtMehAmilsK9KexE/i62L1
	ATaQqx7gTNbk3zPhriTLluluyutmIdGq6gItR75Tglk3L9jhjMBEpsPqi+nDSUwKltmF1tlcqnG
	GUUf/6/hf0AtKVEScbkoFLzVOU/IvWyw2pa1zWbVxbjeIh7A6eVp3gcBP21dl7QUVW7pYT0Emro
	rQ9e2GW8Pyj3zwjUd6gJWMnLxkDF7BrO6CUfjuFYEwZmfkdDuh7ei3Q/j+n8XcyDe10kgdkaqhc
	QhptNeY4sQKxBuBNO8qo2ytTSujd29Og7Gn72LC5l4ZWHXNWyjw==
X-Received: by 2002:a5d:6a49:0:b0:4eb:4466:be3f with SMTP id ffacd0b85a97d-4eee294eea5mr7571019f8f.48.1797839586795;
        Sun, 20 Dec 2026 23:53:06 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:06 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 58/64] ceph: move the snap client fencing into a helper
Date: Mon, 21 Dec 2026 08:52:03 +0100
Message-ID: <20261221075220.308494-59-max.kellermann@ionos.com>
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

ceph_handle_snap() needs to fence the client on corrupt split lists
the same way ceph_update_snap_trace() does on a corrupt snap trace.
Move the code into fence_client().  No functional change, except for
the function name in the warning.

Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 56 +++++++++++++++++++++++++++-----------------------
 1 file changed, 30 insertions(+), 26 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 138455a5e7be..cfe501010ebf 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -784,6 +784,35 @@ static void queue_realm_cap_snaps(struct ceph_mds_client *mdsc,
 	doutc(cl, "%p %llx done\n", realm, realm->ino);
 }
 
+/*
+ * When receiving a corrupted snap trace we don't know what
+ * exactly has happened in MDS side. And we shouldn't continue
+ * writing to OSD, which may corrupt the snapshot contents.
+ *
+ * Just try to blocklist this kclient and then this kclient
+ * must be remounted to continue after the corrupted metadata
+ * fixed in the MDS side.
+ */
+static void fence_client(struct ceph_mds_client *mdsc, int err)
+{
+	struct ceph_client *client = mdsc->fsc->client;
+	int ret;
+
+	WRITE_ONCE(mdsc->fsc->mount_state, CEPH_MOUNT_FENCE_IO);
+	/* see done_closing_sessions() */
+	wake_up_all(&mdsc->session_close_wq);
+	ret = ceph_monc_blocklist_add(&client->monc, &client->msgr.inst.addr);
+	if (ret)
+		pr_err_client(client, "failed to blocklist %s: %d\n",
+			      ceph_pr_addr(&client->msgr.inst.addr), ret);
+
+	pr_warn_ratelimited_client(client, "%s %s%sdo remount to continue%s",
+				   __func__,
+				   ret ? "" : ceph_pr_addr(&client->msgr.inst.addr),
+				   ret ? "" : " was blocklisted, ",
+				   err == -EIO ? " after corrupted snaptrace is fixed" : "");
+}
+
 /*
  * Parse and apply a snapblob "snap trace" from the MDS.  This specifies
  * the snap realm parameters from a given realm and all of its ancestors,
@@ -802,11 +831,9 @@ int ceph_update_snap_trace(struct ceph_mds_client *mdsc,
 	struct ceph_snap_realm *realm;
 	struct ceph_snap_realm *first_realm = NULL;
 	struct ceph_snap_realm *realm_to_rebuild = NULL;
-	struct ceph_client *client = mdsc->fsc->client;
 	size_t snaps_len;
 	int rebuild_snapcs;
 	int err = -ENOMEM;
-	int ret;
 	LIST_HEAD(dirty_realms);
 
 	lockdep_assert_held_write(&mdsc->snap_rwsem);
@@ -925,30 +952,7 @@ int ceph_update_snap_trace(struct ceph_mds_client *mdsc,
 	if (first_realm)
 		ceph_put_snap_realm(mdsc, first_realm);
 	pr_err_client(cl, "error %d\n", err);
-
-	/*
-	 * When receiving a corrupted snap trace we don't know what
-	 * exactly has happened in MDS side. And we shouldn't continue
-	 * writing to OSD, which may corrupt the snapshot contents.
-	 *
-	 * Just try to blocklist this kclient and then this kclient
-	 * must be remounted to continue after the corrupted metadata
-	 * fixed in the MDS side.
-	 */
-	WRITE_ONCE(mdsc->fsc->mount_state, CEPH_MOUNT_FENCE_IO);
-	/* see done_closing_sessions() */
-	wake_up_all(&mdsc->session_close_wq);
-	ret = ceph_monc_blocklist_add(&client->monc, &client->msgr.inst.addr);
-	if (ret)
-		pr_err_client(cl, "failed to blocklist %s: %d\n",
-			      ceph_pr_addr(&client->msgr.inst.addr), ret);
-
-	pr_warn_ratelimited_client(cl, "%s %s%sdo remount to continue%s",
-			    __func__,
-			    ret ? "" : ceph_pr_addr(&client->msgr.inst.addr),
-			    ret ? "" : " was blocklisted, ",
-			    err == -EIO ? " after corrupted snaptrace is fixed" : "");
-
+	fence_client(mdsc, err);
 	return err;
 }
 
-- 
2.53.0

