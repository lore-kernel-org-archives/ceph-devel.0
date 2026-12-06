Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590600;
	b=xAPOQGcbavWraufsC5Q4HCY6ZvPIiwqGH1pCSSB28MxVHPsjtgOaAEqNJEwSyNCNjSLj
	 j8ZxboGmQhzEgS2dAikKNYr2dg0OcYafjwOY+ZewdBBEJHIktJbhKvkObqDccx/36vFZB
	 DeApaZSNcLFIEVz5QHEkhrB27Vfwvp2XsoyrGM3hEGGj1lhPhyzR1qEoiI6nxcMPaACZw
	 WXjs3I22rwlHCmh8MjIThSifhx4el9tAjxduFrmuAlG+6gQSJKSlM0PTlayOjJL5wy4lx
	 kEkuj98Rn1eAZdfM6YeODw7kOnJOKS2f2VUTr1pPoKxKQrXBBfHcnaTsPjrYQV4Bt1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HHKPbL+z4lS5iAPQ/v83YuQ9XJpi+u9Hx51wqqI1t5w=;
	b=kHNd4cJ/WyMNP49VjLxAAI6xj3V1Uv/J7W8E8E3/475izHPvaLRzX+p339xdqJnma/A9
	 nLmWSvblLyVYTpdqqu12arQFeFQW0quhiqkVkmKAbwpgAKvmvsnxazqcC4mSItpclr+1F
	 56SUXNwaIgQKVsxAYGCBSlOEyUn1IkR5YyKmBWVDY95bMBnVdeiN0vJCvE8l0rUAXTgwZ
	 dn/4A+RqiTVYWhz6tV3Ss4UG8IoBImlMFuWdrVJiu1kiBSyNvRljdacsXVP9QKrjUXYsC
	 dmi/WP9Vm6uuN1qIiKfBzvVRca4XogmGHyWAre4feLvQ+Q6mEKIuuoHvCXvaAWzrSTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DqZVf/CA";
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C43606A321
	for <ceph-devel@vger.kernel.org>; Sun,  6 Dec 2026 20:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62C43606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DqZVf/CA
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3874cf36e63so4024989eec.0
        for <ceph-devel@vger.kernel.org>; Sun, 06 Dec 2026 12:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796590600; x=1797195400; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HHKPbL+z4lS5iAPQ/v83YuQ9XJpi+u9Hx51wqqI1t5w=;
        b=DqZVf/CAOMZ7BSbGkxunqW++W3Zo8VL0ueNhF7SMCNB5UAIznPTr641/769ywjXveI
         Ev+HokJ/ms2+FrkMQlWW2CRBZNsfbNbCu2mdXIPNqirfP0QDjWyHmTCxjZxWBUUr2oyo
         qOu/mecWH2jfBiKF2aSBoneQexnsc1uGeO92IoIHZloFxcRBl1S5TNX41ERuP3zUzNVU
         fSm9rRjVuiDK/L8zTqAvMgoOAygCGi0FrMD3dR/8yIrDF+HD8+00dTjCzCzXO1QLyip1
         hrYZgWRCD8u+dkvM4Ay53/RdxRc1Lyskvi4hBh+TGHO4b5cKL8wPdabQbgkmLWL+PRsQ
         deMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590600; x=1797195400;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HHKPbL+z4lS5iAPQ/v83YuQ9XJpi+u9Hx51wqqI1t5w=;
        b=Cq3ms/2OsZ4q4387Nff97uWqwHHqJEJRohnZeg3v9QX4G/2/lsRXK65Xs1EU9GyW0Q
         fSFSu1wt7NpxkTb7pWLwfzu+mMnxEOpLJxCBv2Ds5oUPjSbFP945xSFiswYdI4Ca/lAi
         I9s8r/KFevllmoHE/XkQnM+qxGzEzMqwVFuoL0XjlHtNtfBxTLs2koYxAsO0AdoQBdhA
         Wb/PGj33h8/5Ph44Xipob3dD789f/A7dCGkUaf+NfCa+Oi8d6nAzdPlNlNVQtyJOqz0z
         XVvRME6m7wzDKEXIxxH+k8+erErf7JjI4ByaKuvkFM1VpDk01jL4QaZIWd4TZ+VamGKY
         IIRQ==
X-Forwarded-Encrypted: i=1; AL+hErHwlYwivBBYrjEv0gdYw1j/U6AW3EFXGTKXQvFBmHj0oQX4EP3W6hxwTuCb4XYSqDimL2EFkvgcZHQT@vger.kernel.org
X-Gm-Message-State: AB4q+uFJ+paP6ZvwMUlHvrQVDMQAbRM2crD1qxD+jJUsx3sgr0dliNgB
	l55+it3lvl9ulXI67xxDI4cFF9r7UHYczhqk7iV2y0d4K9wLWYspPciiqrgO+krr
X-Gm-Gg: AZFdTZdXYDFeUPTl6EuaWXDXBX5y5LM43OlbJSYidh7bpzWkaxDzfljH8p1rw+gLfe+
	gukS+5iJnFl3/l59UkrinW/4iqo0VFkRYHfzzUATZiXa31EVWYfw+ODosj2+LRPzKWY/QrOssAi
	k9i61eLOQiFVigNsUHsHITlGSeCqCmhcVnpDW4sD74bnukaIUTOwL4nblEmBuQkcxxrZUuftcc2
	dK4cq95ROO9wB7fAdb4rpZvH/o8f9UQ5gkNPx+nSmxpGwwqQo4dLEPapCjpcYvt73rrC64WZd/O
	1co25DlsRokAl8L/AiHhFzsK18JhSvwiV98yFYMMLUJ6BY5KC0SPVkGHDs+SI4XnZPbBcqxt+3w
	+8vdYFu4x0ldkrv1nqIMjFvqFH24X44IonNat7bikvP3vvKCeYxsKvr8Y+B5yQh61vNL0q8MMC7
	px7Pa96MNQry2o2RUTPFR27NBUtwfg61/ZSAUsZcIS/gH8j8N5YVqjR0Ahb4wKZONWaAUFCpEi+
	d9cflVnzFXQcUz/8e0/PGG3wNS/fnOeGiPzUSgmUMCcesL+HoO2xRWhgO9p4/z5YgnJCXm7na6l
	xr6ZlFOu1wjhSbHR2boC+ylUhJeUW2ZGm/GgH5NjgTbmFF53KKh7TWo=
X-Received: by 2002:a05:7301:4309:b0:387:4952:474c with SMTP id 5a478bee46e88-38752142299mr8724790eec.21.1796590599467;
        Sun, 06 Dec 2026 12:56:39 -0800 (PST)
Received: from w2lab-server.tailc55e91.ts.net ([137.132.22.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm33932038eec.24.2026.12.06.12.56.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:56:39 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Kaho Jiang <kj2864@nyu.edu>,
	Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: Re: [PATCH v5 2/2] ceph: defer the blocklist and fence off the MDS worker
Date: Mon,  7 Dec 2026 04:56:35 +0800
Message-ID: <20261206205635.1575372-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261202045041.130195-2-kj2864@nyu.edu>
References: <20261202045041.130195-2-kj2864@nyu.edu>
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

Hi Kaho and Ceph maintainers,

Adding another data point in support of moving session teardown off the
synchronous snap/message handling path (and flagging a lifetime hazard in
ceph_cleanup_snapid_map()):

During protocol fuzzing against a Linux v6.19 instrumented kernel
(commit 44331bd6a610, KASAN; Tainted: G W from the preceding WARN_ON_ONCE
at snap.c:1337) with mutated MDS snap trace messages, we observed a KASAN
slab-use-after-free write in atomic_dec_and_lock() when
ceph_cleanup_snapid_map() frees a struct ceph_snapid_map that is still
referenced by live inodes:

  BUG: KASAN: slab-use-after-free in atomic_dec_and_lock+0x24/0x120
  Write of size 4 at addr ffff888109374a68 by task mkdir/905

  Call Trace:
   <TASK>
   atomic_dec_and_lock+0x24/0x120
   ceph_put_snapid_map+0x3f/0x260
   ceph_evict_inode+0x2e8/0x890
   evict+0x3c2/0xad0
   iput+0x79a/0xd30
   dentry_unlink_inode+0x29c/0x480
   __dentry_kill+0x1d0/0x600
   shrink_dentry_list+0x134/0x680
   shrink_dcache_tree+0x100/0x5e0
   d_invalidate+0x13a/0x290
   lookup_dcache+0x13c/0x170
   lookup_one_qstr_excl+0x2a/0x250
   </TASK>

In ceph_cleanup_snapid_map() (still present on torvalds/master
d14d00a5fea1 at fs/ceph/snap.c:1340-1344, reached via snap.c:1186-1187 ->
mds_client.c:6898), every remaining snapid_map entry is moved to to_free
with RB_CLEAR_NODE(p), warned on with WARN_ON_ONCE(atomic_read(&sm->ref)),
and unconditionally passed to kfree(sm):

  if (WARN_ON_ONCE(atomic_read(&sm->ref))) {
          pr_err_client(cl, "snapid map %llx -> %x still in use\n",
                        sm->snap, sm->dev);
  }
  kfree(sm);

When subsequent dentry invalidation evicts an inode that still holds
ci->i_snapid_map, ceph_put_snapid_map() performs an atomic decrement
(write) on the already-freed slab object.  (We hit 2 instances during
fuzzing; we do not have a standalone single-shot reproducer yet.)

By inspection, deferring session teardown to force_umount in this v5 2/2
patch avoids triggering synchronous ceph_cleanup_snapid_map() teardown
from handle_snap() on this path.  In addition, ceph_put_snapid_map() (fs/ceph/snap.c:1281-1286) already
has an RB_EMPTY_NODE(&sm->node) branch for entries cleaned up while
still referenced: if ceph_cleanup_snapid_map() checks
atomic_read(&sm->ref) == 0 under mdsc->snapid_map_lock before moving
entries to to_free (and defers both free_anon_bdev(sm->dev) and
kfree(sm) to that final-put orphan branch in ceph_put_snapid_map() when
ref > 0), neither the slab object nor the anonymous bdev can be freed
while live inodes still reference sm.

(An AI assistant was used to help organize this report.)

Regards,
Zong Cao
