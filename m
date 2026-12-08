Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725772;
	b=t+dCjXmgVWgZNjjdxQ0nei5fjg8LelbYCilbPYHaoDwcQZ23VA46U3B6rFT+kZpKw1VE
	 +ylGRc0+o8Ebk4NXCXSb01ogkqjEeVy5WWkWjTvO4LlJVpMd/tNXvyJS4yyWvGsuoCbS6
	 4mJ/KRuFg8kQ6m7sJm4wpdrF5HdCI/AYK8kueMSVD6a4Uav/Le2qqydCePeSQxTmLPf2/
	 ZpUe25yrH04FpOC+aA5+RllapGk1K/RsqZz4nHk/vMNmhMNkYUC59UiEy2W3hqfNZ4sxf
	 oXrJnr+XnJAdEvjBYPXuJEBIduKTUoJevIcLbQqm6OMWh5zfSz8bpskgHU6vIghXAhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vKY6KNVVmt9KYI5+r23VxOMn3f+gefe8ftHqfnRYbFE=;
	b=rfK9pIx+kSEzpLK7GdEzQnJ7uSNn4jCQTzLoCxcptYqe0aophjnOAlbuikYwkDcRHg9L
	 38QdKpmNXzi77n7OCC2kOdEJZ7PtmuAKbe8WtafcldGzf3dYjBn0vaJSLFgQhs9KoeEri
	 N21bkamzKBuqFbGrFtwr5mHbVmpF0wcQqnlLN+fX5gA986E7gujXz24hLFBAXmuFB4cuw
	 Fp+lqAVOHmisKecHYvItY//azetqodYPEc8ZsxIsmCLJ4Mi4m+jsziZ0yuVVPshglJ8MK
	 e5+hW7rxsElRH0M3ISoXYXQEBYmSUPBK2XkRQyF+zp0NrZxNYf1c6WUu404I/95lK7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iVewgT//";
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E23606A685
	for <ceph-devel@vger.kernel.org>; Tue,  8 Dec 2026 10:29:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2E23606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iVewgT//
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so880236a12.2
        for <ceph-devel@vger.kernel.org>; Tue, 08 Dec 2026 02:29:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796725764; x=1797330564; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vKY6KNVVmt9KYI5+r23VxOMn3f+gefe8ftHqfnRYbFE=;
        b=iVewgT//6WLKdyE1b5WtD+EQon1xM+wF0ySUEPYpyvSyH/avQP7AriBBBQCO5mYQJX
         XYO1XsiLvK/b82FKax9k0mHPQSTqC7wF8nvjVJt4RXPW90hoRcDYbRRkehNkrsiC2u9M
         K3pX4pHUjZc0b+cRllcRERJoSAZTiuuaXDXrcxp9zREJ5KPpndeRDPk+yfwCBo19Hr9G
         xI/dQIxac3WwtcS0zTiMu0BFPD8sLPIF7Er442ZRDctXi9WMkf/cn5nQgKJhLMEvx6XL
         9f8YmGFaxRTQuvd1niu9S5T2DzbNJxLxn0JC8uykCsg1+EtCZB3TO2AQYoQ1FWN8zhh4
         aF8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725764; x=1797330564;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vKY6KNVVmt9KYI5+r23VxOMn3f+gefe8ftHqfnRYbFE=;
        b=ASPiGTXgldNrGCy9xhSYY8bSYY6BG3X5Kf/Drs1zxdcfHw8jRNcalnjPZera5KfkJG
         raOTfSjTebGNHwnC+i6N2I1DZm4Heso7C04bQeCOUtxoG43tJjSSvRu+B0tyFop1WKyw
         xuf4zwTNoc8p/nUkR1T3XYKPOe4Ef4rjjw7Rb1p3cojcwIoP9AIQTi1UOcs3JJxNCAAh
         J7yZhfTdCL4lVVIrZSrpKO6WPXcJUbUkQ0QnD724nFwTPQqtqRXdMfNejvmUkdnY0kZF
         w2B33mDWMTivKbH/ANHFF/MQwaz6TUHqRtvrIjItK/Qs5KJvmdylgTUP26hu9h0rVnAs
         QE3w==
X-Forwarded-Encrypted: i=1; AL+hErHlc+LNu3vfbmMytJB82EuH5HI/oDoMe48tX4+dk8E3vVb0NdKwCK9kNEPN/PfpGP79Gmcq4SmDDNUn@vger.kernel.org
X-Gm-Message-State: APuU4Z8TG8ZIwOdkWhcZuMlP/QFGb9n5DOyeKf8/NI0Fzr0cpCI9peY3
	bA1S+DnoZ0JQpPedxhaMR1alXBqbGxMQ3LEAyO4eka4Aw5sqXWwbW/+FpuOucw7s
X-Gm-Gg: AZFdTZc/gN1+UkOjUQ2CRHre+UpDfoBSGvZU5paiNTyXgycBEcWbu5AalUHbaEZfYDN
	Z8/kNr8M68dg55q5OdDMykc65QfG7xt38mN/++Z1SuZUrcqqUsruBMn12iT4GoKDO/jHYQA7SNV
	bG6UELPr3noBskv7eoQbwx+RLh3rWy4w8xb58Yg6N0ZDfwhu/qiH2VL4VZiKLo2id4y9XMXXaJ7
	yEm7M9dR67TOZ9exED/8lQkT6M6u4bGS4acGPL/GUwsx2RNSbvbLeLOZkmA7V2hNq8Dz9nf6zOv
	7sOco1X2Bovf7W1Ms9TwwNn4azaWNIvs7ZV0BhNwxZYqKkBeSPzS5PrJ2jLMxxjcYKycEbwQwvQ
	c5tbPa/u+CNVY1vGBhsSHswZyhykutFPPDvI9WezCUkTv2RDVb3ghheLEMLkSIB01URxhxY+Lc0
	RucNguuT5q3vV/04XO/vYKPpKmndG2m+MtBky+Us/F3i0PHluStk1QswkdcMuV4KY0fuuOK5CB6
	b5CFN45OsExDCYG9/ZW/sDVjhcAmz6UiaZtvYZrJ/Jndd8vbpWXMwT0luW9WMFsH1pB0hLYZcAn
	I0w8ak1+mWY/sGao/Hg1nfgrWzUXpMY1eEpc5E2aV++8TbJrsqCsXXc=
X-Received: by 2002:a05:6a20:9f96:b0:40a:4ea9:1012 with SMTP id adf61e73a8af0-41561b2abf2mr13604853637.32.1796725764144;
        Tue, 08 Dec 2026 02:29:24 -0800 (PST)
Received: from w2lab-server.tailc55e91.ts.net ([137.132.22.254])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce123564cc0sm6678951a12.10.2026.12.08.02.29.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:29:23 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH v2 0/4] ceph: harden MDS reply and cap handling against malformed frames
Date: Tue,  8 Dec 2026 18:29:15 +0800
Message-ID: <20261208102919.1635404-1-zong.carry@gmail.com>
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

This series hardens the CephFS client against malformed or unexpected
MDS replies and cap messages instead of hitting kernel BUG_ON()s or
WARN_ONCE() (fatal under panic_on_warn):

  1. Reject mismatched or self-parented directory inodes in
     ceph_fill_trace() (checking !CEPH_MDS_R_ABORTED before rejecting a
     locked parent mismatch), convert the WARN_ONCE() in
     ceph_get_reply_dir() to pr_warn_ratelimited_client() so unlocked
     mismatched replies no longer trip a WARN there, unlock newly
     instantiated parent directory inodes, and fail cleanly with -EIO
     (using iget_failed() only on still-I_NEW inodes in
     ceph_fill_trace() and handle_reply()).
  2. Reject LOOKUPNAME replies that carry no target inode with -EIO
     instead of hitting BUG_ON(!rinfo->head->is_target).
  3. Match the extra reply parser dispatch in parse_reply_info_extra()
     to req->r_op (while preserving empty-extra MDS trace/extra replay)
     instead of dispatching purely on head->op and hitting
     BUG_ON(!dir_entries).
  4. Enforce CEPH_CAP_PIN (with a rate-limited warning) on incoming
     cap updates in handle_cap_grant() and ceph_add_cap() instead of
     crashing in __prep_cap() with BUG_ON((retain & CEPH_CAP_PIN) == 0).

Changes in v2 (thanks to Xiubo Li's review and testing):
  - Patch 1: Replace WARN_ONCE() in ceph_get_reply_dir() with
    pr_warn_ratelimited_client() so unlocked mismatched replies no
    longer trip a WARN there; clarify in the changelog that the second
    dvino check is defence in depth and why iget_failed() is used over
    discard_new_inode().
  - Patch 2: Note in the changelog that the !parent -ESTALE branch is
    defence in depth once patch 1 rejects mismatched locked parents.
  - Patch 3: Add a comment above op != req->r_op in
    parse_reply_info_extra() and document in the changelog why this
    check must remain there to preserve empty-extra MDS replay, and
    note !info->dir_entries as defence in depth.
  - Patch 4: Unchanged from v1.

v1: https://lore.kernel.org/r/20261206205549.1573571-1-zong.carry@gmail.com

Each patch was assisted by an AI coding assistant in root-cause
analysis and patch drafting, and has been reviewed and verified by the
submitter. Original v1 reproducers for patches 1, 3, and 4 passed on
v7.4-rc5+ (d14d00a5fea1) (patch 2 was compile-tested in the combined
series as patch 1 rejects its fixture's mismatched snapid earlier), and
v2 changes in patches 1 and 3 were compile-tested with -Werror against
v7.4-rc5+ (d14d00a5fea1).

Zong Cao (4):
  ceph: reject mismatched parent dir and unlock new reply dir inodes
  ceph: reject malformed LOOKUPNAME replies instead of hitting BUG_ON
  ceph: match extra reply parser to request op and avoid dir_entries
    BUG_ON
  ceph: ensure CEPH_CAP_PIN stays set on incoming cap updates

 fs/ceph/caps.c       | 22 ++++++++++++++
 fs/ceph/inode.c      | 68 ++++++++++++++++++++++++++++++++++++++------
 fs/ceph/mds_client.c | 17 ++++++++++-
 3 files changed, 97 insertions(+), 10 deletions(-)


base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
-- 
2.49.0

