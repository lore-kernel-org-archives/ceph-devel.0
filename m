Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526835;
	b=xH0Sq8BZPMESlf1YYZp7gR/w0/0eNAD+5UE5ACqeZtU9VOLY4BIcmMoUIlwu/Qxc/CH7
	 helgN9p58nKG3QQbdGOYBen/BY7Jkf2rX6QKSe4uMQzkXABoXQHm4vXoRp4S7/TDF+t55
	 25G42oS5a2bsto74EtKYH6kYXSSErgxufPVcGT2/5oGYvtDQyYDoJyWV62izfp5ez1xlT
	 nWptKm1Lt94OIHdmqaLCohUSV7fiXvbtO/9Vaxr+h615kDvQmGtHNza76ynV6ymWh5Jhz
	 drmfFUT8FJxS1W+lwM1WP/0zNTXto62wjYeVHQ3S1UN+0xtreEYQUwQblJ5XlF7NJMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=neiqgqOvLVElQfjRrwTPkVsq06pc3AuLQvL79d6FLRI=;
	b=PlK7GfVovdJMkXwxg+sbpO17kMRj2riACoqOymHbxx0obJJueqXGtYiOU9uHxuUUovId
	 jlgIx67CCFKsko0GjsC0Apg5F9ytmrjUi/w0oGSXo2jp4BbgO59FB6iUTgA6llKGJpWxD
	 /bF4mOuzlxCpjbedFRp8v1FOvxwKzYLy4gjxAoGOR8fSVyE+fHkSJhqH5oNo/UGBfGk0Y
	 47161Y9M4Zhgwa7KCvSaNtJqFxY1H3MA0TN62cmOL6denf3BiK/4UabRTDmyRRZ8SglOi
	 xRL/wlj6L0QTkFTNJA1a95sykWgCQGdbM6eh+N020GaO4gI19hoMkhjTNZ/yiCXs97Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="Tr5G/+xv";
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F0DC606AA11
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F0DC606AA11
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Tr5G/+xv
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-491846221ffso748874f8f.3
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526833; x=1798131633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=neiqgqOvLVElQfjRrwTPkVsq06pc3AuLQvL79d6FLRI=;
        b=Tr5G/+xvKD8ZPUeLc1dGBt5W0GyZOqTEyJSgigYnXdbAy/1UtmnN0nlhKnbla0uLy/
         5MS4e6m8mBskZU/Wt0wG7NoUcMhnm7J9G0QoR0Zry/ftBkDXLLdLtZqXs1g9jbk2cLuP
         pp+gqk8dmJ+iQtIgUWOO1I62CwNeTI2N0xZKjNvZHupfEEEMSN3LZ1yFinvoTtDFenRw
         pxoDFyeT+Vdg+r1+0UQNWYMjWeCQGr3sloG7OW7c+SsHj5tgzow6cViGK5KQv0yAnOM5
         Fcze47Pa//bdrvPrlQJ36Mt4utWzNe3jv//UCFMObNIkRnDc+bdX7JmbGlujow3CWWhO
         B+dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526834; x=1798131634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=neiqgqOvLVElQfjRrwTPkVsq06pc3AuLQvL79d6FLRI=;
        b=bR5kjuL9R+/MnKfEWHYJjZO8YZCZd6yaCz0Xdyi0okkdIsfGvzWAZSF0TBzTBRaYVL
         QtHfHIGvDLTS/U8kpMt8oCxhQrwPu+2Ujw31w6javie2PVKS8IemxJqoIkmrzoJTlRr5
         NKGaeofYY+M1P8HAZ3y5hsNuz424+ouH5v4Aa5z9PSmKx5jE5a1tcigal9kMibpN69wq
         QEMreS4RQqSMkL9M+z/nYyBdKvBKOIRAWsrgzoF8x+ZhMrnTd5i1qjJzJZda44FZ6Qak
         QkFvIJw5WPnub+gNjxondnf98jB2ji0n0E6gpRUBRaOKRAYE7lR/4zFELAOTI06W+Pj3
         YDkA==
X-Forwarded-Encrypted: i=1; AL+hErHTtHf088OCDiTvoBStOhmsDthWQouD3xhLefvsQlMgrb8ZkP//oiI8/Lcex8lkKo8jbH19mW68+7Dg@vger.kernel.org
X-Gm-Message-State: AB4q+uEaiXNULmWwLhy8tImViremrWUwXb9/WYLRZ/HuFxve9GemFRpD
	UOkA1X6hxnHG9PxVyQlY8tEqdcabuE8F0s2A4cjnovVuZwsjomyj3HWbjqAJbff1ngU=
X-Gm-Gg: AZFdTZe/GNW7R4FueJz4YkOd+HXU8BPQbF10ANdSwId2Imj0xKf1lFph6xY1pb9n4RT
	DqQxEwR5umUOTsFaI7suYtaZvCAkC9Nn9xrvd6sVzj+Wipm98pRq58HepUilE+D1IgbRFlDjvt7
	bPYtiUjIQYSNuLgIVAA7W6fCdtq93N2EscPnNjexhvTKulRF7BUaNpoEQo4LFxJ3cY4vMgENBaK
	bT3Mymy3GDEXsZIdTsCUk0bexqisdpDE+yB4jd4HJ699gJyz4IA1kJ2rqLPkeUzKo9gnOt1RbJ+
	t3hQiHWNrT9Ebg/jAQ6Dv15/eUJ4SgO/B0Rk+wlo60x/R2c+TXYreeJY2j6KdlsiJxVfKZp9/ml
	LjBlUZEkZVn8EBN1cvdtvEOfGntGTM5gy8kuwANl1RN9yogH7C/kM+88wroYyNpjoCclMi33SIz
	qmlhS0mVHa8dzJMFmPllp3E8OzHkaU/kEawEb2SJWCJZUnfSfqHY/rYyyBDB0Qd4+JjjhqH2KLF
	lSbsjM0nIkzKSugD1EMbWFQFJ0LCBizcK/D3e1HBEH6RNSuY3CXcQl1nNqSODz60GBlatxxlft+
	wPukRNciFJN0f25BrHDn5shPVztK1BXdFpQs3RJ4zQNCIKr5cZAOFEhVzaYcvHgLMujwHuChCY6
	0X27YR5doG7gtRgt7AwZLnwWFszzhUNV5JzsPHu5iFlVBekQLwcgoCI00fg+KSXy2edBPuwG3
X-Received: by 2002:a05:6000:178b:b0:48f:bcdf:6f7d with SMTP id ffacd0b85a97d-4ec1e238511mr4710001f8f.34.1797526833521;
        Thu, 17 Dec 2026 09:00:33 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:33 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 37/43] ceph: move the snap client fencing into a helper
Date: Thu, 17 Dec 2026 17:59:49 +0100
Message-ID: <20261217165956.2732454-38-max.kellermann@ionos.com>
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

