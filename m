Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725775;
	b=2FOpxYsucrVim3W9XWtxuoRlp8Ni30s/fA3jgS4CFX1hAV8e6kdq140i9C+w79CClHPJ
	 Zrvyr9d/a/WAq9UlKOIECU8RnbLmOGidg+JcISN3IEKmxfqPwuzZNuE98Akprel8+see7
	 ursRH/RM7783Qn/rVFwBiObSWceugf9q63r82iCq96PS9W33c2KVlNuJIzMBPn7Dulmz7
	 EXIsFkkC3PtrDkeZtN5ME5boUHkTwvUksnyuyBAGM1Qt5GKaAVxnwDfCW/cti3t2LeuU7
	 CIvta1UD0L2TQufuJ5oJRwvL6jtwqb6uB7XXSRelMq++rt+FHzBoB3thdrj8eCw63Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tMvI/NGScCpBaXTPf9W9Fk4QLp2tpUqR3Gl0zB97v54=;
	b=UeNOEXGeWPQmhQzNVJ/SOewUNQaW8x6Idfh19jrKa3tgcBJANLgpg3vINDGsv1kA/EiG
	 vOFcxb9c2g9O9uvUJjPwkvnBvAfjD08BYI3ayVFuBZUoIc1X4MO8YWFDSmqw5uNGj2vfR
	 TUIUddOBD4+RASGPUDeu+0e7dlR4JJt019F/RAr2NJ16kcHd97eg6zy0njgS7ZnW74djc
	 /+Nls618d4tGoIvYvdq6zgAH69rcKydJOq+M2EskBECq5coroROai9g7cDw4h8Yy+uRKC
	 vAxnaXJhVTj6d9wrtvSmw3x/P6fpJ8vXBdxODQh+aL1t+SquvL23i5FCSQ3Zd3l7Kwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TPcIEPZh;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6EB9606A68F
	for <ceph-devel@vger.kernel.org>; Tue,  8 Dec 2026 10:29:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6EB9606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TPcIEPZh
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cdb2893531bso2327305a12.1
        for <ceph-devel@vger.kernel.org>; Tue, 08 Dec 2026 02:29:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796725772; x=1797330572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tMvI/NGScCpBaXTPf9W9Fk4QLp2tpUqR3Gl0zB97v54=;
        b=TPcIEPZh6IuI1whlppu5fc23BTjI7ZFubwqcUONfnIfjIWEh0wf5wOcL1YHsugj9fk
         60rhF070D7SBVKMHn2SXtlNiKGykVSAyTf1dc2IjLRKrdasX1l4h2rISk48VGDbLcUvA
         x9LFuV0PpiKIhv5p18cDMJMrXpPH4H3O54cLAhstssyCHUxpf4VfEcF+DPO0dUPrVF0c
         VlXdjtqyFrslK7lpVCf7GHeDqdU5fK982iXA1J+D+cZjwt+TLRPPVCsCx26TtnHaKQhY
         oD9sTlT2c4v0bzJLDqecLf+u4lwEONMzj8Xe88DMBd8aQeVVX80iI38ukfZ7K6Hh2pIm
         G7xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725772; x=1797330572;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tMvI/NGScCpBaXTPf9W9Fk4QLp2tpUqR3Gl0zB97v54=;
        b=Q+WmzvEqezgzXRfBb4jSab4TDw6nQYjPFyYGlZzF6bPtmOeeRNZGrVshZRlkqPacCw
         8y9m4jaaStSgvqqM8j2ml8+yNIQhKbHy1Jgs+lmfJ9jYffCs/YbY5w+VvYYvbgRNt4AB
         4NBIKRe29M/Aq7Z28C66S/NmIfRJrN2gBUR1i2Jt1iruRK3pj5MSKrAhfd/RL5e+Ev7j
         PHA3vz666l38Hn/INt5OM7AWwJUMHDB6cpw9cOROpMe2BzaiAyJ5DZ+TH0gzMrbsf3wq
         gA24AhScPObLxPmrQmIAqZtYBZtJKBausocs1mGVqpfWqz+kl6q0N1TlFO0O9Kwkea5P
         4/1A==
X-Forwarded-Encrypted: i=1; AL+hErFzSl5Zu1L0928YZd4TfYiFJO9imVaA5TRHfylY7v311Ak2BjsSzCevlq82qWgRl0oRHw4/TyIgQDjD@vger.kernel.org
X-Gm-Message-State: APuU4Z/7tmzBzH6OWZK6xzlDhlwHRUvKc/ZEdeV1tjZoItk7ezdJPDNZ
	J1nL1zm1iVaLwneLrD2U5auwAK/K3lEwmFqMQiH6qRdRromlNHJ49C9U
X-Gm-Gg: AZFdTZcnY7dJCsoQov7g1NVWzZDPUEguunq9I98iz1kN2ENpiV9gQWj9PWdCUwUzMXG
	t2+Jo8ozjZ4gn1rvMtovW6H4G6fFLbdE1Ili4qaPDq1V9hp9FT34+TJaQyc+4zDYjP+DlAL4pDn
	5XN9Llsht6lNql7vynbDonzqUAkN+Z3SMMDRQmgkFqT0HNBrCJL8EKZh3SzFeBCV654gIA6NiN0
	hM6BRBy2doI5plZxUiZR8dgiLFAhiRWvbHAjGasqTglHxcjdJ8Y1hJBsQeWTuaHdjl7Fcsag5dQ
	jAJO9f/mOkDuzQooCE1cfLBFtuBtdu0qfJBtHwxwUcAxYREwXd40behFRRnAOletJv9d1Q59uyR
	eRAnuFEQWaJgQ4/7p2p67criJ0/PEue2Lj7fAXVM+oOHJk4tR8xeihnZMpO65MM2FHZ6s6iSBbR
	PFxWBK97jQaoiAUVPkpL3+7YTW5mx5LnfOg7aiDwj505QTvKb6AZ98SDy7VAn0eIMGOazc0haJS
	pzPGV3wNb87s+s0DGlVVhoSTyvRvptOKopio4UhWrRi5OuUSW6G6PX6SS1t+7XNqKfu0LTE1fCX
	UsnGkLn2m/qedIZ3LAWAkgphtrYnhXEsdst93Zrnn/AaAiUz9uGpi+Q=
X-Received: by 2002:a05:6a21:1644:b0:3e0:b445:5612 with SMTP id adf61e73a8af0-4156164996bmr13960543637.14.1796725772046;
        Tue, 08 Dec 2026 02:29:32 -0800 (PST)
Received: from w2lab-server.tailc55e91.ts.net ([137.132.22.254])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce123564cc0sm6678951a12.10.2026.12.08.02.29.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:29:31 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH v2 4/4] ceph: ensure CEPH_CAP_PIN stays set on incoming cap updates
Date: Tue,  8 Dec 2026 18:29:19 +0800
Message-ID: <20261208102919.1635404-5-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261208102919.1635404-1-zong.carry@gmail.com>
References: <20261208102919.1635404-1-zong.carry@gmail.com>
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

handle_cap_grant() accepts grant->caps directly from the MDS without
checking that CEPH_CAP_PIN is set.  If a malicious or corrupt MDS sends
a cap grant or revoke with CEPH_CAP_PIN cleared, the revocation branch
updates cap->issued = newcaps (dropping PIN) while cap->implemented
still keeps PIN via cap->implemented |= newcaps.

When ceph_check_caps() subsequently enters __prep_cap(), it computes:

  revoking = cap->implemented & ~cap->issued;
  retain &= ~revoking;
  BUG_ON((retain & CEPH_CAP_PIN) == 0);

Because CEPH_CAP_PIN is now in revoking, retain loses CEPH_CAP_PIN and
the client crashes with an invalid-opcode Oops.  ceph_add_cap() has the
same gap if an incoming cap record omits CEPH_CAP_PIN on an existing
cap.

Reproduced against an unpatched v7.4-rc5+ (d14d00a5fea1, clean
untainted boot, KASAN) using a protocol proxy that replaces an MDS
CLIENT_CAPS grant with CEPH_CAP_PIN cleared:

  kernel BUG at fs/ceph/caps.c:1524!
  Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:__prep_cap+0x13a2/0x1780
  Call Trace:
   ceph_check_caps+0xb41/0x19c0
   check_delayed_caps_list+0x162/0x3e0
   ceph_check_delayed_caps+0x107/0x1b0
   delayed_work+0x4ad/0x930

Enforce CEPH_CAP_PIN in both handle_cap_grant() and ceph_add_cap(),
logging a rate-limited warning if the MDS omits it.

Tested against the reproducer on v7.4-rc5+ (d14d00a5fea1).

An AI assistant was used to help draft this patch and changelog.

Fixes: a8599bd821d0 ("ceph: capability management")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
v2:
  - Unchanged from v1.

 fs/ceph/caps.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 3527e56..35ff41b 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -704,6 +704,14 @@ void ceph_add_cap(struct inode *inode,
 	      ceph_vinop(inode), session->s_mds, cap_id,
 	      ceph_cap_string(issued), seq);
 
+	if (unlikely(!(issued & CEPH_CAP_PIN))) {
+		pr_warn_ratelimited_client(cl,
+					   "mds%d issued caps %s without PIN on %llx.%llx\n",
+					   mds, ceph_cap_string(issued),
+					   ceph_vinop(inode));
+		issued |= CEPH_CAP_PIN;
+	}
+
 	gen = atomic_read(&session->s_cap_gen);
 
 	cap = __get_cap_for_mds(ci, mds);
@@ -3766,6 +3774,20 @@ static void handle_cap_grant(struct inode *inode,
 	bool revoke_wait = false;
 	int flags = 0;
 
+	/*
+	 * A live cap must always retain CEPH_CAP_PIN; clearing it from
+	 * cap->issued while cap->implemented still holds it makes
+	 * __prep_cap() strip PIN from retain and hit BUG_ON().
+	 */
+	if (unlikely(!(newcaps & CEPH_CAP_PIN))) {
+		pr_warn_ratelimited_client(cl,
+					   "mds%d cap grant %s without PIN on %llx.%llx\n",
+					   session->s_mds,
+					   ceph_cap_string(newcaps),
+					   ceph_vinop(inode));
+		newcaps |= CEPH_CAP_PIN;
+	}
+
 	/*
 	 * If there is at least one crypto block then we'll trust
 	 * fscrypt_file_size. If the real length of the file is 0, then
-- 
2.49.0

