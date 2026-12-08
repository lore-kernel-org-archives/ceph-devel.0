Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725772;
	b=rFOiQNA5ct9kV9T7z+auc/x9hpA9BAf7NX5tZfgmft4zQzKTZr1gJnIMRyFWKf9mR0vd
	 onODh8RQIgiSxqdaQbmM1gQgFh3Gc9/+D7qefCfmEnrJ9/UXySw7NNEXuu/kAKhRwxmVA
	 iqWNS3veyQK3+Sp8L68n7tN2WDpBxJ5jcKrzY9zbPta+7SzXUT6L0buEzcuMlQK0expL4
	 LnR9n/8Bre0NII6AgPTq/qtcMFX4mxrmmGs5L1TcGPOsM0mF1PdOep19mpxJBx6bWqbzx
	 wPeup3P05pfDFpwB+AqoC+g7NkBbF+LqUF3ouPyJYT55kuD2Uj+HkgUoVmD5sRGxEdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VLam48MoZcBhD3V6qq3KlKwfagDkSUovPVlNfnFnWq8=;
	b=N0jzdW34tmNrCdiaWX11PJ/GeHdKO4RkPMaEsXEgc57ZWQrVykFc/m4kvb5XUdLGPCgl
	 JrLH5GD3iHAasAWybcUu52CBcos8HN561c+xNQiDM9PxDhvpSHdijOUzk9QybW4tzjjZS
	 /mV0crdTLeSmf/udKfORGBXbphCLIsfw6DsTMvZHJxsknGF7+FNyYTfba5CUlhCSb3EU3
	 Vf7WzssHdUVZumL0rMNx82b9tUHQJUMhsD1PGeraFnWsmwaxUuWOjduhu9H/BVanUqgP0
	 995GrLWkBF2DUML5Kr5OIRELXTaUAgUOg/6b/SK6UicH+MqLadt3NgtHIO7zZ+fRycg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T6Ez8Ib0;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A7E4606A69A
	for <ceph-devel@vger.kernel.org>; Tue,  8 Dec 2026 10:29:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A7E4606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T6Ez8Ib0
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso1798238a12.2
        for <ceph-devel@vger.kernel.org>; Tue, 08 Dec 2026 02:29:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796725771; x=1797330571; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VLam48MoZcBhD3V6qq3KlKwfagDkSUovPVlNfnFnWq8=;
        b=T6Ez8Ib0Dk7NxqrQRp0yFDUFh1pgOrWfCd7cD2zWXqfKYHZNZbhY66QrupGoBhU29m
         OeeRHH+y+GF470tI+HkwAgnztXOYJuwEhrWSHIvP81evjZhkPwgFBznepTUfGewOigKk
         7JLZ2FW2xsGMa00ZZwRIo1GUnEinrqY3cmbSce8YjeShSPG2JvNFM/Z9D+HW2GAqwMvm
         j5t8KJMj1FxlCzAvE9bvQ0pqjlMbKICOCCSgGGS4HKGasjwHZ07KMN7AiIu1Ka1qJxGH
         5JiYwC3VPudPxjiNzi5/ZvB1r+2omoHEcd3M7f/Aq/72b72CjTDnP1OOsRS4YIXYjtPP
         d02w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725771; x=1797330571;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VLam48MoZcBhD3V6qq3KlKwfagDkSUovPVlNfnFnWq8=;
        b=03yXQan8bOlKHH6F19tQolucO/a/kuLwrVEdT7qsdl7UdW5URCrfpE0ff05rAWNsip
         VDW62lWg4pP/GKY1OUC6KJvtfOYIlAlzjGens5IyKZovCrgsmPuNEsSGbqq/cdGSaXna
         LNqqApyIOmtr7VEPyq7WnXo/cSG2m70RJ2yaGhm6yHGB0mCEJHhXb24AI/FZAJh+E5lL
         8KlGKbYyL7T+wil60dARAKqQslG6cD52jC9DO5KEvz5r35MQuJ5HS6Z3VKGmp7PTG4v0
         vKwb4VB9+mBB9BH60yNypRyd06Mx6amR5PeMVudmCxaQekqSTEBBbCBqcstxNBCcT2fM
         TZGg==
X-Forwarded-Encrypted: i=1; AL+hErFHnVK/IIXeXq1vmaxINn3/ff4gxprRRwzDXq1xmrmJ+kBA5QGdKZ5xdrwiy1/yCLRI1HA9nKbRmOd9@vger.kernel.org
X-Gm-Message-State: APuU4Z+fxrJXKJQCxMS+owBFu36fV+abaBCnqbdG4QpHBRbfHDpRtqWR
	J2fZPvdADU9woK5GnU2PHb1lVI+p0wEBUio8INw/1Dnmr2tR6DC4Zntp
X-Gm-Gg: AZFdTZdB4bUpDlpB56koCmIKcJ/DEi460Xd47qhRihizcI9B+59qRahAUXQyiU0kHqu
	lEfLh1KDFb4m9d/3HaMMIGlTtA1EkQlArCMI7JTu6E6BPa5QtW4gMpNV31HshhMs3aZyITyO4qF
	Me+nL4/R2835hb5GM6e7tvB0ttfsoGgTn8+aJ1OzVfJN7ZgEVpg7GmbZ3HJkbOehjYOhp2q8uJd
	rXeSqjhJUmDzAuHb/7X7vEVuac+AaV19wzhhFjkX4OpHWvp9l02C3Ac/pr3fEALKmbTdJjDcup5
	/f9Em5WpFD/pRxoxZM+plKEYn8U5MQ3OvbwqxT8rfaEFGKeSRBa1dO8LWZ6nIEvAuzaV1fgS4e/
	8VEyfx4OMJxRsaeVeIfHyCHEvG7dcl5yv+zlUTk1vMPFRwH263zZXZIaJYfnfx936TmemEYFrW4
	2F4xyrHwrz8IH9Pz5zkN4mCCF/b+W1t26U3DEvJbqWB+PUQUmECdkbr1o/+YpDQ7yJSdUv/xzs9
	TwwBO6nXeTvvxIgQU2HtzPvBNaEwZ2qEyyaOrdOR8qh+m4veIGELcpIdLSheQcqdRj+jvdLEu9z
	+oMysqBQWb3Kst2s+Q3LKIKkvcHn6u1bXSSE5Ojjfv7BuYeLOnCe6Gw=
X-Received: by 2002:a05:6a21:798c:b0:3f9:9114:8048 with SMTP id adf61e73a8af0-41561d35c68mr13085168637.43.1796725770061;
        Tue, 08 Dec 2026 02:29:30 -0800 (PST)
Received: from w2lab-server.tailc55e91.ts.net ([137.132.22.254])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce123564cc0sm6678951a12.10.2026.12.08.02.29.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:29:29 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH v2 3/4] ceph: match extra reply parser to request op and avoid dir_entries BUG_ON
Date: Tue,  8 Dec 2026 18:29:18 +0800
Message-ID: <20261208102919.1635404-4-zong.carry@gmail.com>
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

parse_reply_info_extra() dispatches to op-specific reply parsers based
solely on the server-supplied info->head->op instead of verifying that
it matches req->r_op.  If a malicious or corrupt MDS responds to a
non-readdir request (for example a GETATTR during mount) with
head->op set to CEPH_MDS_OP_READDIR or CEPH_MDS_OP_LSSNAP and a
non-empty extra blob, parse_reply_info_readdir() runs on a request that
never allocated info->dir_entries and immediately triggers
BUG_ON(!info->dir_entries).

Reproduced against an unpatched v7.4-rc5+ (d14d00a5fea1, KASAN) on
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
parse_reply_info_extra() before parsing the extra payload.  Replay
compatibility depends on keeping this check in parse_reply_info_extra(),
which parse_reply_info() invokes only when the reply carries a non-empty
extra payload: when the MDS replays a completed request
(Server::handle_client_request()), it converts it to LOOKUP/GETATTR only
with an empty extra blob and keeps CREATE/OPEN unchanged, so moving the
check up into parse_reply_info() would break MDS replay.  Also replace
BUG_ON(!info->dir_entries) with returning -EIO in
parse_reply_info_readdir() as defence in depth (once op == req->r_op is
enforced below, the readdir parser only runs for READDIR and LSSNAP
requests, which always allocate dir_entries).

Tested against the reproducer on v7.4-rc5+ (d14d00a5fea1) (v2 comment
addition compile-tested).

An AI assistant was used to help draft this patch and changelog.

Fixes: 2f2dc053404f ("ceph: MDS client")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
v2 (per Xiubo Li's review):
  - Add a comment above op != req->r_op in parse_reply_info_extra()
    explaining that MDS replay answers with head->op != req->r_op and
    an empty extra blob, and document this rationale in the changelog.
  - Clarify in the changelog that checking !info->dir_entries in
    parse_reply_info_readdir() is defence in depth once op == r_op
    is enforced.

 fs/ceph/mds_client.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index f8b0110..829e003 100644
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
@@ -851,6 +852,15 @@ static int parse_reply_info_extra(void **p, void *end,
 	struct ceph_mds_reply_info_parsed *info = &req->r_reply_info;
 	u32 op = le32_to_cpu(info->head->op);
 
+	/*
+	 * MDS replay may answer a completed request as LOOKUP/GETATTR
+	 * (head->op != req->r_op), but always with an empty extra blob,
+	 * so it never reaches here.  Do not move this check into
+	 * parse_reply_info().
+	 */
+	if (op != req->r_op)
+		return -EIO;
+
 	if (op == CEPH_MDS_OP_GETFILELOCK)
 		return parse_reply_info_filelock(p, end, info, features);
 	else if (op == CEPH_MDS_OP_READDIR || op == CEPH_MDS_OP_LSSNAP)
-- 
2.49.0

