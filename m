Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839565;
	b=MUOGeVXKepVQs2NKChrVKj2bMISCPCFHCpcLxslqkB0JF+z3i517MFosonOvG52TRbM3
	 YWmCXjQRZD64mNLcD/wajBNwhAXA7oEXieeo0iO8OOofSMQzbCGQL71ZtvTLkMnncafYC
	 4wKPjwqf3Q7NQBUwUXFqAhW+ED1ZOQ6b6maNzR1vGme/uE7ERf1NOP73nXATYE1AWLbQq
	 24+ByPjUK9+F5TxgWxasE0Wrh5j03zfmcUWjhRn7p2KtCi67YKSfKDyZ7Tin1csEHPgGg
	 U8EX2fii75VfQtf6o0ld+gvxoMVR6Xcfq2ZWdSnKTh+fxowMLbqT+XcOBsVDCwl7o7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WmfqPZfBLUyf+cQ9LBhQfVFZveiSjxhcuoGYcs8Ores=;
	b=pOZJ4dxRlW2XN52eMzl0prC3zcRt0zjTx/uwIINhim1E4x3TI72iaZs9g0o7ulzmgHFh
	 LXBJYMMlhtmozCsiUARt+vdyFYKJQSpb/P3KoKePi4QPrf8fE3VTCVCitCo7+isN3nIH7
	 9GkSC45v72nEeXmQ4kXEJAPad3/qvNKILtPjctJ7q8X6ArDiB8cdBsLYuTpsBEdXBjKWV
	 iFk0dAB6ri8vc+Sa9CfeTG+NrXeGLrzWghh8KFyWr4pAds+XH6ivgA01tQj+FoNQbIvkF
	 lebrMh/lrdCjU5T2U4RI8drVXSIsBgjr0qpSg6kJO4LgvHR6x+ewVbDKKlupU0vNGiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=WojYFxUx;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97AFD606C872
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97AFD606C872
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=WojYFxUx
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ef905a6745so672679f8f.0
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839562; x=1798444362; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WmfqPZfBLUyf+cQ9LBhQfVFZveiSjxhcuoGYcs8Ores=;
        b=WojYFxUxwXrcU3iktqaCg578jDld6xtmv8ulR/8edSYGtEA5/6d7jd48FBse6FsnMc
         GXCBSwlah7GyRjr4z5skfMPigTIoQ6U+GVqs5k+nmTW7fC05ma8WY96vXVwla+OIgInZ
         PoxTX99VyOBtj1QXvdXaCsLzN0q5SfOPJxNSr1nWJZk0B5NaixoJd2pWA9qKcy2LDS/u
         yY+PCdxBa/YidkgDOYNrRUS2E6vPzTM1nN0PlwAHhk+pcLq7giqPvkaPT4UfzQiJp0B2
         bCi9T16EJTih4M6yRpdqf/SzOZMkG52Rta2TUDNZIs55wvAdY9mjxYXWg8QgePUdpMjN
         57uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839562; x=1798444362;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WmfqPZfBLUyf+cQ9LBhQfVFZveiSjxhcuoGYcs8Ores=;
        b=j4oYcp4gBuo+SiR8IohomlNcw3w1/gcEGsAfop3DMn7vhqTfEpH3GWgWpj92QAxpsb
         srpHJkEMXPyV8kjM8ZDrXQaEvVHwz1JUI4i5+n+p1HaR3742qSqkEQuV4hQChd71M5XF
         cieHNZ4tgyOqkowniKmCKjZjSf24hAL+6CbpYMxvAZ6PLYL8ARhmFjLvHR6TKGvgfZDE
         iMU8MawjehAxXaE21VT0wrsNEKGHkGrbRhh9GpoIJJKLbjFqsIznKdBs+NKGYQMSm5E0
         BdG/Co98wJgHqQE8iKEER+Yxftvh4N7FlLoVoMeChsnw5lL/6zzTC2HPC29qv62k0DNc
         GmcA==
X-Forwarded-Encrypted: i=1; AL+hErF2sTxLJe4r8IkyJYdiarRYvOVsdZf/X2pywIgBpKA25fG4MMplzBkTLAzhXPVUxZvg4qt0Z5r6tmfL@vger.kernel.org
X-Gm-Message-State: AB4q+uFj1ikjs4K+dDvn4qG0LmJYxXgAFpdFNcHyblSDpOkxL/5/DDeK
	NBHkafSpI6loEXPAEZfu2LoswbeMzh/XSNb/2ZBH4e5GVbCpX5dcrZVm3f7PLk3g24xp+Qg4/Zu
	DxOVKsy8=
X-Gm-Gg: AZFdTZcX1t4geuSwnXAwRG8VuVTTYL+2oEmFYI0ZGSazpRCHkIPNn4Igcrq02tfvgJA
	pVEuNPAD0VjUh5EYR9s0Np0GUmy7D7odBgaDEiqDsP5nx8W4rl2U+x91kfjqJUYjQT4x7e4JL9X
	Mb46HBHXREb4qs7ozJIgBHRQkpniVgPRGY4h98MN8oxoIOmYy9ZeiaWkRaIR2bjPINFP27ebA6a
	k1K51KZdmL4VcncgEs/IbT4TMNe7lnkHRw7e4jwBb0+BcEX58omOOXWDNx3VNoKRZNY0c7RX+Fj
	70drQUd7zX4U2H5H2n52DW/jXojG0XkyaGtb202K+c2Mp/qxOQwUd8ZbAhGm94f7SoxYld50GV6
	tTBjQ7wgX8wZ1Reqi2VsTLgjrMGekbPx9V5TwtssQCSHvfXbCj8h13MHX+CE+xUh1TYOkp4LcJ6
	PmDgjwhVUlTINJjNk3n50ELOesDqwyLFeCHnyhLtcvo8ctt5F2kJ6hQtYbC5NpjWRtBr4J/Hsoc
	Y52tvFfXWDLLDHFLxZLvK1q8H/vA/2PfF2hE7BfjdhyijbvCTQ5nJrsCa5UB79SdXCQPRhH8Qfo
	/eEwoIcKl3fl9GsM/UzOt7LNxyvCzepZIi41ITJ0jUQHysYP+rTFMZTtOET4jc4z7vMx+sMjOuY
	E86ZfFXEln8nfNL1aZH28H+RxJJwd2Srajn0X3tOlVrxZQ0hy6A==
X-Received: by 2002:a05:6000:2285:b0:4ef:df90:e893 with SMTP id ffacd0b85a97d-4efdf90eac1mr2087636f8f.36.1797839562019;
        Sun, 20 Dec 2026 23:52:42 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:41 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 23/64] ceph: don't let session recovery override fencing
Date: Mon, 21 Dec 2026 08:51:28 +0100
Message-ID: <20261221075220.308494-24-max.kellermann@ionos.com>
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

ceph_force_reconnect() sets CEPH_MOUNT_RECOVER and, when done,
CEPH_MOUNT_MOUNTED unconditionally.  If the client gets fenced or
force-unmounted after maybe_recover_session() checked the state,
CEPH_MOUNT_FENCE_IO or CEPH_MOUNT_SHUTDOWN is overwritten, and requests
and I/O that should fail go on.

Change the state with cmpxchg().  If it changed during recovery, abort
the OSD requests again, as recovery has cleared the abort error and
reset the blocklisted address, and skip the rest.

Fixes: d468e729b74e ("ceph: add helper function that forcibly reconnects to ceph cluster.")
Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/super.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/super.c b/fs/ceph/super.c
index d6fd7a241491..1a450fd1dda7 100644
--- a/fs/ceph/super.c
+++ b/fs/ceph/super.c
@@ -1720,7 +1720,10 @@ int ceph_force_reconnect(struct super_block *sb)
 	struct ceph_fs_client *fsc = ceph_sb_to_fs_client(sb);
 	int err = 0;
 
-	fsc->mount_state = CEPH_MOUNT_RECOVER;
+	/* don't override fencing or a forced unmount */
+	if (cmpxchg(&fsc->mount_state, CEPH_MOUNT_MOUNTED,
+		    CEPH_MOUNT_RECOVER) != CEPH_MOUNT_MOUNTED)
+		return -EBUSY;
 	__ceph_umount_begin(fsc);
 
 	/* Make sure all page caches get invalidated.
@@ -1734,7 +1737,12 @@ int ceph_force_reconnect(struct super_block *sb)
 	ceph_osdc_clear_abort_err(&fsc->client->osdc);
 
 	fsc->blocklisted = false;
-	fsc->mount_state = CEPH_MOUNT_MOUNTED;
+	if (cmpxchg(&fsc->mount_state, CEPH_MOUNT_RECOVER,
+		    CEPH_MOUNT_MOUNTED) != CEPH_MOUNT_RECOVER) {
+		/* fenced or force unmounted meanwhile: abort again */
+		ceph_osdc_abort_requests(&fsc->client->osdc, -EIO);
+		return -EBUSY;
+	}
 
 	if (sb->s_root) {
 		err = __ceph_do_getattr(d_inode(sb->s_root), NULL,
-- 
2.53.0

