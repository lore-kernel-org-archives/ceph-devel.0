Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839557;
	b=OAxSJL3j5HklTbxxW69sJdqZaaI6R4S6JCC5AOLy14OzJkpZzTPOsBq2+WPEw4g++/4L
	 IAVNsz/4rhtCu2Hv3hOCpTiT20u3Rj6HNth8FGV9QVnY7fYvNijRvbVGmbLQppsKusrzq
	 +l84vXMl9XRKBet/tp+NggP3UAmwpNKo/Vy6aExLIUzNfvoTdtR+7siqJWnBa9obRS769
	 IxCcScnibvWChT67Ck72UjvsWYqK3QStMLQAFuozTVezun3/8smlcKhASAQBkLBPWYHDP
	 qLmyE/XP6e/HOO1F4bC4UwAcNs/EtHhxOUUfHKgPvQ/4Yr2HbTKVc7IYuU89K2I+akw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=erzoePkBLA7UR95ifilODjOmSnXwGhj876F9LW5xaFo=;
	b=obsLUYKg7tfUIJXpDCsXVFIJ+MUIIriMYjf3dM2iaZq+d1agWZ74nV0k/AkL6ijuuGxk
	 cc2eJqw26RxC6KoSs9EBqcQlz3NqhImt7DYwMrzHUHK6d/6CW0glAAQ3NRy6XTOA2nWe6
	 3rqnuzUAcMl0M0ih9t7W1rzlD4D13A9k3ra/Y1c5dNd6FNMvP9LoKx/6HKEL6d6q0G4G3
	 hqNVQIInsbqf2BSx8GOo8hSXUQagT4W4qYd2m47IHaLNdMIAOlLP6EK6fXVOkE3oE6Z5t
	 IIX83IYTTgd9jjNC3uglORR6yPVVQw1zL1ENhJfAupDF7lKKTgpkFciGfBt3ba7KWxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=LcxcyltV;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5593E60A6F44
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5593E60A6F44
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=LcxcyltV
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so2736271f8f.2
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839556; x=1798444356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=erzoePkBLA7UR95ifilODjOmSnXwGhj876F9LW5xaFo=;
        b=LcxcyltViJ8AQ8H+RI0IDLSB44rHX2YPTVJUTtq+W6qzdKk9HZz0NVJl7xRU46EnfY
         /yDy9sUD6BqMnjNofnwmc7szFfMVkUc4gzBtvMWZaMdNTI8LE85oBJxe9fDHb0UJ5u6w
         StsEgtW1rVCDA9sjM0ZyclgskWlZxQcjrVtmtaz7aKMxGHQwanT5KZ/A1HuJJgoSWFhf
         1vEx8SmYvQ+DqyKuJsCGdD/LCIxyMB1GgKawhQSVKkMU35PpESndtrgeYcwg0cduE7a6
         ggrtz5PwcSJnK5K6+dt1n1/VSFPwlRAzud5dbTgmJQ0cOfbKiBsJ5W2evl2hnvy6/ihL
         kkbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839556; x=1798444356;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=erzoePkBLA7UR95ifilODjOmSnXwGhj876F9LW5xaFo=;
        b=Rzf+96hE4laPv84MapwY3N2xgM3KPUDszjqSXTy+xNzdGzv4Ze32xeqReAUWg+kNnM
         qpfjxKPsF4chl7r5mQuH3jETcNn7AyWpDNsAWilqkR/AZ4Nj8sFo2f+KYXAq0F2+ZVEh
         LBcxcKAs/kSlsXkHxCyNGWYMmWVxeH5FryfUS4xy1CIu/urAau1qI4kJ5lp/Q2k9rD7r
         wc0CRlrXTQW+70LbA0Wm55giesDHlTub07WgHpMNJDluYDnm0H9ODzo7vaWmGBWBoXYU
         vFADANW4eqj1Ye7X9ckwpo2Q5C8cnJFXSRxtXAxHburRC4ELi0eEaD7oy14Ed5gvEsXC
         JzHA==
X-Forwarded-Encrypted: i=1; AL+hErHDVCDVo2cblCQv3HtVx4/h2Ard1Grma8BAS131G/jJAohCchqjnXrdLmgHiK3edXuqEb9Qs6+Za+Ko@vger.kernel.org
X-Gm-Message-State: AB4q+uEwPOOKe0LZF7j9AfJp6+W/8Atq0bACUh6W1t/EpTYEjuFICjKW
	yKmhpzDdx2wsu/T2t7+YqdoNpRnka1CA7JhZmzBc1ogvpo/voqFFIz74BQiiFW9zF1E=
X-Gm-Gg: AZFdTZcZve2dzll+s5vEpi/EX0eVlieUzvqyQtmsahYXhT2aoXKSlSpLOwJ0XAqvL+f
	m29jb/X9Ps2LMfg1Eu++tKU5oBB3krf6gtMQSeFKT/agCtRF5I7JbTs+uL9c3IE0ZjmNjq6fl4W
	1K4AoMugWjtN7RFp9axjLm36XuN/C5FtxDeSlcf0fToWAhsa/H8vcm34ozQN4cX1Vg3QslUBYnj
	Duur2MBLNbXGvODMEOx4L+2fylEENOanziWtuQUo3Y8GCzPMUULuTxFlAFsxIPju1CLlBX+JQ4h
	S0qGZFY8wSjagsgT7bmVV1KrzYIEiMSISAOUKSIYk5N9u6jg/KFphD+igR5rV+P8He9cBwX8dFx
	7DIicZGEYCirsQmr95u1b5BFeemIuK0SCLZT4E61dy3JEJFos+sP7frvh/q0w4wlY+PNZd1QiPS
	O8lVYnUmjkHnk6Xmi1XswRUk2BWqYF/g9nCqqBWozqJK7PWyu/Xy5p0gDLtzOpSgNFqeNCwmBZu
	CGcszLnWk/djvvUe1n59qCChzqYN6Cou6oeHoA8SRw8vZ5yfLIpcrl/yIMZq+eM5Du/B1engTGE
	+XTxHBZUrNhU+Z4Wgj6tyKDfe9f+q9z9EXgR4tsAyDcA7+4ry4U1JSIyad9fwINQcqqjrZEtkqu
	I51/YQ8XfM3fVd1jylXifK11x1NXhr3unl+VHP3DsLLfSacwxVQ==
X-Received: by 2002:a05:6000:22c9:b0:48c:67d6:a87a with SMTP id ffacd0b85a97d-4eee1cc604cmr10358025f8f.32.1797839555820;
        Sun, 20 Dec 2026 23:52:35 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:35 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 14/64] ceph: don't wait for the inode of a long snapshot name
Date: Mon, 21 Dec 2026 08:51:19 +0100
Message-ID: <20261221075220.308494-15-max.kellermann@ionos.com>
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

parse_longname() looks up the directory inode that a long snapshot name
refers to with ceph_find_inode(), which waits for I_NEW, or creates it
with ceph_get_inode() if it is not cached.  It is called by
ceph_mdsc_build_path() via ceph_encode_encrypted_dname() while
create_request_message() holds mdsc->mutex, but the thread that
instantiates the inode may need mdsc->mutex to finish.

Use ceph_find_inode_nowait() instead.  If the inode is not cached, e.g.
because it is an ancestor of the mount root, keep the raw name like
before: the new, unfilled inode that ceph_get_inode() returned had no
encryption key and was not marked encrypted.  The callers no longer
need to discard a new inode.

Reject reserved inode numbers before the lookup, as ceph_get_inode()
did; ceph_find_inode_nowait() returns NULL for them.

Fixes: dd66df0053ef ("ceph: add support for encrypted snapshot names")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- reject reserved inode numbers before the lookup
---
 fs/ceph/crypto.c | 41 ++++++++++++++++++++++-------------------
 1 file changed, 22 insertions(+), 19 deletions(-)

diff --git a/fs/ceph/crypto.c b/fs/ceph/crypto.c
index 2ee893e1d508..12e3d7c99a8f 100644
--- a/fs/ceph/crypto.c
+++ b/fs/ceph/crypto.c
@@ -202,13 +202,15 @@ static struct inode *parse_longname(const struct inode *parent,
 	}
 
 	/* And finally the inode */
-	dir = ceph_find_inode(parent->i_sb, vino);
-	if (!dir) {
-		/* This can happen if we're not mounting cephfs on the root */
-		dir = ceph_get_inode(parent->i_sb, vino, NULL);
-		if (IS_ERR(dir))
-			doutc(cl, "can't find inode %s (_%s)\n", inode_number, str);
-	}
+	if (ceph_vino_is_reserved(vino))
+		return ERR_PTR(-EREMOTEIO);
+	/*
+	 * No waiting for I_NEW, we may hold mdsc->mutex.  NULL if it is
+	 * not cached, e.g. an ancestor of the mount root.
+	 */
+	dir = ceph_find_inode_nowait(parent->i_sb, vino);
+	if (!dir)
+		doutc(cl, "can't find inode %s (_%s)\n", inode_number, str);
 	return dir;
 }
 
@@ -228,6 +230,9 @@ int ceph_encode_encrypted_dname(struct inode *parent, char *buf, int elen)
 		dir = parse_longname(parent, p, &name_len);
 		if (IS_ERR(dir))
 			return PTR_ERR(dir);
+		/* not cached: keep the raw name, as without the key */
+		if (!dir)
+			return elen;
 		p++; /* skip initial '_' */
 		prefix_len = 1;
 	}
@@ -306,12 +311,8 @@ int ceph_encode_encrypted_dname(struct inode *parent, char *buf, int elen)
 
 out:
 	kfree(cryptbuf);
-	if (dir != parent) {
-		if ((inode_state_read_once(dir) & I_NEW))
-			discard_new_inode(dir);
-		else
-			iput(dir);
-	}
+	if (dir != parent)
+		iput(dir);
 	return elen;
 }
 
@@ -359,6 +360,12 @@ int ceph_fname_to_usr(const struct ceph_fname *fname, unsigned char *tname,
 		dir = parse_longname(dir, name, &name_len);
 		if (IS_ERR(dir))
 			return PTR_ERR(dir);
+		/* not cached: the raw name, as if not encrypted */
+		if (!dir) {
+			oname->name = fname->name;
+			oname->len = fname->name_len;
+			return 0;
+		}
 		name++; /* skip initial '_' */
 	}
 
@@ -448,12 +455,8 @@ int ceph_fname_to_usr(const struct ceph_fname *fname, unsigned char *tname,
 out:
 	fscrypt_fname_free_buffer(&_tname);
 out_inode:
-	if (dir != fname->dir) {
-		if ((inode_state_read_once(dir) & I_NEW))
-			discard_new_inode(dir);
-		else
-			iput(dir);
-	}
+	if (dir != fname->dir)
+		iput(dir);
 	return ret;
 }
 
-- 
2.53.0

