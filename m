Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797984707;
	b=SZ2S2Rx9FNiLDskTB/odwDc2/NsHaeutpgPK3dJoDbjt/68vQM0SwBrzPfmUUaBU9EnO
	 2trjt7NNt5RwbQ/Qqnmd10LztPO1x1b1lCBrdr1NhWVmynCAgsetgVgTNlZUd/DRs2ngc
	 sMDJ/8Oz+VnQb/JXBj1oNpWqt5kNEwmO9hHtRJbr7wLXFhWGIeOOPfisrjYxez9Gvt0Sp
	 d01bxS5fb/h+FLMZvinSzhCZBrRyn3ouh8tIc68mqNA8o/A6HMPlr1jV6n9ahscCCEnjv
	 cTnFYS2KLpn42pbAXWabjDUIF+jJZoCxT/OsPLjFaT19vp+SNFn9Dmc/g2KnCXuFhQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797984707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S6v8PnkanoBQqnt6nDxyK/srqz9pyoJUIX3lqgosHnc=;
	b=yD2PXeWyBpY+9AiMKN1V6bvj4zW1L23lh5jVxB7vqOGABSB8lhPxB5dp8vFvwJRmggk0
	 X278rtRJY5941fMWzX8G6zl6flW5GdIljQCVWN2oa8mk/Zdfn+CIsSpZP2PLPtfK563D9
	 Ppr7iGow3nF3K5t1nVsuEuB5R0pJnyWtiUQEBEOOqV8qLPrjCVcSdm6P+FHUp1fMCSIaV
	 yLBloSLxIiLkelJO2IuO4Q/G43UOD+vC079I9DvGoCy+1jecpXl4G7Z0pEngALuoKI/xs
	 OkBzhMYCbLRtkiHhJp9aKd+NFpnZPT8tK5x/7dS3zFOqC9LiDSuSBGTVbUC2YFvCS9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bBnG+0eI;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDE6C606A31A
	for <ceph-devel@vger.kernel.org>; Wed, 23 Dec 2026 00:11:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDE6C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bBnG+0eI
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d60183f9so1303732c88.1
        for <ceph-devel@vger.kernel.org>; Tue, 22 Dec 2026 16:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797984706; x=1798589506; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=S6v8PnkanoBQqnt6nDxyK/srqz9pyoJUIX3lqgosHnc=;
        b=bBnG+0eIQDnFDT3fDMh917Cue5/MuxE1p+h4aqB9e+3Ul9A2D7nnFDCQI24E0fBRSS
         vtqiJ3liDT1v3NWHcLNmWEK1MoeaD1Djba0lIlfY8KyP+ZoYeDG1VQDAwDjDkIA1a700
         nEngVlyWvxh2fKiC0aL8+TVSY0c7DZueiygjchu0swlutaEpOCLC1IxBNW+0qq26zdRF
         xo9MaVekGlFonNNJIyV6QdRSvl/1b1SHNyv11rY8ZddGFSQ9mQR5rlVl5BqEsBqaShHS
         00W02ZO0H45WV6/w9kj1ql4W5YhafL3g31GSxcqZKjYHhKwrLbYuOPkx5Gd3EidVqzLL
         6kGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797984706; x=1798589506;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S6v8PnkanoBQqnt6nDxyK/srqz9pyoJUIX3lqgosHnc=;
        b=vvAUmCKoDeB3AXvaWeMW3+hlfVvgyINqN8f0+FVrlKjhtB6wch/L3Q08c4jbQc1s9G
         JIK/JFMcZ9qZ6wR5dR9cvpNqhsuA6k68lxOucJFwm46uN4V86YtgUGmrA9EuA/K+yfY6
         NrY6qT5o93+b8nKuiwk/Qx3/WVnzGlEyJCRIM0BALqr82jMUlqWgHDIvma0cMa5swkov
         L4cNq36Qm5/dZ/ghQIvfbIwQsS2jSRplA6ybCvT8SN+VkqL4g+JyyrKks6exs0nlkBTu
         kO5Z8uKDzCx/ukf+XTUnym+Ye2cDg8VjYV1+iP+tkSPhBaJiRZ+akK0+9JoZGpwerZvE
         VCzQ==
X-Forwarded-Encrypted: i=1; AL+hErECnd/Vg9krNBWtxj2VNw/4E3RstJA4v8zPC6+L5kpBI1ln1BVpbBid8YI7gHIqKiBvhPioZVAOzqPw@vger.kernel.org
X-Gm-Message-State: AB4q+uFkFEBeJguqJAq0eh4qafFR32alW6rC+RRi8O8ECbrKgYXXpIwE
	VlnDVXCDpzs93zXMZ1Saxm8nnQG9mblmlKa939gy3oEOBbncaoWrKliE
X-Gm-Gg: AZFdTZcsZ+nchSG5ESigiWBzMw/RBv8lCsOz3AsXXA8DIxpTFVB/foLH30Homj2DlRF
	NvjScQ1tGpAVN8BFXAEKy87AWs1T1SlhbXUWW90QaX0RXvqTli7pcnZtfMVijQD0fJzeAFmUVdS
	KW4gcwCSeqZFy6WuBTwqt3l7KlNx+eHrtRm7kYUAf06s5a8EnmXFRul/TY3/btR04LUnuBKM9+i
	IdJSgPmZw14d0Nyw5DDK+HwV7u3euOpsCUXb0z3pKBJIYIU96d+5NjVBVhz1VXVV4FbUlAIX8yU
	7v1qQnjkj0TWde2euBkkiueYtVETiX4Y5qFqBj6I+gGNRNhAfDXrcPf5o3djT/EQO7ZWE9mZBpP
	UdNiUFOn6kEtjCyoGtQvEs0t4He0Nhrs9ROrpupGrozOLFJf8LGMRxrAMrbof3Iq7uammGCZxEn
	MLnnQxXokn4yLeUNCL5Kd06kADBcmQFf4ToFNbh9MRusWCmRkQ5T+LowZZd3fXuYH3nY9/kxaqP
	lxS5NkAxe48oVlPIzyuLnH8vmJ0+dND7m2WscYx2MsfOw1p8J1D9ykzoDKFTm0EhY0Lo/HpnCB3
	NuhoPlneFckxMqvg3oa97Za+a+96fueYNeX1mzq+Guoo635K86J23t5+m9TDA6ZVBL2zbCHxKlk
	=
X-Received: by 2002:a05:701b:4519:10b0:1b6:1eb8:cba6 with SMTP id a92af1059eb24-1c9b8186a4bmr3434620c88.15.1797984705780;
        Tue, 22 Dec 2026 16:11:45 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.220.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm40401994c88.8.2026.12.22.16.11.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:11:45 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH] ceph: reject empty MDS reply trace when is_dentry or is_target is set
Date: Wed, 23 Dec 2026 08:11:40 +0800
Message-ID: <20261223001140.1211223-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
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

parse_reply_info() decodes the trace length and only calls
parse_reply_info_trace() when len > 0.  If an MDS reply carries
len == 0 with head->is_dentry or head->is_target set,
parse_reply_info() returns 0 while leaving info->diri.in,
info->dirfrag, info->dlease, and info->targeti.in NULL.

Both flags then lead to a NULL pointer dereference when processing
the reply:

- With head->is_target set, handle_reply() dereferences
  rinfo->targeti.in->ino before calling ceph_fill_trace().

- With head->is_dentry set and head->is_target clear,
  ceph_fill_trace() calls ceph_get_reply_dir(), which returns
  req->r_parent when !rinfo->diri.in, and then passes &rinfo->diri
  to ceph_fill_inode(), which dereferences info->mode (offset 0x99).

Observed against an unpatched v7.4-rc7+ (0c96cc29d540, KASAN) kernel
on malformed MDS replies with a zero-length trace, first with
is_target set:

  KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
  RIP: 0010:mds_dispatch+0x3470/0x75c0
  Call Trace:
   ceph_con_process_message+0x1f9/0x270
   ceph_con_v1_try_read+0x2b43/0x6000
   ceph_con_workfn+0xa26/0x1340

and with is_dentry set and is_target clear:

  KASAN: null-ptr-deref in range [0x0000000000000098-0x000000000000009f]
  RIP: 0010:ceph_fill_inode+0x1c3/0x5610
  Call Trace:
   ceph_fill_trace+0x478/0x2f70
   mds_dispatch+0x1f5c/0x75c0
   ceph_con_process_message+0x1f9/0x270
   ceph_con_v1_try_read+0x2b43/0x6000
   ceph_con_workfn+0xa26/0x1340

Reject replies with len == 0 when info->head->is_dentry or
info->head->is_target is set by jumping to bad (-EIO).  Empty-trace
replies with both flags clear (such as error replies without a trace)
remain unaffected.

Compile-tested on ceph-client testing (52117d176e39) and
regression-tested against a CephFS cluster on v7.4-rc5+ (d14d00a5fea1)
with normal file operations and empty-trace error replies (ENOENT,
ENOTEMPTY, ENODATA).

Fixes: 2f2dc053404f ("ceph: MDS client")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/ceph/mds_client.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 3a208ac..1733015 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -905,6 +905,8 @@ static int parse_reply_info(struct ceph_mds_session *s, struct ceph_msg *msg,
 					     s->s_mdsc);
 		if (err < 0)
 			goto out_bad;
+	} else if (info->head->is_dentry || info->head->is_target) {
+		goto bad;
 	}
 
 	/* extra */

base-commit: 52117d176e394dade7c2ef9d39db3d623f0d92cc
-- 
2.49.0

