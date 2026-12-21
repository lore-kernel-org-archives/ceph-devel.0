Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839571;
	b=vHIM/WYdVsA/1tBIAQBG/MVxJOP99msEGi2UQyQ8toyasBUMAgVT1VQFOR/uI6/i1RVd
	 udwCKWC6N6zctF5/JF5WMfj+USlx9XtW4B6W03KKN/sjH6nU1Y1iqnP61mwfxl4jbYAtN
	 E5uR6oFuAUhR3WOOOQ8/AJsbgTeTyXyhl+4NZPYl98Ugia7Wwg2IJG+0UM1iMCgo3z3ZN
	 8gEmkSwMj6+Bejb6Jo3oLijtFvRmMu5PRZWVtuvsjOOd7SgWcmCNQ8jCwCylkDDwWoUyd
	 tO0tD1kiKGIlL2Pz5QL9k8gMdeLWV3WlFZK4VJsYcYVinB+kCUbAPrNQj43fO0bETzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5QI0GKHF84/bUiMwaOplvwWgmaJLYjJR0KcyHyR7BAQ=;
	b=HZBykeUbmcLSCnyU3UpMsM0UEJP7VrANXAbo9gIdWVbj9JVSrfZ44XPyk+0I4pat1egF
	 1YGe/fHefL4G6+uam7+sC8/VXrs5YaMJeA8ViiolK8wiQfRG5FyT4Jdh4et4AgM5mZnb0
	 /F1l96v19t+W5j50AEGbg9zs705w0rEejcN/gL0Fnw0VLWwdFhJMJCpf4SRVstYRMEvyn
	 nuYgw2js/HgEBUsIab5kfs4bL5Vw/t8x0D/afeG2Wcidv00ahhavagofFqcPXOY3nnyIW
	 emSZ69TEAVuPDNqmVmWQdwhqoqEVU400Btmlf9URMYH+YhrJIVQYIwE0/ojegFaLjYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=CMwVbUzq;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B15E760A383A
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B15E760A383A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=CMwVbUzq
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so2940379f8f.0
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839569; x=1798444369; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5QI0GKHF84/bUiMwaOplvwWgmaJLYjJR0KcyHyR7BAQ=;
        b=CMwVbUzqGq7m4/Ar5fhDkno3LeXuLd219r4jmsoa0Owpy+FF7KEAnIp0kuF7iKwtZo
         Wc4rqxPsaR6VhwPKwEtAPKFFfE6b4jvb3evuxFoywoNml1NfkBYanDhcHIq/eIluT/eg
         MpBTBqlDVQTOtlUvydaXYX5kaoueNKf5j8uaKbUJ0ZcdDQzPHiWeLT6DJv4lPjHEfoWE
         fS+hmYBbD60LJl8mCs+Mh1hs3VbdfXHv4TCHp1Pr/xOGKuerr742yclVHKwrDwljTS88
         e/7HlphC3MTvfhPO3NblyS93QN9fDisK4zZa0XayCpVEzW6c6s60KDzgYVTBPZb8YN8E
         rQgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839569; x=1798444369;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5QI0GKHF84/bUiMwaOplvwWgmaJLYjJR0KcyHyR7BAQ=;
        b=W2TXnBoo1lHyNntGJX1r+9jsgXNU8+Bi0uMQpnSUZ6GUQOoGiYJDmhRFlmP4MVbHbs
         kfUULzXWNhF78RYCKGj2NvpWGHKNlaVkl1N7PFSRUls52QOSy4v4wrONNCd9h8hI6XVk
         6TmnZy/J2CyFFYlKigrSbHm2w2D5Ki9D4OCCeICiUf3I5le6yia4x0oUtp+JioGshe2H
         tX8MAMZiVALnjGeHNWfJRPldsmroOXQpuafAN7qGWhQ8KnyUzaoAk0jmBUpTaLN0DsIY
         adnCCrC9Xj/svskQsAvse4NUJsbMh0zh80mTUIE/f6iYBbhZQ1+DWAc/KO0UXRQ21doK
         Ub6w==
X-Forwarded-Encrypted: i=1; AL+hErHKG7ca4/yiOMs+iRDyjR3pbJ86B2ooAw2qcyuDr1+Rl5fvZwQZBrV7NlxSrJ+bmcWXxkIpQuHqku9F@vger.kernel.org
X-Gm-Message-State: AB4q+uENiwzPATZcd7QSfhOIF2gzWhJbDGMKvWkHP0ra27+NtTtuH2XK
	t7J5s8ep+yrCr+P4xbo2AhUqF/i/TxrE/jYIhDD2pZN5NdWViv3TXiirgtjG1kB9+Us=
X-Gm-Gg: AZFdTZeAJawcGKMqxos8K2uhVnb3hfu9tIeE2X+Dd2Bwfc3DQnut0TG+/C9vdJLlrT/
	Aowv4YIYD8zLSjpEixGHu96QF38R8B7oNJNYa9C+Ul4boo33VXjLUnbW5orkqtVCz9f83qizpiG
	cx/A59/oXy1cWnztg5abLw/wCOLwLyFApUpVqkv14NdgliItZXENpPSUrIZWqbKX/CJfaFUE0pU
	ZPZ5BBzkcUL+EdnsbNCpuDhg7V12VQRBpbMpfooLGkpbjC8FuIxBXmCwE+aDd7rFVkavqgyqE8b
	VQ+qp18FH/mLNYoQz+s7dKGuvU0MQ1jlYf7nclTMmwMQo57YXXCzEaIA4B2WBcfn5D19sfSa2RG
	rAxauL/U+PGyLihZ4X70d1xG8Kf1YaIewu3IysPgacYvOQMa8W6vKp+N7drSyDL2Ox9YrsmymLA
	Ubw4dlszI9D7iwcal3fpNCahtlsfqyKCvBZ0rAn9JxflNN7vtEzeNAsnjTJ5HiU8MHbIJEY3FxG
	on2ZRkBK6B606H3aLDOcaPLuj3m+HJSL9Z5qij4H2gMUxb9UYKorcV/W1qEuDM+eQE8PJ6H4clr
	Wy1Sf7gC7FwROKAQe8hi5tbVZEDGPitHosMMjEekDGpXwqcgtBfdHhyb0yOjA9a+Ag8d/HUWkDW
	FeVSgCnkZUzhq3T/odi0hZEfNtsgnPEUSX2fGckhFq8X0Cn6ITw==
X-Received: by 2002:a05:6000:2005:b0:4ef:a36f:ce5b with SMTP id ffacd0b85a97d-4efa36fd4edmr6696451f8f.15.1797839569169;
        Sun, 20 Dec 2026 23:52:49 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:48 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 33/64] ceph: add no caps to a shut-down inode
Date: Mon, 21 Dec 2026 08:51:38 +0100
Message-ID: <20261221075220.308494-34-max.kellermann@ionos.com>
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

ceph_inode_shutdown() purges the caps of an inode for good, but a
reply or a cap IMPORT may add a new one afterwards.

Let ceph_add_cap() add no cap to a shut-down inode, as to a session
whose caps were removed.  handle_cap_import() checks for that itself,
also after dropping i_ceph_lock to allocate the cap, and fails the
IMPORT; the caller then queues a cap release, as for an unknown inode.

Fixes: 5d6451b1489a ("ceph: shut down access to inode when async create fails")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/caps.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index da1f56e62e5b..c25461042b3e 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -717,8 +717,9 @@ void ceph_add_cap(struct inode *inode,
 	cap = __get_cap_for_mds(ci, mds);
 	if (!cap) {
 		spin_lock(&session->s_cap_lock);
-		/* torn down, see remove_session_caps() */
-		if (session->s_caps_removed) {
+		/* torn down, see remove_session_caps(), or shut down */
+		if (session->s_caps_removed ||
+		    test_bit(CEPH_I_SHUTDOWN_BIT, &ci->i_ceph_flags)) {
 			spin_unlock(&session->s_cap_lock);
 			return;
 		}
@@ -4712,6 +4713,13 @@ static void handle_cap_import(struct ceph_mds_client *mdsc,
 	doutc(cl, " cap %llx.%llx import from peer %d piseq %u pmseq %u\n",
 	      ceph_vinop(inode), peer, piseq, pmseq);
 retry:
+	/* gets no cap, see ceph_add_cap(); also after dropping the lock */
+	if (test_bit(CEPH_I_SHUTDOWN_BIT, &ci->i_ceph_flags)) {
+		if (new_cap)
+			ceph_put_cap(mdsc, new_cap);
+		*target_cap = NULL;
+		return;
+	}
 	cap = __get_cap_for_mds(ci, mds);
 	if (!cap) {
 		if (!new_cap) {
@@ -5003,6 +5011,14 @@ void ceph_handle_caps(struct ceph_mds_session *session,
 		spin_lock(&ci->i_ceph_lock);
 		handle_cap_import(mdsc, inode, h, peer, session,
 				  &cap, &extra_info.issued);
+		if (!cap) {
+			spin_unlock(&ci->i_ceph_lock);
+			up_read(&mdsc->snap_rwsem);
+			if (realm)
+				ceph_put_snap_realm(mdsc, realm);
+			do_cap_release = true;
+			goto flush_cap_releases;
+		}
 		handle_cap_grant(inode, session, cap,
 				 h, msg->middle, &extra_info);
 		if (realm)
-- 
2.53.0

