Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596745;
	b=JM9TNrtKWJQqD2SKVTG2wQvkb10kloHBERb1Sthnbhjv+stwyXZHzRbH3vjqJUjQU/Cj
	 q5clpRGTrn+Uxr0KCHKMVXx11b1mv3KyKKyjx23OMt7APPyhgz55pcubURey8oh5vCZSv
	 b09qOJy+N4OrkLald/4dSlVyTDOs9HG6A2cusPLbllROSaS3E8LxBRy4uUey+CHz2CCTv
	 XPWgFkTaKbJenUcNT3DvFxeG8fzltryUML8VRUmUq3rXday2f8B4tvBbHHpaogedp1ajn
	 sbj33s6mm4hEtovwKtnWHJgqkWX372hciVzXgk+BEfnqOEev8NgY5bKeFiMF/EtGfrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DQ5uEGf2faC91lrtAjEa/Bm/aY6JNYUdQ0abZdrr3Sc=;
	b=uBcvrgll0hqo1It6BvNUKKPemA9ADb1aJPgwiWvOmIy+UDv9e9uvkFcXVOJbmFS2+4Ms
	 64C1rwSbut2ZqpdXL1VkLvANosMCd4Ml64pmq9nG6GOiep1y8dmdyCLbCDFo81/cMK9QW
	 HV74ZNPxkLlQDL0lcotBhFe+iSdIPB08Ai4Gu3hH9fVdJVrqFGJzQyzFYynwp7eNl+H2z
	 D+gx3KOC3p8K738vo2Rb0PKeT2tsUvoU+bP3JBY61R3+MwLmjxpTMhHvZkwGC0cAn66l7
	 HVDE45WWrrnYfJawJr7wyhV51hmssoxg+uupw8+OH78Xtgtv9tVGOzRsKlmJMO/Nytg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ityf2kQz;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0C90606A680
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0C90606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ityf2kQz
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so14281965e9.1
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596743; x=1798201543; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DQ5uEGf2faC91lrtAjEa/Bm/aY6JNYUdQ0abZdrr3Sc=;
        b=ityf2kQzg1BOAN77ZCz/lHP7D1jQqexM+QFQS1qt1T9K8cUmsfHxIyqP+1GBWoWMfN
         bxgfoqEds9THDtZbz0957UEH853XJCrF38R/I0FDccXGINbkzrTrGgxHO06RhIXgLw50
         1NC1SE4oJkkZYzppQt/bdpVuR9mJT4zrJrMexaq6anfwkNe+8AZo9Y5C0aAKODkijt0/
         OzhO/4cS3Twy/LYmQeKVyOTddCdY7EVXCiiYemA1HHsXL5j8HWgCrbanheYhxyC+7hHL
         XhO/WhOqM1TU1GS1TIVYVVLRBLQm2VNVPkYxkp0KBRIom93Ah+9QpyRzrUXFiYRcJyJR
         rJrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596743; x=1798201543;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DQ5uEGf2faC91lrtAjEa/Bm/aY6JNYUdQ0abZdrr3Sc=;
        b=qTQQT2/UklpY702Af37eVsekc2u8hNFyVhQTJw43+/Aa1vwYBxBgltAjz/1bXYsifA
         x3/d5r747oMqc8sAScnAD3ua0QPtgBKDB6yCTad0QZoLlf14nSIhjYS4y8m98HGlLi2k
         q/B2+RkvOhKGHrcwhKTkOAcJ+lGWCMqGCdJk45CYe1/iv9Y7d2KLn7x+mv8CelWP7Grm
         Z+4NV91qZPMn6hLRXAzolf+XJxSMPq+kLIiY82AIWT7cZ2KR2VEUS+feuS6PvWgFpbBK
         VOcQGVyVT1amPQ5W0UeIGl/7fnFIHaF63FOTFpEyZNruEtCCa101+VG/fmHuUWutsoN4
         FGSA==
X-Forwarded-Encrypted: i=1; AL+hErEpNjynpIHUKHTIa2SH5KoAjtChzKwXhBmIMH0ZGSFLH2lOjBd5RTlCorwx8kfqmACiwk2BK5oBjjkT@vger.kernel.org
X-Gm-Message-State: AB4q+uEeKodMy+1plSE61MfNfIiauS6W1IHiEyIbCZuYQwCHFNLfGkPA
	Pf3kAifTFMbL2aAEOG5qgL5KNKGsefadQwDAMKlW0w52WZWgHba8rzo0wDLzO25Z2WSJWczSuQe
	zCvDCTds=
X-Gm-Gg: AZFdTZer5bfsdI9slHpoEd/6JD1vP3Xj+/LTjgGCZUhDkuMlB+wPtg7qWivFuXJRPA4
	pm3Z9Su2RNvRjVYbieTPmPbuLhtwplrhUcDHV3YYiqqGqSYDWq1G0IURNTDqUDY8DdIIcbr9caH
	Hm4//fovnwYqwXaFPybWue/5qZAP7+wJWLGhinePaSRAu/G5WBZZzWgFX7Q0zQQPw7saigPpKqH
	N/Gf7lWtWHeyB053mChuoWywpjv2aL8p26ZzqoYdBHWBIJaDwqbCqklF+6OFwwQYAokwZgR6prn
	Wn4WHB9HVyGwQ0uGoxD+i+yx//CEDBqviHQeXUOcuqBmkET8WuJGOlDpYztiOx8YKj4RC2irsaH
	Z4b/Q67Vh7Kw9+fbOKALDv8Df4t45+6fXTXBHkDTm9NfQRejPbu9JtpL89sAUxC64xTMclk4vrj
	aeai0Gl6b4cxQQhDqJR9l3LpsCTMZd7tklO7XuXif+CyUyjEE0MX5EL+vyQX5wMgY3GGoN5FnKL
	l5rULvVvIf0f5C6pjtsqNnYZ35CH9oVLY9aXfVYKracxdznCdCeaqHmPyKCOoT+OKyFKXF2vddY
	UMl4/jya74/XDofByLkkRpezOrbsenKluDS466Vee1d+QIskbUE7XhpRlDcbSk06RysgtCFGYMm
	9h7i0kalLdKllbiCemIdWIwyk10Oyo3GFAOEp51J1QT1YqwFMvGS20UERb/6wDDo0bhMUdfiUAg
	==
X-Received: by 2002:a05:600c:5247:b0:4bc:ae4:81f3 with SMTP id 5b1f17b1804b1-4bd9e0ec4bamr87523335e9.32.1797596743151;
        Fri, 18 Dec 2026 04:25:43 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:42 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 13/51] ceph: don't wait for the inode of a long snapshot name
Date: Fri, 18 Dec 2026 13:24:47 +0100
Message-ID: <20261218122526.3429257-14-max.kellermann@ionos.com>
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

Fixes: dd66df0053ef ("ceph: add support for encrypted snapshot names")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/crypto.c | 39 ++++++++++++++++++++-------------------
 1 file changed, 20 insertions(+), 19 deletions(-)

diff --git a/fs/ceph/crypto.c b/fs/ceph/crypto.c
index 2ee893e1d508..234275887f85 100644
--- a/fs/ceph/crypto.c
+++ b/fs/ceph/crypto.c
@@ -202,13 +202,13 @@ static struct inode *parse_longname(const struct inode *parent,
 	}
 
 	/* And finally the inode */
-	dir = ceph_find_inode(parent->i_sb, vino);
-	if (!dir) {
-		/* This can happen if we're not mounting cephfs on the root */
-		dir = ceph_get_inode(parent->i_sb, vino, NULL);
-		if (IS_ERR(dir))
-			doutc(cl, "can't find inode %s (_%s)\n", inode_number, str);
-	}
+	/*
+	 * No waiting for I_NEW, we may hold mdsc->mutex.  NULL if it is
+	 * not cached, e.g. an ancestor of the mount root.
+	 */
+	dir = ceph_find_inode_nowait(parent->i_sb, vino);
+	if (!dir)
+		doutc(cl, "can't find inode %s (_%s)\n", inode_number, str);
 	return dir;
 }
 
@@ -228,6 +228,9 @@ int ceph_encode_encrypted_dname(struct inode *parent, char *buf, int elen)
 		dir = parse_longname(parent, p, &name_len);
 		if (IS_ERR(dir))
 			return PTR_ERR(dir);
+		/* not cached: keep the raw name, as without the key */
+		if (!dir)
+			return elen;
 		p++; /* skip initial '_' */
 		prefix_len = 1;
 	}
@@ -306,12 +309,8 @@ int ceph_encode_encrypted_dname(struct inode *parent, char *buf, int elen)
 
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
 
@@ -359,6 +358,12 @@ int ceph_fname_to_usr(const struct ceph_fname *fname, unsigned char *tname,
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
 
@@ -448,12 +453,8 @@ int ceph_fname_to_usr(const struct ceph_fname *fname, unsigned char *tname,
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

