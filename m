Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839558;
	b=ydfCxvg6aoZNIRVpgN2WkM5KFgbf29+i48y883HrYKDfSQgkdngEivrsJSSzSFht+3wG
	 q2pdg+f2Up4fcqPDvVoMVZVxXKCvYwMsJ1yR2D0zqMZQ5CTb6yeM6GAuC28uU6BQWRX9r
	 DcN8GwZGvmTT49i0zSu7sFeLsYzq463uoNVZmawIqVHOOgzTYi4bMjrlMA1VOG+61EBBM
	 Z+80dfak726mYOSXLb4gyO5ssuJ9ud7wvqwyAFaNvJGwWjq9FgwRF448Jq5AtyRdKEetF
	 TL9OyMv4SbYf37Z/LL/1lxBD34TgxofRSl2AMgDKFr0GHVo0Gt5dCKAocq1/IOITs6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AIujpEJNxRdorNKXNisiuLFsHQibnx3OZVnW1gogg8Y=;
	b=2rlRaMr09HdvfxP1t25SSEC6sGqwCDWym1GvjLXeVtK7FcrVhPK+ZzAEP2dGUFwtfP2P
	 juhYkbzLHLt1tesQGvaMWo6WHIV73kllbFVcRINS3dhPLvrCR3N4csuDQD2ixY/q2cNzC
	 cqzesHQM768wV88DxYX2Xf386SZ/6zpTpUKCBzbiNCdXk9ZEjjZup+vF+Uos5JzBU8wm9
	 5IWu4BDjbWBQDrLdKK+HSF7434tGWlulP1ZNiap6SIbjySpN67b76XdL1S1OFPV3NFeOq
	 W7p67Wit8e9U111MhusDdc5AUPyms10t6cpocxF95HB8+HoDk5vOsekZXyNs8bKfFKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=gxjvv8Gl;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D71760A6F6F
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D71760A6F6F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=gxjvv8Gl
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd84544573so28692265e9.0
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839556; x=1798444356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AIujpEJNxRdorNKXNisiuLFsHQibnx3OZVnW1gogg8Y=;
        b=gxjvv8GlcwJ6xgPn3CQ1cZ1nludMOrGgHQow7cwjeKg7fbL8OHrIefnIv5qsXNrc2z
         xcnnNsFMwXHlkf5h9MVgA60eT03KQKb59il6l0aFpx8fxMGpa+LjlfVkZP41WaS4NYcn
         APKP/FAZyMTWircELP5OEwAdek1ziz91o8Q1ku9U2u+Un5yCa2f3iSXDRbPL34Dy5vEx
         Gn83HeB3GGFOdA2Erd0xnOueV+/t0zGOac00Z/obaGHD/mkOpTTn/IVyqziYcpFtXSEo
         cFuekaOSeslDYjv69VhJcEY5W34QIiGlqt7P1gIuaeXfqjPNLsmLzfIoDTHGVw3lOCgC
         tl0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839556; x=1798444356;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AIujpEJNxRdorNKXNisiuLFsHQibnx3OZVnW1gogg8Y=;
        b=B2cz7OPmG/tlVioMW1ZpCmgOMmV4Wkr1nMyd5sJRNUXVWCDe6hwUNCpr7Jh9mawMVh
         6DNTPmGHba3dmdrvHB6uVKJ+x3KPR2paFlu8RFYfx3vkKqT/9PG1c10FUtsQGm8jR8F/
         Ek1d+gufk3p9Ty9g75hXn0EQH0Mmrjifa8Tlv2radIjAPL0sSPCuKeovtAk8NAeB8kG2
         oIOkAwNr19lzprhuUfCuoV1K+7NZASvd9WhemoftyKyHzP90nH1DiOXAMEQY8mVSDKjD
         QQzSCx/ryegpRbN3TkRvJGXOF10h3/vgNwctPwiQI2Y/h3FOhZQOmjmqXFY3Di2+whQ+
         Q+PQ==
X-Forwarded-Encrypted: i=1; AL+hErFDkPnTHOhj5yZRWFVyEw/QO85HstwbxyTk9wRdJC/wAswCcIThMgmNM7tI9PRfDCwaz4UreTiKnBxV@vger.kernel.org
X-Gm-Message-State: AB4q+uFssJkAvVsyMeb6KWNwh51t1wC5FbJ4praLnhpLKmP2BIz7RWP9
	vdlJQlBVYrNt36/6Stb+hXFaF86cNVweRlR27Bqsa6vIjZcQyIi5m1AzTUS/oaUqtPQ=
X-Gm-Gg: AZFdTZcAv2pgkVjdYh0lbp5949AHuWZz5VsxK5NfgADXeyui1idLvO4Sm1yQPU47OHf
	PgufUBk3rcH/cKBKNC2sJZwik+cAItTetfDs4Fh9Zdua/CxwtNve1CIysPIHnp4NgOnE7uvEBeh
	67w1PpERyCiIzo6XT6d5nHo4M+zbhGExZnR2S/kC3+0tywXyBOcxlq5ggSgdOjDcq1QVlMV0ZDN
	XIC0JMqTObD9YvL8u7/jnq2pTBsMoTM3iZWoCbY9Cb1UB6AmH3LkNgmscQM9xpClA/TX4QylnZ7
	Wu5JugLGgUAhXJjyq3dscPsBqyyEbviB+/zQEOGZD6jz1JOgnBpjnsudCIea4Pnb8HDq4aXHSgL
	KfapgkopN6/H2wP0XwBGh+EJemICT2ddiBrrofAaG/2/TfKg0+pNw7k/NGsEHAYVI4PgYeenNBK
	Xp/Z6nwPjGcR1t661KPjcQ8XP25DYy8zevArQLz/J2lR4F80/Niw9zNk3+/5qN4sGcKFOtF1ZvP
	so7i06U+cOsE9QlZeMkc0CPa96KxPQX3aHVnp47ysD55lbpW0HrfaWjR5AvXDg+rcgf5UTZgeMC
	5kqqfZiaNloyijGlhjlWRG5guGyWSfOea7Nh9kmog00mA6xEfXZ5rrBIG8xw018CJN/XUo1kACb
	kr3/r4+DrZNITZfpLuX1LqLIDkhGUh+wPo5HXN1N/LPDdkuneaQ==
X-Received: by 2002:a05:600c:198c:b0:4bd:828c:22f3 with SMTP id 5b1f17b1804b1-4bdb2568cd6mr109355255e9.22.1797839556495;
        Sun, 20 Dec 2026 23:52:36 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:36 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 15/64] ceph: continue a readdir with the name the MDS sent
Date: Mon, 21 Dec 2026 08:51:20 +0100
Message-ID: <20261221075220.308494-16-max.kellermann@ionos.com>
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

ceph_readdir() continues a listing after the last name of the previous
reply, which note_last_dentry() saves as decrypted, and
ceph_encode_encrypted_dname() encrypts again.  The result differs from
the name the MDS sent if the encryption key was added or removed in
between, or, for a long snapshot name, if the inode it names was not
available (e.g. still I_NEW) when the reply was decrypted but is now.
The MDS can't find the name then, and the listing starts over.

Save the name of the last entry of a reply as the MDS sent it, before
it is decrypted in place, and send it back unchanged.  A name that
__dcache_readdir() saves from the dcache is still encrypted before it
is sent, unless it is a no-key name, which is encrypted already.

Fixes: af9ffa6df7e3 ("ceph: add support to readdir for encrypted names")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/dir.c        | 27 +++++++++++++++++++--------
 fs/ceph/mds_client.c | 11 +++++++++++
 fs/ceph/mds_client.h |  3 +++
 fs/ceph/super.h      |  1 +
 4 files changed, 34 insertions(+), 8 deletions(-)

diff --git a/fs/ceph/dir.c b/fs/ceph/dir.c
index 232e9089543a..d7cf21623d8b 100644
--- a/fs/ceph/dir.c
+++ b/fs/ceph/dir.c
@@ -112,7 +112,7 @@ static int fpos_cmp(loff_t l, loff_t r)
 static int note_last_dentry(struct ceph_fs_client *fsc,
 			    struct ceph_dir_file_info *dfi,
 			    const char *name,
-		            int len, unsigned next_offset)
+			    int len, unsigned int next_offset, bool wire)
 {
 	char *buf = kmalloc(len+1, GFP_KERNEL);
 	if (!buf)
@@ -121,6 +121,7 @@ static int note_last_dentry(struct ceph_fs_client *fsc,
 	dfi->last_name = buf;
 	memcpy(dfi->last_name, name, len);
 	dfi->last_name[len] = 0;
+	dfi->last_name_wire = wire;
 	dfi->next_offset = next_offset;
 	doutc(fsc->client, "'%s'\n", dfi->last_name);
 	return 0;
@@ -287,11 +288,16 @@ static int __dcache_readdir(struct file *file,  struct dir_context *ctx,
 out:
 	ceph_readdir_cache_release(&cache_ctl);
 	if (last) {
+		bool nokey;
 		int ret;
 		di = ceph_dentry(last);
+		/* a no-key name is encrypted already */
+		spin_lock(&last->d_lock);
+		nokey = last->d_flags & DCACHE_NOKEY_NAME;
+		spin_unlock(&last->d_lock);
 		ret = note_last_dentry(fsc, dfi, last->d_name.name,
 				       last->d_name.len,
-				       fpos_off(di->offset) + 1);
+				       fpos_off(di->offset) + 1, nokey);
 		if (ret < 0)
 			err = ret;
 		dput(last);
@@ -436,10 +442,14 @@ static int ceph_readdir(struct file *file, struct dir_context *ctx)
 			}
 			memcpy(req->r_path2, dfi->last_name, len);
 
-			err = ceph_encode_encrypted_dname(inode, req->r_path2, len);
-			if (err < 0) {
-				ceph_mdsc_put_request(req);
-				return err;
+			/* a decrypted name from the dcache? */
+			if (!dfi->last_name_wire) {
+				err = ceph_encode_encrypted_dname(inode,
+						req->r_path2, len);
+				if (err < 0) {
+					ceph_mdsc_put_request(req);
+					return err;
+				}
 			}
 		} else if (is_hash_order(ctx->pos)) {
 			req->r_args.readdir.offset_hash =
@@ -515,8 +525,9 @@ static int ceph_readdir(struct file *file, struct dir_context *ctx)
 					rinfo->dir_entries + (rinfo->dir_nr-1);
 			unsigned next_offset = req->r_reply_info.dir_end ?
 					2 : (fpos_off(rde->offset) + 1);
-			err = note_last_dentry(fsc, dfi, rde->name,
-					       rde->name_len, next_offset);
+			err = note_last_dentry(fsc, dfi, rinfo->dir_last_name,
+					       rinfo->dir_last_name_len,
+					       next_offset, true);
 			if (err) {
 				ceph_mdsc_put_request(dfi->last_readdir);
 				dfi->last_readdir = NULL;
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index d9c1544c498a..489cdc3d1ad6 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -539,6 +539,16 @@ static int parse_reply_info_readdir(void **p, void *end,
 		*p += _name_len;
 		doutc(cl, "parsed dir dname '%.*s'\n", _name_len, _name);
 
+		/* before it is decrypted in place */
+		if (i == info->dir_nr - 1) {
+			info->dir_last_name = kmemdup(_name, _name_len, GFP_NOFS);
+			if (!info->dir_last_name) {
+				err = -ENOMEM;
+				goto out_bad;
+			}
+			info->dir_last_name_len = _name_len;
+		}
+
 		if (info->hash_order)
 			rde->raw_hash = ceph_str_hash(ci->i_dir_layout.dl_dir_hash,
 						      _name, _name_len);
@@ -945,6 +955,7 @@ static void destroy_reply_info(struct ceph_mds_reply_info_parsed *info)
 	if (!info->dir_entries)
 		return;
 
+	kfree(info->dir_last_name);
 	for (i = 0; i < info->dir_nr; i++) {
 		struct ceph_mds_reply_dir_entry *rde = info->dir_entries + i;
 
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index 030238d3e62e..4a59f11e3806 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -218,6 +218,9 @@ struct ceph_mds_reply_info_parsed {
 			bool			      hash_order;
 			bool			      offset_hash;
 			struct ceph_mds_reply_dir_entry  *dir_entries;
+			/* last name as sent, to continue the listing */
+			char			      *dir_last_name;
+			u32			      dir_last_name_len;
 		};
 
 		/* for create results */
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index ae38cb22f29f..fa99b0c2ff20 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -1013,6 +1013,7 @@ struct ceph_dir_file_info {
 	/* readdir: position within a frag */
 	unsigned next_offset;  /* offset of next chunk (last_name's + 1) */
 	char *last_name;       /* last entry in previous chunk */
+	bool last_name_wire;   /* last_name is encrypted (or plain) already */
 	long long dir_release_count;
 	long long dir_ordered_count;
 	int readdir_cache_idx;
-- 
2.53.0

