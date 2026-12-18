Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596750;
	b=g/bD0o8GzD9zLUMRf1lB+DEBbalNctq9WPAA1KT90eT8WpPC3APf+nWJfspNZ489Lzo5
	 Y8VnDGMHntypmFy5AexBLkf0dIzh2CGwEMivFVdQX9Ri8hOSPVetXhW2lRhiaSzUL/Rx1
	 a8CxKa/Sn4OgLI36tz/qikn/Ny/q6JdGtCx+EILUhWczX+OOQRV4SB155KYVJFpMyocTD
	 8ku7PxvpQElT8mOT/imxKL/+V0UgvyVBtKeqJ4Iwqxk/dc3p+E3Lz9VbbQpFIG3qtb4ZY
	 J3T4rluMP0Emc7aIX6Q8Q5Blo9F0QwUVToiGL5anOTxlCkPA1sE9MPEHnclokE813Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JGIrh5bOtwOzFaxBIKuleDY11/yMibn44Vq19n2Laxk=;
	b=BHCXCzFWy6WPjo9Ir/O3wqjgCMKhjP7EDU3EXRmn9AIPoKnMSnXvhHBJCtGRGbtxw3Sg
	 wguR1sPFdDsYelpCEtGLuVxzH+BG9Mk4W+hXXkpMnKyXDo89QRuVwHK5/3ikbOBLPP+NS
	 HPH3OkJnzom6meCjVpjI/kq+ykpoRp9LpwSLiM4d32KdL4dg5zNX2+Pp6nqWgB9Bo2uhh
	 QU1JA0DtQEn2zjojiHG/QnyEqn3N0p9N49zi1mlVprB4R/obwsjvVItrz3msxQoXgHhWD
	 9Vaem9x/Hdb/EwDOrz5Wbp1X5Zf982YhNwY2BlgY2aXte6nN9ApueyjuVqljBbN8/3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bPgYVs91;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E5F60A262B
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40E5F60A262B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bPgYVs91
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so13877035e9.3
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596749; x=1798201549; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JGIrh5bOtwOzFaxBIKuleDY11/yMibn44Vq19n2Laxk=;
        b=bPgYVs91OJagH7b+xFWvs6Cy1M/V21DObNDJ37K/WoAhv7j6Tv1pouyOHNiLOKgSsa
         7XC5u3O2hNaJd2HiLxyR+uuJiiQM+9axCAi6JdHUJEvlMgKLgKM7Lr7tqGgF3EBF7IWu
         Xv+pA7UbKTBG95q4WWWcbmiNz4mE9RAagrUw8YOcrOnWSCqi/55wrvkv7EKdhULBF0Ij
         MaX0T54tXSK8Erb5MamdtrY5dCyhEqm9hRvggJ/RfySWMsoKNGyapC+mNGNB9sSNuVoV
         EClwFqbeG2tcy4uZULCHYX2SvAWbju2ObwSW3zP3peHVhzxPX3jFU4nt0bmt4nCxuK++
         f9xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596749; x=1798201549;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JGIrh5bOtwOzFaxBIKuleDY11/yMibn44Vq19n2Laxk=;
        b=lWAYAQIHD7rgmsO+XcX4oP/HILqbDKtdSp6bBOUHt2hEOilHRpsZOE75+ZxIhV6Wh8
         8uqKuNmjYoTz7ETAb1tFQZzx++reS46vufeb9nhr+STGKGvjxwp4YrIR2mimrmT0lqeA
         XhW8/TVS/3RgbtWqspPft5WsqC3zHzWU7XHCbuf7A4ZwJ7vlGosYb8YkefJB3SIdxVv1
         R2XNUxbqQsZexyKKpcCBfvzloWEXVXyKVkOSy1AuuH9GmaLh0cbtSIuqp2sz7+RHJy3T
         YE/SkUNGWlBr0fBTadGLirty5w5DfjO4yW5qqEbgUg/PfLjCKU8sduTzS6fY+/KGVYoI
         31gw==
X-Forwarded-Encrypted: i=1; AL+hErHhl/oIBx11+mqjfeYYTaYJfUL8XUuiFc8Fj1DBjFFkHQrMZqaREbdbcSIJpp5AbmvfvQ+Dssceok4S@vger.kernel.org
X-Gm-Message-State: AB4q+uHhcNm/C5q1TsLgfjVHCQXCHxVcz6FwpL57ANdv4FMLLZXur6ej
	X1/EmVyhqcUVpEpmxMrtLdxsi5wFT0ILBVOxRJV/8EPPNgKz2nTt03ZoOMcAHckCVUQ=
X-Gm-Gg: AZFdTZe3jw2cFFEz1XWQ6j76590BwMTKl0AMcJSp9O6P1e9oK9ITdynjp76dS3LG0DI
	jMEM/ZLi4Oy2iUj1zwYRaHTR+HNmfx/tWCM3yF0DY0UWO6f60QnOcM+wlEus0GSY/CD5bcq5+ZF
	qbZ52x1kilgQc3nWHvYVoIuGA7AJEkI2TJVDU4QPiEGepA0XtBFRW/OEdpOKNMdZxL/TGoWZiJQ
	YhUpO27D9TvenvoSxPMsUdoA0UK/ymkNiU6L5FQdnD3Y6oo3OqO1YHMhxY5km9T8HCIWtR6dmA8
	9KNHuxexz/aXi1WwWtCN/K4rKa141lyaVGLa3dA1BOkgwuU7fXAqJgbLli42qEhtxKukJWFhA59
	GQoNywdURjtlxlrgevp8YjCB/M0ANqcR0U3N7auTOoBaQr2HTi2o4YxTEJJ+g1AeuqujmLGpkkT
	SVGaACOd2liTijFJdNzzQZWJLHDMeVMKWG5yGu4QTR4F80knD1T58P7CkHeNLR0r97su1KCssF4
	sDHzXSzW09493SaE5cAfdpYZTqv29/3nlmN09bh+R9PMIwua+Ml//Rqnrc1rY5NwMEjkR7OniOw
	3DDdsGY1p4N+992h+K8t3A3yeuvo/jvsD/BogPqW+oou6azVDfORjE8q9FCurBQGl4gD2+6gib1
	WQcdvpTxPVPu9h2hWmttYCRC09ORfr3MQZnXwWxRr5fNW9hJWJyc=
X-Received: by 2002:a05:600c:4ecd:b0:4bc:1dce:fa57 with SMTP id 5b1f17b1804b1-4bd9e0eeb4emr93237945e9.35.1797596748773;
        Fri, 18 Dec 2026 04:25:48 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:48 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 21/51] ceph: don't export caps when the client is fenced
Date: Fri, 18 Dec 2026 13:24:55 +0100
Message-ID: <20261218122526.3429257-22-max.kellermann@ionos.com>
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

handle_cap_export() looks up the export target session and only then
takes both session mutexes.  If the client gets fenced in between,
ceph_mdsc_close_sessions() may tear the target session down and remove
its caps, but the placeholder cap is added to it anyway, and the source
cap is removed.  The cap does not pin the session, which may be freed
while the cap still points to it.  If the client is already fenced,
opening the target session fails, which triggers a warning, and the
source cap is removed as well.

Give up if the client is fenced, both after taking the session mutexes
and if opening the target session fails: the teardown removes the caps.
Also give up after a forced unmount, which replaces
CEPH_MOUNT_FENCE_IO with CEPH_MOUNT_SHUTDOWN.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v5:
- move the helper to super.h for the reconnect checks
---
 fs/ceph/caps.c  |  8 ++++++++
 fs/ceph/super.h | 11 +++++++++++
 2 files changed, 19 insertions(+)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 2302cef28c70..7519fdf7e2a7 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -4592,7 +4592,15 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 			mutex_lock_nested(&session->s_mutex,
 					  SINGLE_DEPTH_NESTING);
 		}
+		if (ceph_sessions_torn_down(mdsc->fsc)) {
+			mutex_unlock(&session->s_mutex);
+			mutex_unlock(&tsession->s_mutex);
+			ceph_put_mds_session(tsession);
+			return;
+		}
 		new_cap = ceph_get_cap(mdsc, NULL);
+	} else if (ceph_sessions_torn_down(mdsc->fsc)) {
+		return;
 	} else {
 		WARN_ON(1);
 		tsession = NULL;
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index a7f8af3674cb..499197d5cbbe 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -1286,6 +1286,17 @@ static inline bool ceph_inode_is_shutdown(const struct inode *inode)
 	return (flags & CEPH_I_SHUTDOWN) || state >= CEPH_MOUNT_SHUTDOWN;
 }
 
+/*
+ * The client is fenced or force unmounted: the teardown of the sessions
+ * removes all caps.
+ */
+static inline bool ceph_sessions_torn_down(struct ceph_fs_client *fsc)
+{
+	int state = READ_ONCE(fsc->mount_state);
+
+	return state == CEPH_MOUNT_FENCE_IO || state == CEPH_MOUNT_SHUTDOWN;
+}
+
 /* xattr.c */
 int __ceph_setxattr(struct inode *, const char *, const void *, size_t, int);
 int ceph_do_getvxattr(struct inode *inode, const char *name, void *value, size_t size);
-- 
2.53.0

