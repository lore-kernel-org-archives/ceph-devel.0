Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590561;
	b=u8TF5NpfeXK77knTJBN5sP5i/eB7NFjkzq8iKuhZ4bf9fBaANH2uC6/T2J+eWWi2nS5g
	 MLG9TfgwXn0/7ElWtYc9FlbYa9/DkLNdqjZW7k7JV4bC7q2UX+tD53dv5h1jEXJyqZQQ7
	 z1dPYWGiOnHP7OQy0upqbnTkHpDG4xEx8xU2k+W6eimsXAu1f9C2Lk1vy1DrM0L+6CREh
	 3csND9L+9Ba2xM9/CXZ7imuAcCfVfV90qmANQ73Mdeap6pjwMdULRpzgX9xi9OJYI1YGZ
	 Hik/Ld69HV0JNpICRFx/fV9de8LN8/iiCMBlv1uVI8DFsCl17DHB8auCzrDZbrdk/3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tek9UMR2KBSdqGcPpPbBki5rYFEflESpkUblXrncNAw=;
	b=djZjaL7zPyLIYCoo0fXUEhf3jN9KrmSeLQMJClCddcriXcSRpJCMsvWyNgtICo23PQ6w
	 5/IwFIlQJ4+bHzX/IPOp8pyBgeNIHjSQ3iEJNF6NiHp8kcHIvIyJPqLxoMa8z/FIG8sli
	 MCv/q75azIroL40E5blrQ02pGjWiKXR+IFE1aIMw7fjoN8KuacBNvfsGzM9RNRTJnQzHB
	 FEcTaZGiEGR2gURMHYTYNUka1WF5O5Cc8d1h4r5kaLnUxkcctKUAEfffcHf2pHT3hPWCK
	 yycT4gYKZU4uh41TsaIXTTs8We55hX1GEugbid4V31QLrobBuYsgR04qKM91+elP5cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AuEISW0P;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3829606A31F
	for <ceph-devel@vger.kernel.org>; Sun,  6 Dec 2026 20:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3829606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AuEISW0P
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38431138772so3799451eec.1
        for <ceph-devel@vger.kernel.org>; Sun, 06 Dec 2026 12:56:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796590560; x=1797195360; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tek9UMR2KBSdqGcPpPbBki5rYFEflESpkUblXrncNAw=;
        b=AuEISW0P5J3oB6cf4Tq5Gpud8T8NGok1zO34eUj8ZfICv4cbgR2g36E2smugg19vpg
         p37vhItymTXZ7ieYSe0bXDoX6jKjEVb8+FIHvf2lDgF0thplUzUODBEsh1dxWYkmNy2Y
         QWtSNZ9D7RLoQXAf1bAzbM4/jqNg35Q6bI6WXl7lRBOOa0HECuQmxKS322h4/VURlzgs
         CX2px8xK0xcASQ/PD5TNIzICSQaqXWAV/aDlpqQSRFscAW3uErrTritZDrZ1b4h5FYqi
         WIOy6GUY9cwLq5oFY9BtFPu7gI6kWj3hOMYsoM9qzaEgwDisG1TBCpp0kED4Cm5a47dT
         6Q9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590560; x=1797195360;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tek9UMR2KBSdqGcPpPbBki5rYFEflESpkUblXrncNAw=;
        b=kthqhA0pxRhhgiyCAnjsp7RTsGBzpX1+9im6Z/gHZ9SV8xY5BpcKWF+kcgbJXubUJ7
         kc6qLjuhrivkVdM+0ODGxVojhhgtdiUapVwPPcKhOb7VgHP3Z/BsO/wFmCAe+6kCeJow
         Y2eiuEQGD4YN5R8JExyk6g+y6cCZO0tciKc8I/vxueANX57nuI+38JmzJxlgsfmpNgMs
         uIYeI/mrKbk4x/T0OIXCKPI4s+MZre2v7lzZu+hM97IM2rzGWhq0CtlE2RmzJeERNNa8
         09zz6m1muxEmLOPDHhITnnBfKMJDaH4UuokmyWFjAff5DaOJ8p26QYnAaMz3qowKo0Ez
         UE5A==
X-Forwarded-Encrypted: i=1; AL+hErHT37GFMg0pUy9vy8YF0BelHAqL57pcF1l3qEltmmBbFdLsFIdjO/n2K5bXn9IkwYzVun36jbNqWmtz@vger.kernel.org
X-Gm-Message-State: AB4q+uHHAOHl8Ee8sjwfDdQrq8RWqif+P7ueI4tNrkfxgbDiJzh0MUdk
	wR2DODx4ZThtZjRcVZDIlHZpxIZBY9LEaXqfqHE/AJPTIqHOIl7DUokz
X-Gm-Gg: AZFdTZfWpwnrXoixiB7om8vIgI+cgSrfUXolP4kAtT5VpyGE/C2/HBp6/6qo8iv+6ZH
	TmnwS2X/CtJF1RwxeuP6DYtWTzg8GeDf4CYi3g67rrAijIy5QupYMwUnhz1seHf69kxdOfajhbE
	6Gi4uPmjsPoo9MGA8L5e1T+gebJ9SLSj4zgGSTmiookEHc4dxoZkq6WjEHGpyuD9Lidq+2WWpAR
	BHKjpObWSDzp/IPQGT79cYspy0I3ZfHh6Q8Y5uvBPvo/fHFUkJbg3fExNnjjOaHDNkYGZVcyW1z
	3sWCr/EyWkJlAt89u/NJWJrZ6hGCnTvGk7EUjKksCrwxlDclN5/JyRQL9vcbR9XsHLoLShKi2eq
	xkwxdZFCzrUP13XSNmWb2Lb11ltzeFPivb1yTWKU+34YxhrYFM8mZZAxS7B3cukTrMBGv5JwY2c
	N8hDG3S4e0VFOpl1PL3u5AjpXob2chGI3TcizlCCYmazroPrcL8SN0cGimQpzlgor4ZgwBVA8Cs
	w+GgB9BPhF/GLyb1ecM2Xm5nE8w4gZl7btdEpkMP8TKD3Z0B6eexkIUXm9HQvQCluXeYDDSL4AA
	2cMYcAt3wsHHKC9FeDXFdV1BtZ9qSTMOCjppQ4UL9g9mnV9QzxIgXokQlIMdcwJA7bYUoJSiAar
	n
X-Received: by 2002:a05:693c:821c:b0:387:2ecc:c5bc with SMTP id 5a478bee46e88-3875223f0d8mr9687312eec.41.1796590559867;
        Sun, 06 Dec 2026 12:55:59 -0800 (PST)
Received: from w2lab-server.tailc55e91.ts.net ([137.132.22.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm38011848eec.14.2026.12.06.12.55.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:55:59 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 3/4] ceph: match extra reply parser to request op and avoid dir_entries BUG_ON
Date: Mon,  7 Dec 2026 04:55:48 +0800
Message-ID: <20261206205549.1573571-4-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261206205549.1573571-1-zong.carry@gmail.com>
References: <20261206205549.1573571-1-zong.carry@gmail.com>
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

parse_reply_info_extra() dispatches to op-specific reply parsers based
solely on the server-supplied info->head->op instead of verifying that
it matches req->r_op.  If a malicious or corrupt MDS responds to a
non-readdir request (for example a GETATTR during mount) with
head->op set to CEPH_MDS_OP_READDIR or CEPH_MDS_OP_LSSNAP and a
non-empty extra blob, parse_reply_info_readdir() runs on a request that
never allocated info->dir_entries and immediately triggers
BUG_ON(!info->dir_entries).

Reproduced against an unpatched v7.4-rc5-gd14d00a5fea1 (KASAN) on
initial mount:

  kernel BUG at fs/ceph/mds_client.c:510!
  Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:parse_reply_info+0x20c6/0x2210
  Call Trace:
   mds_dispatch+0x1d08/0x77e0
   ceph_con_process_message+0x1f4/0x270
   ceph_con_v1_try_read+0x2b60/0x6000
   ceph_con_workfn+0xa21/0x1340

Verify that info->head->op matches req->r_op inside
parse_reply_info_extra() before parsing the extra payload (preserving
MDS replay replies that downgrade an empty-extra request such as MKDIR
to LOOKUP/GETATTR), and return -EIO instead of calling BUG_ON() if
info->dir_entries is NULL in parse_reply_info_readdir().

Tested against the reproducer on v7.4-rc5-gd14d00a5fea1.

An AI assistant was used to help draft this patch and changelog.

Fixes: 2f2dc053404f ("ceph: MDS client")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/ceph/mds_client.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index f8b011005296..943b8a7c2c99 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -507,7 +507,8 @@ static int parse_reply_info_readdir(void **p, void *end,
 	if (num == 0)
 		goto done;
 
-	BUG_ON(!info->dir_entries);
+	if (unlikely(!info->dir_entries))
+		goto bad;
 	if (num > info->dir_buf_size / sizeof(*info->dir_entries)) {
 		pr_err_client(cl, "dir contents are larger than expected\n");
 		goto bad;
@@ -851,6 +852,9 @@ static int parse_reply_info_extra(void **p, void *end,
 	struct ceph_mds_reply_info_parsed *info = &req->r_reply_info;
 	u32 op = le32_to_cpu(info->head->op);
 
+	if (op != req->r_op)
+		return -EIO;
+
 	if (op == CEPH_MDS_OP_GETFILELOCK)
 		return parse_reply_info_filelock(p, end, info, features);
 	else if (op == CEPH_MDS_OP_READDIR || op == CEPH_MDS_OP_LSSNAP)
-- 
2.49.0

