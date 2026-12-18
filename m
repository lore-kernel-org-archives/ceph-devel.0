Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596767;
	b=EFYPznHiC6Jc3AHvGOsSq1uzxwii9OYlBqyUx3rmh/2UTiM4aQWsOqIHynAeyocVUPRy
	 O03vH3wpvV4HAxBLol3Eb3oaJb86ZN4rFYyYIbttatDhSbAuopIPx9VJ561Mg79lwIKsO
	 TFNCvg+5Q4uo8pSnVknUEgtNqA7+ra1aZTxt7tSyAyfm4bzF1PCqhdZi1RVk6pOmbozOh
	 VNzdIAUzcKeTswpGTZ3utSoSYYOdWKqSir2aGIt5+yP5+Lo2pHDTAxEb9NYkpEsEPj9bJ
	 fD9O+DvyKftp56SHgKS5q6ZivApoSbLqQA8eHFc4Chuf+6njSfYek3l648qQNIM/TIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=neiqgqOvLVElQfjRrwTPkVsq06pc3AuLQvL79d6FLRI=;
	b=AmYzrM1P4I+nso1s4IYD5M5Dz8u4e5t3t51stBAdeY38GeE/V33uo0Dr4nqyHliwGred
	 fV7nH7ia64DiVfFkM82nk1i9skMxoTkoiopm775a/8wLiWpKxEUTF3Wn25I85D6cu/0pH
	 WBzb/t7IA07/PE1wzJAYW4F/D4yPtKeM+yC6YfKLMEoCT6bCxb6d4P/DzpNn6YP9wlBdF
	 8/wADkEtCf33JDKiCaCS4oqZ4Pvvf1D1/L/883EZSODZdjgftUlqvxjIwZFI3/a7o3COS
	 rPRd86YPWtNUfKhmvCo8BQo+GC8NQhxJk98o4ti3kYGFJhdhDefwABxc6kVbx4CUN0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=A+cCT9td;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C87660A5BE0
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C87660A5BE0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=A+cCT9td
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso18024095e9.3
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596765; x=1798201565; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=neiqgqOvLVElQfjRrwTPkVsq06pc3AuLQvL79d6FLRI=;
        b=A+cCT9tdeQgDmhZElEAlxkn6CBmdfO1sv7b4X8cdKDYeYkdjI3ZPtlQUutRw6cAgC3
         nJmkEH00aVGXIyNc6spvRCEV9KcbCO73brr8ZhmknbWn8kFk54KgPSgneO9wXLSoRW+c
         6pbxSzcxP9plivkmpXLnYMUOv1H82AqFR8yf3zb8yEl3QyiN12/YE9D1dFNwUVQ7L6jj
         BiPCNF0LSrqZbZ4BL9f6iXjWObfimk1R5nua8rV8UI6WXSc/1emG8oveTS4j9QEJgWaf
         QMdAkd92xsUcUiFWyUOBoKZUZvVQTGRvgE0aY/2eez0nE1ORCsfETr7mXZwbA52JZqRQ
         3Clg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596765; x=1798201565;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=neiqgqOvLVElQfjRrwTPkVsq06pc3AuLQvL79d6FLRI=;
        b=vTUL/wWPGO+Fxg4OCZ8JcIIZEb43KvkzS/r32giQPPYtVp45otTkxiannHAEoEgRZ1
         J9+1Gvl7yvxakn31TTc7wbUvG1JVIx3Vhv98ApbbbNEQBLHaqaNA6t0AAvg3i/p/pQEh
         6P5RTVlFlajsjdNzL0ByuSt8PSKXvedDk1d4dMlHbAwxNPNsTb/lR8Sn9CICms3tZFAD
         R6edcR133b9jnk+ZYoUSgoDstCtMe7Fjg10F5DKHu9H/Ddsh2I1EKpxDz2iNQ4EEpc6I
         GMFOcvL/lDuqSi30SPwb/LkJGXIPOBoQQBVfj39daXQZyn3XFC38+eestR3LNV5YVdpE
         XwhQ==
X-Forwarded-Encrypted: i=1; AL+hErFqRQTDp+YAhvPdrIUk0zLiAtH/x6HwQZNYvAeZRjnYs5YerE9bRlPxf/hMp9frUhWCbQ9JRaKOZOpb@vger.kernel.org
X-Gm-Message-State: AB4q+uETSCU89Z8ZA/reQybmwkIqEDFKU6do2rr8Mq5FAK0rGvnfbEfO
	oRezecSakoSwx9DkZH9z6Uyf2bW+sZlMxQmdyDgwldaT0uyeW3CaB6JFMAg2/CpBTLs=
X-Gm-Gg: AZFdTZczSGikfZSKB8OcVYnEogUAay/n95lWFjdyQ197Slt8pZbpZv0hO/eMCTsKWYc
	j/UHa2q3IN/wDpEORK5ZD3GvieLAVsiLcuqvZ814sbGf0nIxR81nGQCUdvj3pGPjH+wqG7VUSeM
	PHzyhEKkjQfZhlrd1lzwVP1oTXr6VCXHg+eekr+5bvinuTIlXfGZVklmwFGAI7X/+EarC2T07+y
	RB+E5EgJyjADHPIB4J3ivfgdUkic3aqgVu6XaGNlD2eboG9yiEOL9KXkkt2J7rWZJdGQhLSdjjk
	llYHWE0GIQjlX5WhVV58gxxk2SuggPUmeWIL6NbvZE5uzggq4WBB5sMHTn78ZboRW30TPbXDgzO
	H1yizztgEuTAKoglZ1VNwRgW08Hr7WoIvvs66MSFl893DQ+MQgBBGPO0aUHklo2gVPnjH3j3sT1
	iTQzBiTeVC+ZirgY3zJWwn3GPMC3kMQoBfobp8aq8d1MaSQxBYIgRdmVw0z95c5oeagQqKwB7Mh
	noxHOwrKSg/RLSDhHFLQLYosdXb/TtC5jxeZPtWBv9OeTF02fnW9ARZhCmjQ+H37YKu7z946Dwb
	PS1v/d5E5QtmyClT6hTlYLodKYQeRd1DAhQrYQUDCrjRxpTLScY3TKQrGBJHqT3y7BMl8oiLrK3
	mPOj/wsHh4oCvDmnimD75osh8f/MBTOGm0ZrExelfyddK+k09KKk=
X-Received: by 2002:a05:600c:8b63:b0:4bc:1bc8:d17b with SMTP id 5b1f17b1804b1-4bda5f6814amr31463085e9.29.1797596765118;
        Fri, 18 Dec 2026 04:26:05 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.26.04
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
Subject: [PATCH v5 45/51] ceph: move the snap client fencing into a helper
Date: Fri, 18 Dec 2026 13:25:19 +0100
Message-ID: <20261218122526.3429257-46-max.kellermann@ionos.com>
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

ceph_handle_snap() needs to fence the client on corrupt split lists
the same way ceph_update_snap_trace() does on a corrupt snap trace.
Move the code into fence_client().  No functional change, except for
the function name in the warning.

Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 52 +++++++++++++++++++++++++++-----------------------
 1 file changed, 28 insertions(+), 24 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index f11f7443d25a..6821f7983013 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -784,6 +784,33 @@ static void queue_realm_cap_snaps(struct ceph_mds_client *mdsc,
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
@@ -802,11 +829,9 @@ int ceph_update_snap_trace(struct ceph_mds_client *mdsc,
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
@@ -925,28 +950,7 @@ int ceph_update_snap_trace(struct ceph_mds_client *mdsc,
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

