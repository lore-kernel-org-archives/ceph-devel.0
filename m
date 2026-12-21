Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839550;
	b=aI4sHEnqMc9g9iQeUr00an3UjKtA2X4fXUPUzJnOzNUZ+iH0rrJIe9+5Cl9n7IjvQVy3
	 Qmxcjqa9HnRvY+501F4w3wejMYYwfIFlPwYCXAXCurOOLYl9YmY2FeR7U3xt/1B+IClQz
	 mIXZTs0itYIvmemw+BQvNdoRFvXZiM7R8kZZsLVYYzJ2XGV3jl7rVmX4eLURl94rsX0Gi
	 n3lYOM5ysrHl3ZFNhF694v8+k5coFZUbVuelaTgCHXvh3QZUAOwCgcraHt/yHRp4ylYo0
	 eQknK/yw3XK/cNsR+1WTsg4s7UwUE6Nv65pYvnIFtN5gyvg1qDWGcP3JfuMczpASagw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H7kVMMf2aDiyblL1InXJfP0jTbwWzyEJ97MtHFaFkVc=;
	b=mTMZX3CJJbqCfW497VqVyXlzc+ayMO2e7B16qhJ9jyoWE7bSca208hr0AnjieVeXL9TL
	 nOXndMYrqALoHcnovIHo/yT6jJcCXaAsCGuYx5LnbI/e1HZXRa5OdewQGQakPFh8mesod
	 Axpu0uycgqqoE7tCeMbL43Zm01luwpR36+TujUOtn7i6G/tkIatoI16CMlg09XUZuKHY6
	 5AUH55i2wMfhw6avf5FnwC84GfzQboUDh9dyZyoceVt+qTAPvwTgOof0CSvXoXyKf1bKA
	 k4uyb355xILUBm0L/UV6ckfegWICjeYiv0Ne87GIbSd0hZzgJJm+2qZW4uEtv65KuOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Lvucp3hv;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A318606A697
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A318606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Lvucp3hv
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1913466f8f.2
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839548; x=1798444348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H7kVMMf2aDiyblL1InXJfP0jTbwWzyEJ97MtHFaFkVc=;
        b=Lvucp3hvC1G0KIaSrFUPrzw+RA6l0lrahXRxWsuyNNBtHV7TkNuns/fGYb3aU4gdos
         FNESj3FTbj+uMItcDcl3jjnhUPpN1mL0TSnJ4bEkHKuE4zUm5TAJGSXR1I/ksLi1zE1r
         fn0X66BQb1KXWL+DJ9bHRvpwIENQsew4ner+hmlhaoU+5a7i42rfByVofprvXpMkD01q
         CtpYt1U/LjrIvAABOSnLcyrcv5D4Gz0tIhMgXYSy5hvVVq7nfotvCGCyxvMx7w4Q1C+9
         sqoutosgr64/FKpXZgGS5Lq01tEMXBSiEraQzo65E+KDDQO13QjlkWYu7lLhm+5u8mJb
         eFIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839548; x=1798444348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H7kVMMf2aDiyblL1InXJfP0jTbwWzyEJ97MtHFaFkVc=;
        b=s0csM8RasX1X+q2xvtICicB9wI2NchFwsDa8ulec88fPgxpePViweFNQ5fhqMY55oq
         lBnMi0EwlYsUC/zPw6vMmYmH7y+ixYeuTUTa5I87+LcitZMEgG+suU6LpA6rcc9DU7Tn
         aYSYFK3sQ2GYEy+5lIrElcNA5pdzC3VyLZjoxyYNekOCiYgZMpwrZ+z5xMdfMzPB3KRf
         Nmii20KFKwHzA5KzYFcQlA31LUZdIKkMKpEeUsW3UJ0gjbilLtaz1CseX0JCbI/MlOOr
         mOEB7GDUGs9xzCp9qfzVAKK91eEO7kCZXNuQ2ZLYIMN9Fg4vLXXRbDPb7N+otA31Y990
         sXLw==
X-Forwarded-Encrypted: i=1; AL+hErHwt995veUgEaKngOCvxNQlsJaykBzbFqKvIhe4UB8/m20aG3cB5KRCcg+bnAE8iBEHXuiLw8yQDKvs@vger.kernel.org
X-Gm-Message-State: AB4q+uESgEWgt4It9aJQXMGTmVBlxH/x5+Lkybh8UxI3S4nwQBV/Iwnl
	1aLOR/Hudz9xmiXI7tkrCt6Gef7qkmRv9XrxPwdNk2xp+zVMuMoZYBY6lDEAoTYyrv4=
X-Gm-Gg: AZFdTZcHa0JKFcQVob6HMU2EGDUTKr0aQp7EjqdhLiW/WirAY9VmZ4W7gu1nRXkKicH
	YrQM6dauQV/NYq86nlzcNd6hciQGx8otCQFQ+2jZyATr/02L+IJCagvINC9B8G99G9ZrA4eJzQO
	JVVvalMALQcHulgtZrO9JzPwGntijHfWyn6LZ/DUYLcPsEZg9zgraPX+dMPSYbSBCQT/SjrScfz
	xT6BtbvV3b96/DXN2DMtFwiGkOdrLKVb51Rzb5QxvDrdnoWLbBNkEO1tEhWLVhAkJLfdunamVvf
	QN+Hk5Q7G2q7HMN3s66QIqOagIn7dQ8MoYQ3sl20VSkrUQpTZ2i7Wv/md6MZb63+F7kRGByeoNQ
	jlCu76gbhqaeHn3oz9StPXCuXETbeGqQERh7VmhcEUyKd9FuVoRFKs7oyg9G6xUVdYZooPidQBt
	e6Sw/4Ns6q1xn9U0sKBiYljkmwQeAlvXf4ZgUSRVCKoaRo85D3QPALh8048w4phrm9FVPuxkkdV
	iDDW6E9xhfwQydQhHkBIjEOu5oq2fWQzYZ7Yqj76Ef4Zs/Rf8BsqDFJ9kdY8jooWq3XyHg/N+xS
	t2z27uv4HLk1Q2N+NY05Lmo2P9AY1UC1Aeeb1RWAhS7fp/WjPii2Ti8VK1QYDtci8YrGdXnMBZ1
	bWzRvF6jTDk1Y/q82q9JV0lxDiEbROYCRmTXtK7IPOdCjhrzXaw==
X-Received: by 2002:a05:6000:2507:b0:4ee:88d2:a575 with SMTP id ffacd0b85a97d-4eee3f6f175mr9889347f8f.56.1797839547952;
        Sun, 20 Dec 2026 23:52:27 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:27 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>
Subject: [PATCH v6 03/64] ceph: don't take the root inode away from the mount request
Date: Mon, 21 Dec 2026 08:51:08 +0100
Message-ID: <20261221075220.308494-4-max.kellermann@ionos.com>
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

open_root_dentry() takes the root inode from the GETATTR request by
clearing req->r_target_inode.  If the MDS sent an unsafe reply, the
request is still registered and linked on the inode's i_unsafe_iops.
When it is unregistered later, __unregister_request() finds
r_target_inode NULL and skips the unlink, leaving the request on the
list after it is freed.

Take a new reference instead.

Fixes: 68cd5b4b7612 ("ceph: make fsync() wait unsafe requests that created/modified inode")
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- drop Cc: stable: it needs an MDS that sends an unsafe reply to
  GETATTR
---
 fs/ceph/super.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/super.c b/fs/ceph/super.c
index 1d6400b5fb30..d6fd7a241491 100644
--- a/fs/ceph/super.c
+++ b/fs/ceph/super.c
@@ -1157,7 +1157,10 @@ static struct dentry *open_root_dentry(struct ceph_fs_client *fsc,
 	err = ceph_mdsc_do_request(mdsc, NULL, req);
 	if (err == 0) {
 		struct inode *inode = req->r_target_inode;
-		req->r_target_inode = NULL;
+
+		/* still linked on its i_unsafe_iops after an unsafe reply */
+		if (inode)
+			ihold(inode);
 		doutc(cl, "success\n");
 		root = d_make_root(inode);
 		if (!root) {
-- 
2.53.0

